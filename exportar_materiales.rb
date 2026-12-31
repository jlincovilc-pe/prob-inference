#!/usr/bin/env ruby
# Exporta documentos de slides/ y labs/ a Markdown legible y JSON completo.

require "fileutils"
require "json"
require "open3"

ROOT = File.expand_path(__dir__)
OUTPUT = File.join(ROOT, "convertidos")
SOURCE_DIRS = %w[slides labs].freeze


def source_files
  SOURCE_DIRS.flat_map do |directory|
    Dir.glob(File.join(ROOT, directory, "**", "*"), File::FNM_DOTMATCH)
      .select { |path| File.file?(path) && !path.split(File::SEPARATOR).include?(".git") }
  end.sort
end


def destinations(source)
  relative = source.delete_prefix("#{ROOT}/")
  basename = File.basename(relative)
  relative_without_extension = if basename.start_with?(".") && basename.count(".") == 1
                                File.join(File.dirname(relative), basename.delete_prefix("."))
                              else
                                relative.sub(/\.[^.]*\z/, "")
                              end
  [
    File.join(OUTPUT, "markdown", "#{relative_without_extension}.md"),
    File.join(OUTPUT, "json", "#{relative_without_extension}.json")
  ]
end


def write_pair(source, markdown, data)
  markdown_path, json_path = destinations(source)
  FileUtils.mkdir_p(File.dirname(markdown_path))
  FileUtils.mkdir_p(File.dirname(json_path))
  File.write(markdown_path, markdown.end_with?("\n") ? markdown : "#{markdown}\n")
  File.write(json_path, JSON.pretty_generate(data) + "\n")
end


def pdf_data(source)
  info, info_status = Open3.capture2("pdfinfo", source)
  raise "pdfinfo failed for #{source}" unless info_status.success?

  extracted, text_status = Open3.capture2("pdftotext", "-layout", "-enc", "UTF-8", source, "-")
  raise "pdftotext failed for #{source}" unless text_status.success?

  metadata = {}
  info.each_line do |line|
    key, value = line.split(":", 2)
    metadata[key.strip] = value.strip if value
  end

  pages = extracted.split("\f", -1)
  pages.pop while pages.any? && pages.last.empty?
  pages = pages.each_with_index.map { |text, index| { "number" => index + 1, "text" => text.sub(/\A\n+/, "").sub(/\n+\z/, "") } }

  {
    "source" => source.delete_prefix("#{ROOT}/"),
    "format" => "pdf",
    "extraction" => "pdftotext -layout; text layer only, page layout approximated",
    "metadata" => metadata,
    "pages" => pages
  }
end


def pdf_markdown(data)
  lines = ["# #{File.basename(data.fetch("source"), ".pdf")}", "", "- Fuente: `#{data.fetch("source")}`", "- Páginas: #{data.fetch("pages").length}", "- Extracción: texto del PDF; las figuras y el diseño visual permanecen en el PDF original.", ""]
  data.fetch("pages").each do |page|
    lines << "## Página #{page.fetch("number")}" << "" << "```text" << page.fetch("text") << "```" << ""
  end
  lines.join("\n")
end


def cell_source(cell)
  source = cell["source"] || ""
  source.is_a?(Array) ? source.join : source.to_s
end


def notebook_language(notebook)
  metadata = notebook.fetch("metadata", {})
  kernelspec = metadata.fetch("kernelspec", {})
  language_info = metadata.fetch("language_info", {})
  kernelspec["language"] || language_info["name"] || "text"
end


def output_markdown(output, index)
  type = output["output_type"] || "output"
  if type == "stream"
    text = Array(output["text"]).join
    return ["### Salida #{index} (#{output["name"] || "stream"})", "", "```text", text, "```", ""].join("\n")
  end

  if type == "error"
    text = (Array(output["traceback"]).join("\n").strip)
    text = "#{output["ename"]}: #{output["evalue"]}" if text.empty?
    return ["### Salida #{index} (error)", "", "```text", text, "```", ""].join("\n")
  end

  data = output.fetch("data", {})
  rendered = ["### Salida #{index}", ""]
  data.each do |mime, value|
    next if mime == "image/png" || mime == "image/jpeg" || mime == "image/svg+xml"

    rendered << "#### #{mime}" << ""
    rendered << "```#{mime == "text/html" ? "html" : "text"}" << (value.is_a?(Array) ? value.join : value.to_s) << "```" << ""
  end
  image_types = data.keys.select { |mime| mime.start_with?("image/") }
  rendered << "Datos de imagen (#{image_types.join(", ")}) conservados completos en el JSON asociado." << "" unless image_types.empty?
  rendered.join("\n")
end


def notebook_markdown(notebook, source)
  language = notebook_language(notebook)
  lines = ["# #{File.basename(source, ".ipynb")}", "", "- Fuente: `#{source.delete_prefix("#{ROOT}/")}`", "- Kernel/lenguaje: `#{language}`", "- El JSON asociado conserva el notebook íntegro, incluidos metadatos y salidas binarias.", "", "## Metadatos del notebook", "", "```json", JSON.pretty_generate(notebook.fetch("metadata", {})), "```", ""]

  notebook.fetch("cells", []).each_with_index do |cell, index|
    cell_type = cell.fetch("cell_type", "unknown")
    cell_id = cell["id"]
    heading = "## Celda #{index + 1} (#{cell_type})"
    heading += " — `#{cell_id}`" if cell_id
    lines << heading << ""
    content = cell_source(cell)

    case cell_type
    when "markdown"
      lines << content << ""
    when "code"
      lines << "```#{language}" << content << "```" << ""
      Array(cell["outputs"]).each_with_index do |output, output_index|
        lines << output_markdown(output, output_index + 1)
      end
    else
      lines << "```text" << content << "```" << ""
    end

    cell_metadata = cell.fetch("metadata", {})
    unless cell_metadata.empty?
      lines << "### Metadatos de celda" << "" << "```json" << JSON.pretty_generate(cell_metadata) << "```" << ""
    end
  end
  lines.join("\n")
end


def text_kind(path)
  extension = File.extname(path).downcase
  return ["julia", "julia"] if extension == ".jl"
  return ["markdown", "markdown"] if extension == ".md"
  return ["toml", "toml"] if extension == ".toml"
  return ["csv", "csv"] if extension == ".csv"
  return ["makefile", "makefile"] if File.basename(path) == "Makefile"
  return ["gitignore", "text"] if File.basename(path) == ".gitignore"

  [extension.delete_prefix("."), "text"]
end


def text_markdown(source, content, format, language)
  heading = File.basename(source)
  ["# #{heading}", "", "- Fuente: `#{source.delete_prefix("#{ROOT}/")}`", "- Formato original: `#{format}`", "", "```#{language}", content, "```"].join("\n")
end

count = 0
source_files.each do |source|
  extension = File.extname(source).downcase
  if extension == ".pdf"
    data = pdf_data(source)
    write_pair(source, pdf_markdown(data), data)
  elsif extension == ".ipynb"
    notebook = JSON.parse(File.read(source, encoding: "UTF-8"))
    data = { "source" => source.delete_prefix("#{ROOT}/"), "format" => "jupyter-notebook", "notebook" => notebook }
    write_pair(source, notebook_markdown(notebook, source), data)
  else
    content = File.read(source, encoding: "UTF-8")
    format, language = text_kind(source)
    data = { "source" => source.delete_prefix("#{ROOT}/"), "format" => format, "content" => content }
    write_pair(source, text_markdown(source, content, format, language), data)
  end
  count += 1
end

puts "Exportados #{count} documentos a #{OUTPUT.delete_prefix("#{ROOT}/")}/markdown y #{OUTPUT.delete_prefix("#{ROOT}/")}/json"
