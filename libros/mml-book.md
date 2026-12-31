---
title: Mathematics for Machine Learning
authors: [Marc Peter Deisenroth, A. Aldo Faisal, Cheng Soon Ong]
type: book
language: en
pages: 417
schema_version: 3.0.0
extracted_at: 2026-12-29T16:14:03.838869+00:00
---

# Mathematics for Machine Learning

**Authors:** Marc Peter Deisenroth, A. Aldo Faisal, Cheng Soon Ong

# Part : Document

## Preliminaries

### Content

| DEISENROTH
The fundamental mathematical tools needed to understand machine
learning include linear algebra, analytic geometry, matrix decompositions,
vector calculus, optimization, probability and statistics. These topics
are traditionally taught in disparate courses, making it hard for data
science or computer science students, or professionals, to effi ciently learn
ET
the mathematics. This self-contained textbook bridges the gap between
AL.
mathematical and machine learning texts, introducing the mathematical
concepts with a minimum of prerequisites. It uses these concepts to
MATHEMATICS
derive four central machine learning methods: linear regression, principal
component analysis, Gaussian mixture models and support vector machines.
For students and others with a mathematical background, these derivations
provide a starting point to machine learning texts. For those learning the
mathematics for the fi rst time, the methods help build intuition and practical
experience with applying mathematical concepts. Every chapter includes
worked examples and exercises to test understanding. Programming
tutorials are offered on the book’s web site.
FOR
MARC PETER DEISENROTH is Senior Lecturer in Statistical Machine
MACHINE
Learning at the Department of Computing, Împerial College London.
A. ALDO FAISAL leads the Brain & Behaviour Lab at Imperial College
London, where he is also Reader in Neurotechnology at the Department of
Bioengineering and the Department of Computing.
LEARNING
CHENG SOON ONG is Principal Research Scientist at the Machine Learning
Research Group, Data61, CSIRO. He is also Adjunct Associate Professor at
Australian National University.
Cover image courtesy of Daniel Bosma / Moment / Getty Images
Cover design by Holly Johnson | col_1 | col_2 | col_3 | col_4 | MATHEMATICS
FOR
MACHINE LEAR NING
Marc Peter Deisenroth
A. Aldo Faisal
Cheng Soon Ong |
| --- | --- | --- | --- | --- | --- |
|  |  |  |  |  |  |


## Untitled Chapter

### Contents

Foreword 1

Part I Mathematical Foundations 9
1Introductionand Motivation 11

1.1Finding Wordsfor Intuitions 12
1.2Two Waysto Read This Book 13
1.3Exercisesand Feedback 16

2Linear Algebra 17

2.1Systemsof Linear Equations 19
2.2Matrices 22
2.3Solving Systemsof Linear Equations 27
2.4Vector Spaces 35
2.5Linear Independence 40
2.6Basisand Rank 44
2.7Linear Mappings 48
2.8Affine Spaces 61
2.9Further Reading 63
Exercises 64

3Analytic Geometry 70

3.1Norms 71
3.2Inner Products 72
3.3Lengthsand Distances 75
3.4Anglesand Orthogonality 76
3.5Orthonormal Basis 78
3.6Orthogonal Complement 79
3.7Inner Productof Functions 80
3.8Orthogonal Projections 81
3.9Rotations 91
3.10Further Reading 94
Exercises 96

4Matrix Decompositions 98

4.1Determinantand Trace 99
i
Thismaterialwillbepublishedby Cambridge University Pressas Mathematicsfor Machine Learn-
ing by Marc Peter Deisenroth,A.Aldo Faisal,and Cheng Soon Ong.Thispre-publicationversionis
freetoviewanddownloadforpersonaluseonly.Notforre-distribution,re-saleoruseinderiva-
tiveworks. (cid:13)c by M.P.Deisenroth,A.A.Faisal,and C.S.Ong,2019. https://mml-book.com.

5 Vector Calculus 139

5.1 Differentiation of Univariate Functions 141
5.2 Partial Differentiation and Gradients 146
5.3 Gradients of Vector-Valued Functions 149
5.4 Gradientsof Matrices 155
5.5 Useful Identities for Computing Gradients 158
5.6 Backpropagation and Automatic Differentiation 159
5.7 Higher-Order Derivatives 164
5.8 Linearization and Multivariate Taylor Series 165
5.9 Further Reading 170
Exercises 170

6 Probabilityand Distributions 172

6.1 Construction of a Probability Space 172
6.2 Discrete and Continuous Probabilities 178
6.3 Sum Rule, Product Rule, and Bayes’ Theorem 183
6.4 Summary Statistics and Independence 186
6.5 Gaussian Distribution 197
6.6 Conjugacy and the Exponential Family 205
6.7 Change of Variables/Inverse Transform 214
6.8 Further Reading 221
Exercises 222

7 Continuous Optimization 225

7.1 Optimization Using Gradient Descent 227
7.2 Constrained Optimization and Lagrange Multipliers 233
7.3 Convex Optimization 236
7.4 Further Reading 246
Exercises 247

Part II Central Machine Learning Problems 249
8 When Models Meet Data 251

8.1 Data, Models, and Learning 251
8.2 Empirical Risk Minimization 258
8.3 Parameter Estimation 265
8.4 Probabilistic Modeling and Inference 272
8.5 Directed Graphical Models 278

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

Contents iii
8.6Model Selection 283

9Linear Regression 289

9.1Problem Formulation 291
9.2Parameter Estimation 292
9.3Bayesian Linear Regression 303
9.4Maximum Likelihoodas Orthogonal Projection 313
9.5Further Reading 315

10 Dimensionality Reductionwith Principal Component Analysis 317

10.1Problem Setting 318
10.2Maximum Variance Perspective 320
10.3Projection Perspective 325
10.4Eigenvector Computationand Low-Rank Approximations 333
10.5PCAin High Dimensions 335
10.6Key Stepsof PCAin Practice 336
10.7Latent Variable Perspective 339
10.8Further Reading 343

11Density Estimationwith Gaussian Mixture Models 348

11.1Gaussian Mixture Model 349
11.2Parameter Learningvia Maximum Likelihood 350
11.3EMAlgorithm 360
11.4Latent-Variable Perspective 363
11.5Further Reading 368

12Classificationwith Support Vector Machines 370

12.1Separating Hyperplanes 372
12.2Primal Support Vector Machine 374
12.3Dual Support Vector Machine 383
12.4Kernels 388
12.5Numerical Solution 390
12.6Further Reading 392
References 395
Index 407

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

### Foreword

Machine learning is the latest in a long line of attempts to distill human
knowledgeandreasoningintoaformthatissuitableforconstructingma-
chinesandengineeringautomatedsystems.Asmachinelearningbecomes
moreubiquitousanditssoftwarepackagesbecomeeasiertouse,itisnat-
uralanddesirablethatthelow-leveltechnicaldetailsareabstractedaway
and hidden from the practitioner. However, this brings with it the danger
that a practitioner becomes unaware of the design decisions and, hence,
thelimitsofmachinelearningalgorithms.
The enthusiastic practitioner who is interested to learn more about the
magic behind successful machine learning algorithms currently faces a
dauntingsetofpre-requisiteknowledge:
Programminglanguagesanddataanalysistools
Large-scalecomputationandtheassociatedframeworks
Mathematicsandstatisticsandhowmachinelearningbuildsonit
At universities, introductory courses on machine learning tend to spend
earlypartsofthecoursecoveringsomeofthesepre-requisites.Forhistori-
calreasons,coursesinmachinelearningtendtobetaughtinthecomputer
sciencedepartment,wherestudentsareoftentrainedinthefirsttwoareas
ofknowledge,butnotsomuchinmathematicsandstatistics.
Current machine learning textbooks primarily focus on machine learn-
ing algorithms and methodologies and assume that the reader is com-
petent in mathematics and statistics. Therefore, these books only spend
one or two chapters of background mathematics, either at the beginning
of the book or as appendices. We have found many people who want to
delve into the foundations of basic machine learning methods who strug-
glewiththemathematicalknowledgerequiredtoreadamachinelearning
textbook.Havingtaughtundergraduateandgraduatecoursesatuniversi-
ties,wefindthatthegapbetweenhighschoolmathematicsandthemath-
ematicslevelrequiredtoreadastandardmachinelearningtextbookistoo
bigformanypeople.
Thisbookbringsthemathematicalfoundationsofbasicmachinelearn-
ing concepts to the fore and collects the information in a single place so
thatthisskillsgapisnarrowedorevenclosed.
1
Thismaterialwillbepublishedby Cambridge University Pressas Mathematicsfor Machine Learn-
ing by Marc Peter Deisenroth,A.Aldo Faisal,and Cheng Soon Ong.Thispre-publicationversionis
freetoviewanddownloadforpersonaluseonly.Notforre-distribution,re-saleoruseinderiva-
tiveworks. (cid:13)c by M.P.Deisenroth,A.A.Faisal,and C.S.Ong,2019. https://mml-book.com.

2 Foreword
Why Another Book on Machine Learning?
Machine learning builds upon the language of mathematics to express
concepts that seem intuitively obvious but that are surprisingly difficult
to formalize. Once formalized properly, we can gain insights into the task
we want to solve. One common complaint of students of mathematics
around the globe is that the topics covered seem to have little relevance
to practical problems. We believe that machine learning is an obvious and
direct motivation for people to learn mathematics.
This book is intended to be a guidebook to the vast mathematical lit-
“Math is linked in erature that forms the foundations of modern machine learning. We mo￾
the popular mind tivate the need for mathematical concepts by directly pointing out their

with phobia and

usefulness in the context of fundamental machine learning problems. In

anxiety. You’d think

we’re discussing the interest of keeping the book short, many details and more advanced
spiders.” (Strogatz, concepts have been left out. Equipped with the basic concepts presented
2014, page 281) here, and how they fit into the larger context of machine learning, the
reader can find numerous resources for further study, which we provide at
the end of the respective chapters. For readers with a mathematical back￾
ground, this book provides a brief but precisely stated glimpse of machine
learning. In contrast to other books that focus on methods and models
of machine learning (Mac Kay, 2003; Bishop, 2006; Alpaydin, 2010; Bar￾
ber, 2012; Murphy, 2012; Shalev-Shwartz and Ben-David, 2014; Rogers
and Girolami, 2016) or programmatic aspects of machine learning (Muller¨
and Guido, 2016; Raschka and Mirjalili, 2017; Chollet and Allaire, 2018),
we provide only four representative examples of machine learning algo￾
rithms. Instead, we focus on the mathematical concepts behind the models
themselves. We hope that readers will be able to gain a deeper understand￾
ing of the basic questions in machine learning and connect practical ques￾
tions arising from the use of machine learning with fundamental choices
in the mathematical model.
We do not aim to write a classical machine learning book. Instead, our
intention is to provide the mathematical background, applied to four cen￾
tral machine learning problems, to make it easier to read other machine
learning textbooks.

Who Is the Target Audience?
As applications of machine learning become widespread in society, we
believe that everybody should have some understanding of its underlying
principles. This book is written in an academic mathematical style, which
enables us to be precise about the concepts behind machine learning. We
encourage readers unfamiliar with this seemingly terse style to persevere
and to keep the goals of each topic in mind. We sprinkle comments and
remarks throughout the text, in the hope that it provides useful guidance
with respect to the big picture.
The book assumes the reader to have mathematical knowledge commonly

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

Foreword 3
covered in high school mathematics and physics. For example, the reader
should have seen derivatives and integrals before, and geometric vectors
intwoorthreedimensions.Startingfromthere,wegeneralizethesecon-
cepts. Therefore, the target audience of the book includes undergraduate
university students, evening learners and learners participating in online
machinelearningcourses.
In analogy to music, there are three types of interaction that people
havewithmachinelearning:

Astute Listener Thedemocratizationofmachinelearningbythepro-

vision of open-source software, online tutorials and cloud-based tools al-
lowsuserstonotworryaboutthespecificsofpipelines.Userscanfocuson
extracting insights from data using off-the-shelf tools. This enables non-
tech-savvy domain experts to benefit from machine learning. This is sim-
ilar to listening to music; the user is able to choose and discern between
different types of machine learning, and benefits from it. More experi-
enced users are like music critics, asking important questions about the
applicationofmachinelearninginsocietysuchasethics,fairness,andpri-
vacy of the individual. We hope that this book provides a foundation for
thinkingaboutthecertificationandriskmanagementofmachinelearning
systems, and allows them to use their domain expertise to build better
machinelearningsystems.

Experienced Artist Skilledpractitionersofmachinelearningcanplug

andplaydifferenttoolsandlibrariesintoananalysispipeline.Thestereo-
typicalpractitionerwouldbeadatascientistorengineerwhounderstands
machine learning interfaces and their use cases, and is able to perform
wonderfulfeatsofpredictionfromdata.Thisissimilartoavirtuosoplay-
ing music, where highly skilled practitioners can bring existing instru-
ments to life and bring enjoyment to their audience. Using the mathe-
matics presented here as a primer, practitioners would be able to under-
stand the benefits and limits of their favorite method, and to extend and
generalize existing machine learning algorithms. We hope that this book
provides the impetus for more rigorous and principled development of
machinelearningmethods.

Fledgling Composer Asmachinelearningisappliedtonewdomains,

developersofmachinelearningneedtodevelopnewmethodsandextend
existing algorithms. They are often researchers who need to understand
themathematicalbasisofmachinelearninganduncoverrelationshipsbe-
tween different tasks. This is similar to composers of music who, within
therulesandstructureofmusicaltheory,createnewandamazingpieces.
Wehopethisbookprovidesahigh-leveloverviewofothertechnicalbooks
for people who want to become composers of machine learning. There is
a great need in society for new researchers who are able to propose and
explore novel approaches for attacking the many challenges of learning
fromdata.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

4 Foreword

Acknowledgments

We are grateful to many people who looked at early drafts of the book and
suffered through painful expositions of concepts. We tried to implement
their ideas that we did not vehemently disagree with. We would like to
especially acknowledge Christfried Webers for his careful reading of many
parts of the book, and his detailed suggestions on structure and presen￾
tation. Many friends and colleagues have also been kind enough to pro￾
vide their time and energy on different versions of each chapter. We have
been lucky to benefit from the generosity of the online community, who
have suggested improvements via github.com, which greatly improved
the book.
The following people have found bugs, proposed clarifications and sug￾
gested relevant literature, either via github.com or personal communica￾
tion. Their names are sorted alphabetically.
Abdul-Ganiy Usman Ellen Broad
Adam Gaier Fengkuangtian Zhu
Adele Jackson Fiona Condon
Aditya Menon Georgios Theodorou
Alasdair Tran He Xin
Aleksandar Krnjaic Irene Raissa Kameni
Alexander Makrigiorgos Jakub Nabaglo
Alfredo Canziani James Hensman
Ali Shafti Jamie Liu
Amr Khalifa Jean Kaddour
Andrew Tanggara Jean-Paul Ebejer
Angus Gruen Jerry Qiang
Antal A. Buss Jitesh Sindhare
Antoine Toisoul Le Cann John Lloyd
Areg Sarvazyan Jonas Ngnawe
Artem Artemev Jon Martin
Artyom Stepanov Justin Hsi
Bill Kromydas Kai Arulkumaran
Bob Williamson Kamil Dreczkowski
Boon Ping Lim Lily Wang
Chao Qu Lionel Tondji Ngoupeyou
Cheng Li Lydia Knufing¨
Chris Sherlock Mahmoud Aslan
Christopher Gray Mark Hartenstein
Daniel Mc Namara Mark van der Wilk
Daniel Wood Markus Hegland
Darren Siegel Martin Hewing
David Johnston Matthew Alger
Dawei Chen Matthew Lee

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

Foreword 5
Maximus Mc Cann Shakir Mohamed
Mengyan Zhang Shawn Berry
Michael Bennett Sheikh Abdul Raheem Ali
Michael Pedersen Sheng Xue
Minjeong Shin Sridhar Thiagarajan
Mohammad Malekzadeh Syed Nouman Hasany
Naveen Kumar
Szymon Brych
Nico Montali
Thomas Bu¨hler
Oscar Armas
Timur Sharapov
Patrick Henriksen
Tom Melamed
Patrick Wieschollek
Vincent Adam
Pattarawat Chormai
Vincent Dutordoir
Paul Kelly
Vu Minh
Petros Christodoulou
Wasim Aftab
Piotr Januszewski
Wen Zhi
Pranav Subramani
Wojciech Stokowiec
Quyu Kong
Xiaonan Chong
Ragib Zaman
Xiaowei Zhang
Rui Zhang
Yazhou Hao
Ryan-Rhys Griffiths
Yicheng Luo
Salomon Kabongo
Young Lee
Samuel Ogunmola
Sandeep Mavadia Yu Lu
Sarvesh Nikumbh Yun Cheng
Sebastian Raschka Yuxiao Huang
Senanayak Sesh Kumar Karri Zac Cranko
Seung-Heon Baek Zijian Cao
Shahbaz Chaudhary Zoe Nolan
Contributorsthroughgithub,whoserealnameswerenotlistedontheir
githubprofile,are:
Sam Data Mad insad empet
bumptiousmonkey Horizon P victor Bigand
idoamihai cs-maillist 17SKYE
deepakiim kudo23 jessjing1995
Wearealsoverygratefulto Parameswaran Ramanandthemanyanony-
mous reviewers, organized by Cambridge University Press, who read one
ormorechaptersofearlierversionsofthemanuscript,andprovidedcon-
structive criticism that led to considerable improvements. A special men-
tiongoesto Dinesh Singh Negi,our LATEXsupport,fordetailedandprompt
advice about LATEX-related issues. Last but not least, we are very grateful
to our editor Lauren Cowles, who has been patiently guiding us through
thegestationprocessofthisbook.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

6 Foreword

Table of Symbols

Symbol Typicalmeaning
a,b,c,α,β,γ Scalarsarelowercase
x, y, z Vectorsareboldlowercase
A, B, C Matricesarebolduppercase
x(cid:62), A(cid:62) Transposeofavectorormatrix

A−1 Inverseofamatrix

x, y Innerproductof x and y
(cid:104) (cid:105)
x(cid:62)y Dotproductof x and y
B = (b ,b ,b ) (Ordered)tuple

$$
1 2 3
$$

B = [b ,b ,b ] Matrixofcolumnvectorsstackedhorizontally

$$
1 2 3
$$

= b ,b ,b Setofvectors(unordered)

$$
1 2 3
$$

ZB, N{ } Integersandnaturalnumbers,respectively
R,C Realandcomplexnumbers,respectively
Rn n-dimensionalvectorspaceofrealnumbers
x Universalquantifier:forallx
∀
x Existentialquantifier:thereexistsx
∃
a := b a isdefinedas b
a =: b b isdefinedas a
a b a isproportionalto b,i.e., a = constant b
∝ ·
g f Functioncomposition:“g after f”
◦
Ifandonlyif
⇐⇒
= Implies
⇒
, Sets
A C
a aisanelementoftheset
∈A A
Emptyset
∅
D Numberofdimensions;indexedby d = 1,...,D
N Numberofdatapoints;indexedby n = 1,...,N
I Identitymatrixofsizem m

×
0 Matrixofzerosofsizem n

×
1 Matrixofonesofsizem n

×
e Standard/canonicalvector(where i isthecomponentthatis 1)

dim Dimensionalityofvectorspace
rk(A) Rankofmatrix A
Im(Φ) Imageoflinearmapping Φ
ker(Φ) Kernel(nullspace)ofalinearmapping Φ
span[b ] Span(generatingset)of b

$$
1 1
$$

tr(A) Traceof A
det(A) Determinantof A
Absolutevalueordeterminant(dependingoncontext)
|·|
Norm;Euclideanunlessspecified
(cid:107)·(cid:107)
λ Eigenvalueor Lagrangemultiplier
E Eigenspacecorrespondingtoeigenvalueλ

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

Foreword 7

Symbol Typicalmeaning
θ Parametervector
∂f Partialderivativeof f withrespectto x

df Totalderivativeof f withrespectto x

$$
dx
$$

Gradient
∇
L Lagrangian
Negativelog-likelihood
L(cid:0)n(cid:1) Binomialcoefficient, n choose k

V [x] Varianceof x withrespecttotherandomvariable X

E [x] Expectationof x withrespecttotherandomvariable X

Cov [x, y] Covariancebetween x and y.

X Y Z X isconditionallyindependentof Y given Z
⊥⊥ |
X p Randomvariable X isdistributedaccordingto p
(cid:0)∼ (cid:1)
µ, Σ Gaussiandistributionwithmean µ andcovariance Σ
N
Ber(µ) Bernoullidistributionwithparameter µ
Bin(N,µ) Binomialdistributionwithparameters N,µ
Beta(α,β) Betadistributionwithparameters α,β

Table of Abbreviations and Acronyms

Acronym Meaning
e.g. Exempligratia(Latin:forexample)
GMM Gaussianmixturemodel
i.e. Idest(Latin:thismeans)
i.i.d. Independent,identicallydistributed
MAP Maximumaposteriori
MLE Maximumlikelihoodestimation/estimator
ONB Orthonormalbasis
PCA Principalcomponentanalysis
PPCA Probabilisticprincipalcomponentanalysis
REF Row-echelonform
SPD Symmetric,positivedefinite
SVM Supportvectormachine

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

# Part Part I:

## Mathematical Foundations

### Content

9
Thismaterialwillbepublishedby Cambridge University Pressas Mathematicsfor Machine Learn-
ing by Marc Peter Deisenroth,A.Aldo Faisal,and Cheng Soon Ong.Thispre-publicationversionis
freetoviewanddownloadforpersonaluseonly.Notforre-distribution,re-saleoruseinderiva-
tiveworks. (cid:13)c by M.P.Deisenroth,A.A.Faisal,and C.S.Ong,2019. https://mml-book.com.

## 1 Introduction and Motivation

### Content

Machinelearningisaboutdesigningalgorithmsthatautomaticallyextract
valuableinformationfromdata.Theemphasishereison“automatic”,i.e.,
machinelearningisconcernedaboutgeneral-purposemethodologiesthat
canbeappliedtomanydatasets,whileproducingsomethingthatismean-
ingful. There are three concepts that are at the core of machine learning:
data,amodel,andlearning.

Since machine learning is inherently data driven, data is at the core data
of machine learning. The goal of machine learning is to design general-
purpose methodologies to extract valuable patterns from data, ideally
withoutmuchdomain-specificexpertise.Forexample,givenalargecorpus
of documents (e.g., books in many libraries), machine learning methods
can be used to automatically find relevant topics that are shared across
documents (Hoffman et al., 2010). To achieve this goal, we design mod-
els that are typically related to the process that generates data, similar to model
the dataset we are given. For example, in a regression setting, the model
would describe a function that maps inputs to real-valued outputs. To
paraphrase Mitchell (1997): A model is said to learn from data if its per-
formance on a given task improves after the data is taken into account.
The goal is to find good models that generalize well to yet unseen data,
which we may care about in the future. Learning can be understood as a learning
waytoautomaticallyfindpatternsandstructureindatabyoptimizingthe
parametersofthemodel.

While machine learning has seen many success stories, and software is
readily available to design and train rich and flexible machine learning
systems, we believe that the mathematical foundations of machine learn-
ing are important in order to understand fundamental principles upon
whichmorecomplicatedmachinelearningsystemsarebuilt.Understand-
ingtheseprinciplescanfacilitatecreatingnewmachinelearningsolutions,
understandinganddebuggingexistingapproaches,andlearningaboutthe
inherent assumptions and limitations of the methodologies we are work-
ingwith.
11
Thismaterialwillbepublishedby Cambridge University Pressas Mathematicsfor Machine Learn-
ing by Marc Peter Deisenroth,A.Aldo Faisal,and Cheng Soon Ong.Thispre-publicationversionis
freetoviewanddownloadforpersonaluseonly.Notforre-distribution,re-saleoruseinderiva-
tiveworks. (cid:13)c by M.P.Deisenroth,A.A.Faisal,and C.S.Ong,2019. https://mml-book.com.

12 Introduction and Motivation

1.1 Finding Words for Intuitions

A challenge we face regularly in machine learning is that concepts and
words are slippery, and a particular component of the machine learning
system can be abstracted to different mathematical concepts. For example,
the word “algorithm” is used in at least two different senses in the con￾
text of machine learning. In the first sense, we use the phrase “machine
learning algorithm” to mean a system that makes predictions based on in￾
predictor put data. We refer to these algorithms as predictors. In the second sense,
we use the exact same phrase “machine learning algorithm” to mean a
system that adapts some internal parameters of the predictor so that it
performs well on future unseen input data. Here we refer to this adapta￾
training tion as training a system.
This book will not resolve the issue of ambiguity, but we want to high￾
light upfront that, depending on the context, the same expressions can
mean different things. However, we attempt to make the context suffi￾
ciently clear to reduce the level of ambiguity.
The first part of this book introduces the mathematical concepts and
foundations needed to talk about the three main components of a machine
learning system: data, models, and learning. We will briefly outline these
components here, and we will revisit them again in Chapter 8 once we
have discussed the necessary mathematical concepts.
While not all data is numerical, it is often useful to consider data in
a number format. In this book, we assume that data has already been
appropriately converted into a numerical representation suitable for read￾
data as vectors ing into a computer program. Therefore, we think of data as vectors. As
another illustration of how subtle words are, there are (at least) three
different ways to think about vectors: a vector as an array of numbers (a
computer science view), a vector as an arrow with a direction and magni￾
tude (a physics view), and a vector as an object that obeys addition and
scaling (a mathematical view).
model A model is typically used to describe a process for generating data, sim￾
ilar to the dataset at hand. Therefore, good models can also be thought
of as simplified versions of the real (unknown) data-generating process,
capturing aspects that are relevant for modeling the data and extracting
hidden patterns from it. A good model can then be used to predict what
would happen in the real world without performing real-world experi￾
ments.
learning We now come to the crux of the matter, the learning component of
machine learning. Assume we are given a dataset and a suitable model.
Training the model means to use the data available to optimize some pa￾
rameters of the model with respect to a utility function that evaluates how
well the model predicts the training data. Most training methods can be
thought of as an approach analogous to climbing a hill to reach its peak.
In this analogy, the peak of the hill corresponds to a maximum of some

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

1.2Two Waysto Read This Book 13
desired performance measure. However, in practice, we are interested in
the model to perform well on unseen data. Performing well on data that
we have already seen (training data) may only mean that we found a
goodwaytomemorizethedata.However,thismaynotgeneralizewellto
unseen data, and, in practical applications, we often need to expose our
machinelearningsystemtosituationsthatithasnotencounteredbefore.
Letussummarizethemainconceptsofmachinelearningthatwecover
inthisbook:
Werepresentdataasvectors.
We choose an appropriate model, either using the probabilistic or opti-
mizationview.
Welearnfromavailabledatabyusingnumericaloptimizationmethods
withtheaimthatthemodelperformswellondatanotusedfortraining.

1.2 Two Ways to Read This Book

We can consider two strategies for understanding the mathematics for
machinelearning:

Bottom-up: Building up the concepts from foundational to more ad-

vanced. This is often the preferred approach in more technical fields,
such as mathematics. This strategy has the advantage that the reader
at all times is able to rely on their previously learned concepts. Unfor-
tunately, for a practitioner many of the foundational concepts are not
particularlyinterestingbythemselves,andthelackofmotivationmeans
thatmostfoundationaldefinitionsarequicklyforgotten.

Top-down: Drilling down from practical needs to more basic require-

ments. This goal-driven approach has the advantage that the readers
know at all times why they need to work on a particular concept, and
thereisaclearpathofrequiredknowledge.Thedownsideofthisstrat-
egyisthattheknowledgeisbuiltonpotentiallyshakyfoundations,and
thereadershavetorememberasetofwordsthattheydonothaveany
wayofunderstanding.
We decided to write this book in a modular way to separate foundational
(mathematical) concepts from applications so that this book can be read
inbothways.Thebookissplitintotwoparts,where Part Ilaysthemath-
ematical foundations and Part II applies the concepts from Part I to a set
of fundamental machine learning problems, which form four pillars of
machine learning as illustrated in Figure 1.1: regression, dimensionality
reduction,densityestimation,andclassification.Chaptersin Part Imostly
builduponthepreviousones,butitispossibletoskipachapterandwork
backward if necessary. Chapters in Part II are only loosely coupled and
canbereadinanyorder.Therearemanypointersforwardandbackward

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

14 Introduction and Motivation

| Machine Learning
y
R e gr e s si o n Di m e n si o n alit R e d u cti o n D e n sit y E sti m ati o n Cl a s si fi c ati o n
Vector Calculus Probability & Distributions Optimization | col_1 | col_2 |
| --- | --- | --- |
| Linear Algebra | Analytic Geometry | Matrix Decomposition |


Figure 1.1 The

between the two parts of the book to link mathematical concepts with
machine learning algorithms.
Of course there are more than two ways to read this book. Most readers
learn using a combination of top-down and bottom-up approaches, some￾
times building up basic mathematical skills before attempting more com￾
plex concepts, but also choosing topics based on applications of machine
learning.

Part I Is about Mathematics
The four pillars of machine learning we cover in this book (see Figure 1.1)
require a solid mathematical foundation, which is laid out in Part I.
We represent numerical data as vectors and represent a table of such
data as a matrix. The study of vectors and matrices is called linear algebra,
linear algebra which we introduce in Chapter 2. The collection of vectors as a matrix is
also described there.
Given two vectors representing two objects in the real world, we want
to make statements about their similarity. The idea is that vectors that
are similar should be predicted to have similar outputs by our machine
learning algorithm (our predictor). To formalize the idea of similarity be￾
tween vectors, we need to introduce operations that take two vectors as
input and return a numerical value representing their similarity. The con￾
analytic geometry struction of similarity and distances is central to analytic geometry and is
discussed in Chapter 3.
In Chapter 4, we introduce some fundamental concepts about matri￾
matrix ces and matrix decomposition. Some operations on matrices are extremely
decomposition useful in machine learning, and they allow for an intuitive interpretation
of the data and more efficient learning.
We often consider data to be noisy observations of some true underly￾
ing signal. We hope that by applying machine learning we can identify the
signal from the noise. This requires us to have a language for quantify￾
ing what “noise” means. We often would also like to have predictors that

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

1.2Two Waysto Read This Book 15
allow us to express some sort of uncertainty, e.g., to quantify the confi-
dence we have about the value of the prediction at a particular test data
point. Quantification of uncertainty is the realm of probability theory and probabilitytheory
iscoveredin Chapter6.
To train machine learning models, we typically find parameters that
maximize some performance measure. Many optimization techniques re-
quire the concept of a gradient, which tells us the direction in which to
search for a solution. Chapter 5 is about vector calculus and details the vectorcalculus
concept of gradients, which we subsequently use in Chapter 7, where we
talkabout optimization tofindmaxima/minimaoffunctions. optimization
Part II Is about Machine Learning
The second part of the book introduces four pillars of machine learning
as shown in Figure 1.1. We illustrate how the mathematical concepts in-
troduced in the first part of the book are the foundation for each pillar.
Broadlyspeaking,chaptersareorderedbydifficulty(inascendingorder).
In Chapter 8, we restate the three components of machine learning
(data, models, and parameter estimation) in a mathematical fashion. In
addition, we provide some guidelines for building experimental set-ups
that guard against overly optimistic evaluations of machine learning sys-
tems. Recall that the goal is to build a predictor that performs well on
unseendata.
In Chapter 9, we will have a close look at linear regression, where our linearregression
objectiveistofindfunctionsthatmapinputs x RD tocorrespondingob-
servedfunctionvaluesy R,whichwecaninterpretasthelabelsoftheir∈
∈
respective inputs. We will discuss classical model fitting (parameter esti-
mation) via maximum likelihood and maximum a posteriori estimation,
as well as Bayesian linear regression, where we integrate the parameters
outinsteadofoptimizingthem.
Chapter10focusesondimensionalityreduction,thesecondpillarin Fig- dimensionality
ure 1.1, using principal component analysis. The key objective of dimen- reduction
sionalityreductionistofindacompact,lower-dimensionalrepresentation
of high-dimensional data x RD, which is often easier to analyze than
∈
theoriginaldata.Unlikeregression,dimensionalityreductionisonlycon-
cerned about modeling the data – there are no labels associated with a
datapoint x.
In Chapter 11, we will move to our third pillar: density estimation. The densityestimation
objectiveofdensityestimationistofindaprobabilitydistributionthatde-
scribesagivendataset.Wewillfocuson Gaussianmixturemodelsforthis
purpose,andwewilldiscussaniterativeschemetofindtheparametersof
this model. As in dimensionality reduction, there are no labels associated
withthedatapoints x RD.However,wedonotseekalow-dimensional
∈
representation of the data. Instead, we are interested in a density model
thatdescribesthedata.
Chapter12concludesthebookwithanin-depthdiscussionofthefourth

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

16 Introduction and Motivation
classification pillar: classification. We will discuss classification in the context of support
vector machines. Similar to regression (Chapter 9), we have inputs x and
corresponding labels y. However, unlike regression, where the labels were
real-valued, the labels in classification are integers, which requires special
care.

1.3 Exercises and Feedback

We provide some exercises in Part I, which can be done mostly by pen and
paper. For Part II, we provide programming tutorials (jupyter notebooks)
to explore some properties of the machine learning algorithms we discuss
in this book.
We appreciate that Cambridge University Press strongly supports our
aim to democratize education and learning by making this book freely
available for download at
https://mml-book.com
where tutorials, errata, and additional materials can be found. Mistakes
can be reported and feedback provided using the preceding URL.

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

## 2 Linear Algebra

### m

Remark. The following properties are useful to find out whether vectors
arelinearlyindependent:
k vectors are either linearly dependent or linearly independent. There
isnothirdoption.
If at least one of the vectors x ,..., x is 0 then they are linearly de-

$$
1 k
$$

pendent.Thesameholdsiftwovectorsareidentical.
The vectors x ,...,x : x = 0,i = 1,...,k , k (cid:62) 2, are linearly

$$
1 k i
$$

{ (cid:54) }
dependent if and only if (at least) one of them is a linear combination
oftheothers.Inparticular,ifonevectorisamultipleofanothervector,
i.e., x = λx , λ R then the set x ,..., x : x = 0,i = 1,...,k

ij 1 ki

∈ { (cid:54) }
islinearlydependent.
Apracticalwayofcheckingwhethervectors x ,...,x V arelinearly

$$
1 k
$$

∈
independentistouse Gaussianelimination:Writeallvectorsascolumns

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

42 Linear Algebra
of a matrix A and perform Gaussian elimination until the matrix is in
rowechelonform(thereducedrow-echelonformisunnecessaryhere):

– The pivot columns indicate the vectors, which are linearly indepen-

dent of the vectors on the left. Note that there is an ordering of vec-
torswhenthematrixisbuilt.

– The non-pivot columns can be expressed as linear combinations of

thepivotcolumnsontheirleft.Forinstance,therow-echelonform
(cid:20) (cid:21)
1 3 0
(2.66)
0 0 2
tells us that the first and third columns are pivot columns. The sec-
ond column is a non-pivot column because it is three times the first
column.
All column vectors are linearly independent if and only if all columns
arepivotcolumns.Ifthereisatleastonenon-pivotcolumn,thecolumns
(and,therefore,thecorrespondingvectors)arelinearlydependent.

**Definition (Example 2):**
Example 2.14

Consider R4 with
    
1 1 1
−
 2  1  2
x1 =  3 , x2 = 0 , x3 = −1  . (2.67)
−
4 2 1
To check whether they are linearly dependent, we follow the general ap-
proachandsolve
    
1 1 1
−
 2  1  2
λ1x1 + λ2x2 + λ3x3 = λ1  3 + λ2 0 + λ3 −1  = 0 (2.68)
−
4 2 1
for λ ,...,λ . We write the vectors x , i = 1,2,3, as the columns of a

$$
13 i
$$

matrix and apply elementary row operations until we identify the pivot
columns:
   
1 1 1 1 1 1
− −
2 1 −2 (cid:32) (cid:32) 0 1 0. (2.69)
 3 0 1 ··· 0 0 1
−
4 2 1 0 0 0
Here,everycolumnofthematrixisapivotcolumn.Therefore,thereisno
non-trivial solution, and we require λ = 0,λ = 0,λ = 0 to solve the

$$
1 2 3
$$

equationsystem.Hence,thevectors x ,x ,x arelinearlyindependent.

$$
1 2 3
$$

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

2.5Linear Independence 43
Remark. Consider a vector space V with k linearly independent vectors
b ,..., b and m linearcombinations

$$
1 k k
$$

(cid:88)
x = λ b ,

$$
1 i_{1}i i=1
$$

.
.. (2.70)

(cid:88)
x = λ b.

m imi
i=1

Defining B = [b ,...,b ] as the matrix whose columns are the linearly

$$
1 k
$$

independentvectors b ,...,b ,wecanwrite

$$
1 k
$$

 
λ

$$
1j
$$

.
xj = Bλj , λj =  ..  , j = 1,...,m, (2.71)
λ

inamorecompactform.
We want to test whether x ,..., x are linearly independent. For this

$$
1 m
$$

purpose,wefollowthegeneralapproachoftestingwhen (cid:80)m ψ x = 0.

$$
j=1 j j
$$

With(2.71),weobtain

(cid:88) (cid:88) (cid:88)
ψ x = ψ Bλ =B ψ λ . (2.72)

jj jj jj j=1 j=1 j=1

This means that x ,..., x are linearly independent if and only if the

$$
1 m
$$

{ }
columnvectors λ ,...,λ arelinearlyindependent.

$$
1 m
$$

{ }
♦
Remark. Inavectorspace V , m linearcombinationsof k vectors x ,..., x

$$
1 k
$$

arelinearlydependentif m > k.
♦

**Definition (Example 2):**
Example 2.15

Considerasetoflinearlyindependentvectors b , b , b , b Rn and

$$
1 2 3 4
$$

∈
x = b 2b + b b

$$
1 1 2 3 4
$$

− −
x = 4b 2b + 4b

$$
2 − 1− 2 4.
$$ ((2.73))

x = 2b + 3b b 3b

$$
3 1 2 3 4
$$

− −
x = 17b 10b + 11b + b

$$
4 1 2 3 4
$$

−
Are the vectors x ,...,x Rn linearly independent? To answer this

$$
1 4
$$

∈
question,weinvestigatewhetherthecolumnvectors
    
1 4 2 17
− 
 2  2  3   10
−  , −  ,   , −  (2.74)
 1   0   1  11 
 1 4 −3 1 
− −

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

44 Linear Algebra

$$
are linearly independent. The reduced row-echelon form of the corre￾ sponding linear equation system with coefficient matrix 1 −4 2 17 −2 −2 3 −10 A  = 1 0 −1 11    −1 4 −3 1 is given as 1 0 0 −7 0 1 0 −15   0 0 1 −18 .   0 0 0 0 We see that the corresponding linear equation system is non-trivially solv￾ able: The last column is not a pivot column, and x_{4} = −7x_{1}−15x_{2}−18x_{3}. Therefore, x_{1}, x_{4} are linearly dependent as x_{4} can be expressed as a . . . , linear combination of x_{1}, x_{3}. . . . ,
$$ ((2.75))

2.6 Basis and Rank

In a vector space V we are particularly interested in sets of vectors A that
,
possess the property that any vector v ∈ V can be obtained by a linear
combination of vectors in A. These vectors are special vectors, and in the
following, we will characterize them.

2.6.1 Generating Set and Basis
Definition 2.13 (Generating Set and Span). Consider a vector space V =

(V, +, ·) and set of vectors A = {x1, . . . , xk} ⊆ V. If every vector v ∈
V can be expressed as a linear combination of x1, xk, A is called a
. . . ,
generating set generating set of V The set of all linear combinations of vectors in A is
.
span called the span of A. If A spans the vector space V, we write V = span[A]
or V = span[x1, . . . , xk].
Generating sets are sets of vectors that span vector (sub)spaces, i.e.,
every vector can be represented as a linear combination of the vectors
in the generating set. Now, we will be more specific and characterize the
smallest generating set that spans a vector (sub)space.

$$
Definition 2.14 (Basis). Consider a vector space V = (V, +, ·) and A ⊆
$$

minimal V. A generating set A of V is called minimal if there exists no smaller set
A˜ ⊆ A ⊆ V that spans V Every linearly independent generating set of V
.
basis is minimal and is called a basis of V
.

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

2.6Basisand Rank 45
Let V = ( ,+, ) be a vector space and , = . Then, the
V · B ⊆ V B (cid:54) ∅
followingstatementsareequivalent: Abasisisaminimal

generatingsetanda

isabasisof V . maximallinearly
B
isaminimalgeneratingset. independentsetof
B vectors.
isamaximallinearlyindependentsetofvectorsin V ,i.e.,addingany
B
othervectortothissetwillmakeitlinearlydependent.
Everyvectorx Visalinearcombinationofvectorsfrom ,andevery
∈ B
linearcombinationisunique,i.e.,with

(cid:88) (cid:88)
x= λ b = ψ b (2.77)

$$
iiii i=1 i=1
$$

and λ ,ψ R, b itfollowsthat λ = ψ , i = 1,...,k.

ii i i i

∈ ∈B

**Definition (Example 2):**
Example 2.16

In R3,the canonical/standardbasis is canonicalbasis
     
1 0 0
 
= 0 , 1 , 0 . (2.78)
B 0 0 1
Differentbasesin R3 are
           
1 1 1 0.5 1.8 2.2
  −
1 = 0 , 1 , 1 , 2 = 0.8 , 0.3 ,  1.3 . (2.79)
B B −
 0 0 1   0.4 0.3 3.5 
Theset
     
1 2 1
 
 
2  1  1 
=  ,− ,  (2.80)
A 3  0   0 
 
4 2 4
−
is linearly independent, but not a generating set (and no basis) of R4:
Forinstance,thevector [1, 0, 0, 0](cid:62) cannotbeobtainedbyalinearcom-
binationofelementsin .
A

Remark. Every vector space V possesses a basis . The preceding exam-
B
ples show that there can be many bases of a vector space V , i.e., there is
nouniquebasis.However,allbasespossessthesamenumberofelements,
the basisvectors. basisvector
♦
We only consider finite-dimensional vector spaces V . In this case, the
dimension of V isthenumberofbasisvectorsof V ,andwewrite dim(V ). dimension
If U V is a subspace of V , then dim(U) (cid:54) dim(V ) and dim(U) =
⊆

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

46 Linear Algebra
dim(V ) if and only if U = V . Intuitively, the dimension of a vector space
can be thought of as the number of independent directions in this vector
Thedimensionofa space.

Remark. The dimension of a vector space is not necessarily the number
correspondstothe (cid:20)(cid:21)
0
numberofitsbasis of elements in a vector. For instance, the vector space V = span[ ] is
vectors. 1
one-dimensional,althoughthebasisvectorpossessestwoelements.
♦
Remark. A basis of a subspace U = span[x ,..., x ] Rn can be found

$$
1 m
$$

⊆
byexecutingthefollowingsteps:
1. Writethespanningvectorsascolumnsofamatrix A
2. Determinetherow-echelonformof A.
3. The spanning vectors associated with the pivot columns are a basis of
U.

**Definition (Example 2):**
Example 2.17 (Determining a Basis)

Foravectorsubspace U R5,spannedbythevectors
⊆
       
1 2 3 1
−
 2   1  4  8 
x =  1, x = −1 , x = −3 , x =  5 R5, (2.81)

$$
1 2 3 4
$$

−     −∈
 1  2   5   6
− −
1 2 3 1
− − −
weareinterestedinfindingoutwhichvectors x ,..., x areabasisfor U.

$$
1 4
$$

For this, we need to check whether x ,...,x are linearly independent.

$$
1 4
$$

Therefore,weneedtosolve

$$
4
$$

(cid:88)
λ x = 0 , (2.82)

$$
i i i=1
$$

whichleadstoahomogeneoussystemofequationswithmatrix
 
1 2 3 1
−
2 1 4 8
(cid:2) (cid:3)  − − 
x1, x2, x3, x4 =  1 1 3 5 . (2.83)
− −
 1 2 5 6
− −
1 2 3 1
− − −
With the basic transformation rules for systems of linear equations, we
obtaintherow-echelonform
   
1 2 3 1 1 2 3 1
− −
2 1 4 8 0 1 2 2
 1 −1 −3 5 (cid:32) (cid:32)  0 0 0 −1.
− − ···  
1 2 5 6 0 0 0 0
− −
1 2 3 1 0 0 0 0
− − −

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

2.6Basisand Rank 47

Since the pivot columns indicate which set of vectors is linearly indepen-
dent, we see from the row-echelon form that x , x , x are linearly inde-

$$
1 2 4
$$

pendent(becausethesystemoflinearequations λ x +λ x +λ x = 0

$$
1 1 2 2 4 4
$$

can only be solved with λ = λ = λ = 0). Therefore, x ,x ,x is a

$$
1 2 4 1 2 4
$$

{ }
basisof U.

2.6.2 Rank

The number of linearly independent columns of a matrix A Rm×n
∈
equals the number of linearly independent rows and is called the rank rank
of A andisdenotedby rk(A).
Remark. Therankofamatrixhassomeimportantproperties:
rk(A) = rk(A(cid:62)),i.e.,thecolumnrankequalstherowrank.
The columns of A Rm×n span a subspace U Rm with dim(U) =
∈ ⊆
rk(A). Later we will call this subspace the image or range. A basis of
U can be found by applying Gaussian elimination to A to identify the
pivotcolumns.
The rows of A Rm×n span a subspace W Rn with dim(W) =
∈ ⊆
rk(A). A basis of W can be found by applying Gaussian elimination to
A(cid:62).
For all A Rn×n it holds that A is regular (invertible) if and only if
∈
rk(A) = n.
For all A Rm×n and all b Rm it holds that the linear equation
∈ ∈
system Ax = b can be solved if and only if rk(A) = rk(A b), where
|
A b denotestheaugmentedsystem.
For| A Rm×n the subspace of solutions for Ax = 0 possesses dimen-
∈
sion n rk(A). Later, we will call this subspace the kernel or the null kernel
−
space. nullspace
A matrix A Rm×n has full rank if its rank equals the largest possible fullrank
∈
rank for a matrix of the same dimensions. This means that the rank of
afull-rankmatrixisthelesserofthenumberofrowsandcolumns,i.e.,
rk(A) = min(m,n). A matrix is said to be rank deficient if it does not rankdeficient
havefullrank.

**Definition (Example 2):**
Example 2.18 (Rank)

 
1 0 1
A = 0 1 1.
0 0 0
A hastwolinearlyindependentrows/columnssothat rk(A) = 2.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

48 Linear Algebra

 
1 2 1
A =  2 3 1 .
− −
3 5 0
Weuse Gaussianeliminationtodeterminetherank:
   
1 2 1 1 2 1
 2 3 1 (cid:32) (cid:32) 0 1 3. (2.84)
−− ···
3 5 0 0 0 0
Here,weseethatthenumberoflinearlyindependentrowsandcolumns
is2,suchthat rk(A) = 2.

2.7 Linear Mappings

In the following, we will study mappings on vector spaces that preserve
their structure, which will allow us to define the concept of a coordinate.
Inthebeginningofthechapter,wesaidthatvectorsareobjectsthatcanbe
added together and multiplied by a scalar, and the resulting object is still
a vector. We wish to preserve this property when applying the mapping:
Consider two real vector spaces V,W. A mapping Φ : V W preserves
→
thestructureofthevectorspaceif
Φ(x + y) = Φ(x)+Φ(y) (2.85)
Φ(λx) = λ Φ(x) (2.86)
for all x,y V and λ R. We can summarize this in the following
∈ ∈
definition:

**Definition (Definition 2):**
Definition 2.15 (Linear Mapping). For vector spaces V,W, a mapping

linearmapping Φ : V W is called a linear mapping (or vector space homomorphism/
→
vectorspace lineartransformation)if

x, y V λ,ψ R : Φ(λx + ψy) = λ Φ(x)+ ψ Φ(y) . (2.87)

∀ ∈ ∀ ∈

It turns out that we can represent linear mappings as matrices (Sec-
tion2.7.1).Recallthatwecanalsocollectasetofvectorsascolumnsofa
matrix. When working with matrices, we have to keep in mind what the
matrixrepresents:alinearmappingoracollectionofvectors.Wewillsee
more about linear mappings in Chapter 4. Before we continue, we will
brieflyintroducespecialmappings.

**Definition (Definition 2):**
Definition 2.16 (Injective,Surjective,Bijective). Consideramapping Φ :

,where , canbearbitrarysets.Then Φiscalled
V → W V W

Injective if x, y : Φ(x) = Φ(y) = x = y.

∀ ∈V ⇒
Surjectiveif Φ( )= .

V W
Bijective ifitisinjectiveandsurjective.

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

2.7Linear Mappings 49
If Φ is surjective, then every element in can be “reached” from
W V
using Φ. A bijective Φ can be “undone”, i.e., there exists a mapping Ψ :
so that Ψ Φ(x) = x. This mapping Ψ is then called the inverse
W → V ◦
of Φ andnormallydenotedby Φ−1.
Withthesedefinitions,weintroducethefollowingspecialcasesoflinear
mappingsbetweenvectorspaces V and W :

Isomorphism: Φ : V W linearandbijective

→
Endomorphism: Φ : V V linear

→
Automorphism: Φ : V V linearandbijective
→
We define id V : V V , x x as the identity mapping or identity identitymapping
→ (cid:55)→
automorphism in V . identity

**Definition (Example 2):**
Example 2.19 (Homomorphism)

Themapping Φ : R2 C, Φ(x) = x + ix ,isahomomorphism:

$$
1 2
$$

→
(cid:18)(cid:20) (cid:21) (cid:20) (cid:21)(cid:19)
x y
Φ 1 + 1 = (x + y )+ i(x + y ) = x + ix + y + iy

$$
x y 1 1 2 2 1 2 1 2 2 2
$$

$$
(cid:18)(cid:20) (cid:21)(cid:19) (cid:18)(cid:20) (cid:21)(cid:19) x y =\Phi 1 +\Phi 1 x y
$$

$$
2 2
$$

(cid:18) (cid:20) (cid:21)(cid:19) (cid:18)(cid:20) (cid:21)(cid:19)
x x
Φ λ 1 = λx + λix = λ(x + ix ) = λ Φ 1 .

$$
x 1 2 1 2 x 2 2
$$

(2.88)
This also justifies why complex numbers can be represented as tuples in
R2:Thereisabijectivelinearmappingthatconvertstheelementwiseaddi-
tionoftuplesin R2 intothesetofcomplexnumberswiththecorrespond-
ingaddition.Notethatweonlyshowedlinearity,butnotthebijection.

Theorem2.17 (Theorem3.59in Axler(2015)). Finite-dimensionalvector

spaces V and W areisomorphicifandonlyif dim(V ) = dim(W ).
Theorem 2.17 states that there exists a linear, bijective mapping be-
tween two vector spaces of the same dimension. Intuitively, this means
that vector spaces of the same dimension are kind of the same thing, as
theycanbetransformedintoeachotherwithoutincurringanyloss.
Theorem 2.17 also gives us the justification to treat Rm×n (the vector
space of m n-matrices) and Rmn (the vector space of vectors of length
×
mn) the same, as their dimensions are mn, and there exists a linear, bi-
jectivemappingthattransformsoneintotheother.
Remark. Considervectorspaces V,W,X.Then:
For linear mappings Φ : V W and Ψ : W X, the mapping
→ →
Ψ Φ : V X isalsolinear.
◦ →
If Φ : V W is an isomorphism, then Φ−1 : W V is an isomor-
→ →
phism,too.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

50 Linear Algebra

Figure 2.8 Two

| col_0 | col_1 | col_2 | col_3 | col_4 | col_5 |
| --- | --- | --- | --- | --- | --- |
|  |  |  |  |  |  |
|  |  |  |  |  |  |
|  |  |  | x |  |  |
| e
2 |  |  |  |  |  |
|  | e
1 |  |  |  |  |


different coordinate
systems defined by
two sets of basis

vectors. A vector x

$$
If \Phi : V \rightarrow W, \Psi : V \rightarrow W are linear, then \Phi + \Psi and \lambda \Phi, \lambda \in R, are linear, too. ♦
$$

2.7.1 Matrix Representation of Linear Mappings

$$
Any n-dimensional vector space is isomorphic to Rn (Theorem 2.17). We consider a basis {b_{1}, bn} of an n-dimensional vector space V In the . . . , . following, the order of the basis vectors will be important. Therefore, we write B (b_{1}, bn) = . . . , ordered basis and call this n-tuple an ordered basis of V . Remark (Notation). We are at the point where notation gets a bit tricky. Therefore, we summarize some parts here. B = (b_{1}, . . . , bn) is an ordered basis, B = {b_{1}, . . . , bn} is an (unordered) basis, and B = [b_{1}, . . . , bn] is a matrix whose columns are the vectors b_{1}, bn. ♦ . . . ,
$$ ((2.89))

**Definition (Definition 2):**
Definition 2.18 (Coordinates). Consider a vector space V and an ordered

$$
basis B = (b_{1}, . . . , bn) of V. For any x \in V we obtain a unique represen￾ tation (linear combination) x = \alpha_{1}b_{1} + . . . + \alphanbn coordinate of x with respect to B. Then \alpha_{1}, \alphan are the coordinates of x with . . . , respect to B, and the vector   \alpha_{1} \alpha =  ...  \in Rn \alphan coordinate vector is the coordinate vector/coordinate representation of x with respect to the coordinate ordered basis B.
$$ ((2.90))

representation
Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

2.7Linear Mappings 51
Abasiseffectivelydefinesacoordinatesystem.Wearefamiliarwiththe
Cartesian coordinate system in two dimensions, which is spanned by the
canonical basis vectors e , e . In this coordinate system, a vector x R2

$$
1 2
$$

∈
has a representation that tells us how to linearly combine e and e to

$$
1 2
$$

obtain x. However, any basis of R2 defines a valid coordinate system,
and the same vector x from before may have a different coordinate rep-
resentation in the (b , b ) basis. In Figure 2.8, the coordinates of x with

$$
1 2
$$

respect to the standard basis (e , e ) is [2, 2](cid:62). However, with respect to

$$
1 2
$$

the basis (b ,b ) the same vector x is represented as [1.09,0.72](cid:62), i.e.,

$$
1 2
$$

x = 1.09b +0.72b . In the following sections, we will discover how to

$$
1 2
$$

obtainthisrepresentation.

**Definition (Example 2):**
Example 2.20
Let us have a look at a geometric vector x R2 with coordinates [2, 3](cid:62) Figure2.9

withrespecttothestandardbasis (e , e ) of∈R2.Thismeans,wecanwrite Differentcoordinate

$$
1 2
$$

x = 2e +3e . However, we do not have to choose the standard basis to representationsofa

$$
1 2 vector x,depending
$$

representthisvector.Ifweusethebasisvectors b = [1, 1](cid:62), b = [1, 1](cid:62)

$$
1 − 2 onthechoiceof
$$

wewillobtainthecoordinates 1[ 1, 5](cid:62) torepresentthesamevectorwith basis.
2 −
respectto (b , b ) (see Figure2.9).

1 2 x =2e1 +3e2
x = −12b1 + 52b2

Remark. For an n-dimensional vector space V and an ordered basis B
of V , the mapping Φ : Rn V , Φ(e ) = b , i = 1,...,n, is linear

→
(and because of Theorem 2.17 an isomorphism), where (e1,...,en) is e2
thestandardbasisof Rn. b2

♦
Nowwearereadytomakeanexplicitconnectionbetweenmatricesand b1
linearmappingsbetweenfinite-dimensionalvectorspaces.

**Definition (Definition 2):**
Definition 2.19 (Transformation Matrix). Consider vector spaces V,W

withcorresponding(ordered)bases B = (b ,..., b ) and C = (c ,..., c ).

$$
1 n 1 m
$$

Moreover,weconsideralinearmapping Φ : V W.For j 1,...,n ,
→ ∈{ }

(cid:88)
Φ(b )=α c + +α c = α c (2.92)

j 1j1 mjm iji

$$
i=1
$$

istheuniquerepresentationof Φ(b ) withrespectto C.Then,wecallthe

m n-matrix A ,whoseelementsaregivenby

$$
\Phi
$$

×
A (i,j)=α , (2.93)

$$
\Phi ij
$$

the transformation matrix of Φ (with respect to the ordered bases B of V transformation
and C of W ). matrix
The coordinates of Φ(b ) with respect to the ordered basis C of W

are the j-th column of A . Consider (finite-dimensional) vector spaces

$$
\Phi
$$

V,W with ordered bases B,C and a linear mapping Φ : V W with
→

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

52 Linear Algebra
transformation matrix A . If xˆ is the coordinate vector of x V with

$$
\Phi
$$

∈
respect to B and yˆ the coordinate vector of y = Φ(x) W with respect
∈
to C,then
yˆ = A xˆ . (2.94)

$$
\Phi
$$

Thismeansthatthetransformationmatrixcanbeusedtomapcoordinates
with respect to an ordered basis in V to coordinates with respect to an
orderedbasisin W .

**Definition (Example 2):**
Example 2.21 (Transformation Matrix)

Consider a homomorphism Φ : V W and ordered bases B =
→
(b ,..., b ) of V and C = (c ,..., c ) of W .With

$$
1 3 1 4
$$

Φ(b ) = c c +3c c

$$
1 1 2 3 4
$$

− −
Φ(b ) = 2c + c +7c +2c (2.95)

$$
2 1 2 3 4
$$

Φ(b ) = 3c + c +4c

$$
3 2 3 4
$$

the transformation matrix A with respect to B and C satisfies Φ(b ) =

$$
\Phi k
$$

(cid:80)4 α c for k = 1,..., 3 andisgivenas

$$
i=1 ik i
$$

 
1 2 0
 1 1 3
A = [α ,α ,α ] = −  , (2.96)

$$
\Phi 1 2 3 3 7 1
$$

1 2 4
−
wherethe α , j = 1, 2, 3, arethecoordinatevectorsof Φ(b ) withrespect

to C.

**Definition (Example 2):**
Example 2.22 (Linear Transformations of Vectors)

Figure2.10 Three

examplesoflinear
transformationsof
thevectorsshown
asdotsin(a);
(b)Rotationby 45◦;
(c)Stretchingofthe
horizontal
(a)Originaldata. (b)Rotationby45◦. (c) Stretch along the (d) General linear
coordinatesby 2;
horizontalaxis. mapping.
(d)Combinationof

reflection,rotation We consider three linear transformations of a set of vectors in R2 with

thetransformationmatrices
(cid:20)cos(π) sin(π)(cid:21) (cid:20)2 0(cid:21) 1 (cid:20)3 1(cid:21)
A = 4 − 4 ,A = ,A = − . (2.97)
1 sin(π) cos(π) 2 0 1 3 2 1 1

$$
44 −
$$

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

2.7Linear Mappings 53

Figure2.10givesthreeexamplesoflineartransformationsofasetofvec-
tors.Figure2.10(a)shows 400 vectorsin R2,eachofwhichisrepresented
by a dot at the corresponding (x ,x )-coordinates. The vectors are ar-

$$
1 2
$$

rangedinasquare.Whenweusematrix A in(2.97)tolinearlytransform

$$
1
$$

eachofthesevectors,weobtaintherotatedsquarein Figure2.10(b).Ifwe
apply the linear mapping represented by A , we obtain the rectangle in

$$
2
$$

Figure2.10(c)whereeach x -coordinateisstretchedby 2.Figure2.10(d)

$$
1
$$

showstheoriginalsquarefrom Figure2.10(a)whenlinearlytransformed
using A ,whichisacombinationofareflection,arotation,andastretch.

$$
3
$$

2.7.2 Basis Change

Inthefollowing,wewillhaveacloserlookathowtransformationmatrices
of a linear mapping Φ : V W change if we change the bases in V and
→
W .Considertwoorderedbases
B = (b ,...,b ), B˜ = (˜b ,...,b˜ ) (2.98)

$$
1 n 1 n
$$

of V andtwoorderedbases
C = (c ,...,c ), C˜ = (˜c ,...,c˜ ) (2.99)

$$
1 m 1 m
$$

of W. Moreover, A Rm×n is the transformation matrix of the linear

$$
\Phi
$$

mapping Φ : V W withrespecttothebases∈ B and C,and A˜ Rm×n

$$
\Phi
$$

is the corresponding→ transformation mapping with respect to B˜∈and C˜.
In the following, we will investigate how A and A˜ are related, i.e., how/
whether we can transform A into A˜ if we choose to perform a basis

$$
\Phi \Phi
$$

changefrom B,C to B,˜ C˜.
Remark. We effectively get different coordinate representations of the
identity mapping id . In the context of Figure 2.9, this would mean to

map coordinates with respect to (e , e ) onto coordinates with respect to

$$
1 2
$$

(b , b ) without changing the vector x. By changing the basis and corre-

$$
1 2
$$

spondingly the representation of vectors, the transformation matrix with
respect to this new basis can have a particularly simple form that allows
forstraightforwardcomputation.
♦

**Definition (Example 2):**
Example 2.23 (Basis Change)

Consideratransformationmatrix
(cid:20) (cid:21)
2 1
A= (2.100)
1 2
withrespecttothecanonicalbasisin R2.Ifwedefineanewbasis
(cid:20) (cid:21) (cid:20) (cid:21)
1 1
B=( , ) (2.101)
1 1
−

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

54 Linear Algebra

weobtainadiagonaltransformationmatrix
(cid:20) (cid:21)
3 0
A˜= (2.102)
0 1
withrespectto B,whichiseasiertoworkwiththan A.

In the following, we will look at mappings that transform coordinate
vectors with respect to one basis into coordinate vectors with respect to
a different basis. We will state our main result first and then provide an
explanation.

Theorem2.20 (Basis Change). Foralinearmapping Φ : V W ,ordered

→
bases
B = (b ,...,b ), B˜ = (˜b ,...,b˜ ) (2.103)

$$
1 n 1 n
$$

of V and
C = (c ,...,c ), C˜ = (˜c ,...,c˜ ) (2.104)

$$
1 m 1 m
$$

of W, and a transformation matrix A of Φ with respect to B and C, the

$$
\Phi
$$

correspondingtransformationmatrix A˜ withrespecttothebases B˜ and C˜

$$
\Phi
$$

isgivenas
A˜ = T −1A S . (2.105)

$$
\Phi \Phi
$$

Here, S Rn×n is the transformation matrix of id that maps coordinates

withrespectto∈ B˜ ontocoordinateswithrespectto B,and T Rm×m isthe
transformation matrix of id that maps coordinates with respect∈ to C˜ onto

coordinateswithrespectto C.
Proof Following Drumm and Weil (2001), we can write the vectors of
the new basis B˜ of V as a linear combination of the basis vectors of B,
suchthat

(cid:88)
b˜ =s b + +s b = s b , j=1,...,n. (2.106)

j 1j1 njn iji

$$
i=1
$$

Similarly, we write the new basis vectors C˜ of W as a linear combination
ofthebasisvectorsof C,whichyields

(cid:88)
c˜ =t c + +t c = t c , k=1,...,m. (2.107)

k 1k1 mkm lkl

$$
l=1
$$

We define S = ((s )) Rn×n as the transformation matrix that maps

∈
coordinates with respect to B˜ onto coordinates with respect to B and
T = ((t )) Rm×m as the transformation matrix that maps coordinates

withrespectto∈ C˜ ontocoordinateswithrespectto C.Inparticular,the jth
column of S is the coordinate representation of b˜ with respect to B and

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

2.7Linear Mappings 55
the kthcolumnof T isthecoordinaterepresentationof c˜ withrespectto

C.Notethatboth S and T areregular.
Wearegoingtolookat Φ(˜b ) fromtwoperspectives.First,applyingthe

mapping Φ,wegetthatforall j = 1,...,n
(cid:32) (cid:33)

m m m mm

Φ(˜b )=(cid:88)a˜ c˜ (2.107)= (cid:88)a˜ (cid:88)t c =(cid:88) (cid:88)t a˜ c , (2.108)

j kjk kj lkl lkkj l

(cid:124) (cid:123)(cid:122) (cid:125)

$$
k=1 k=1 l=1 l=1 k=1 \inW
$$

where we first expressed the new basis vectors c˜ W as linear com-

∈
binations of the basis vectors c W and then swapped the order of

∈
summation.
Alternatively, when we express the b˜ V as linear combinations of

∈
b V,wearriveat

∈
(cid:32) (cid:33)

n n nm

Φ(˜b ) (2.106)= Φ (cid:88) s b = (cid:88) s Φ(b ) = (cid:88) s (cid:88) a c (2.109a)

j iji ij i ij lil
i=1 i=1 i=1 l=1

(cid:32) (cid:33)

(cid:88) (cid:88)
= as c, j=1,...,n, (2.109b)

liij l
l=1 i=1

where we exploited the linearity of Φ. Comparing (2.108) and (2.109b),
itfollowsforall j = 1,...,n and l = 1,...,m that

(cid:88) (cid:88)
t a˜ = as (2.110)

$$
lk kj li ij k=1 i=1
$$

and,therefore,
T A˜ = A S Rm×n , (2.111)

$$
\Phi \Phi
$$

∈
suchthat
A˜ = T −1A S , (2.112)

$$
\Phi \Phi
$$

whichproves Theorem2.20.
Theorem2.20tellsusthatwithabasischangein V (B isreplacedwith
B˜) and W (C is replaced with C˜), the transformation matrix A of a

$$
\Phi
$$

linearmapping Φ : V W isreplacedbyanequivalentmatrix A˜ with

$$
\Phi
$$

$$
\rightarrow A˜ = T −1A S.
$$ ((2.113))

$$
\Phi \Phi
$$

Figure 2.11 illustrates this relation: Consider a homomorphism Φ : V
W and ordered bases B, B˜ of V and C, C˜ of W. The mapping Φ is an→

instantiation of Φ and maps basis vectors of B onto linear combinations
ofbasisvectorsof C.Assumethatweknowthetransformationmatrix A

$$
\Phi
$$

of Φ withrespectto theorderedbases B,C.Whenwe performabasis

change from B to B˜ in V and from C to C˜ in W, we can determine the

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

56 Linear Algebra

$$
Figure 2.11 For a \Phi \Phi
$$

$$
Vectorspaces V W V W homomorphism \Phi:V\rightarrowWand B \PhiCB C B \PhiCB C ordered bases B, B˜ A\Phi A\Phi of V and C, C˜ of W Ordered bases \PsiBB˜ S T \XiCC˜ \PsiBB˜ S T−1 \XiCC˜ = \Xi−1CC˜ (markedinblue), A˜ A˜ B˜ \Phi C˜ B˜ \Phi C˜ we can express the \PhiC˜B˜ \PhiC˜B˜ mapping \PhiC˜B˜ with respect to the bases
$$

B,˜ C˜ equivalently as corresponding transformation matrix A˜ Φ as follows: First, we find the ma￾

a composition of the

$$
homomorphisms trix representation of the linear mapping \PsiBB˜ : V \rightarrow V that maps coordi￾ \PhiC˜B˜ = nates with respect to the new basis B˜ onto the (unique) coordinates with \XiCC˜ ◦ \PhiCB ◦ \PsiBB˜ respect to the “old” basis B (in V). Then, we use the transformation ma￾ with respect to the trix A\Phi of \PhiCB : V \rightarrow W to map these coordinates onto the coordinates
$$

bases in the

$$
subscripts. The with respect to C in W. Finally, we use a linear mapping \XiCC˜ : W \rightarrow W corresponding to map the coordinates with respect to C onto coordinates with respect to transformation C˜. Therefore, we can express the linear mapping \PhiC˜B˜ as a composition of matrices are in red. linear mappings that involve the “old” basis: \PhiC˜B˜ = \XiCC˜ ◦ \PhiCB ◦ \PsiBB˜ = \Xi−1CC˜ ◦ \PhiCB ◦ \PsiBB˜ . Concretely, we use \PsiBB˜ = id V and \XiCC˜ = id W, i.e., the identity mappings that map vectors onto themselves, but with respect to a different basis.
$$ ((2.114))

$$
equivalent Definition 2.21 (Equivalence). Two matrices A, A˜ \in Rm\timesn are equivalent
$$

$$
if there exist regular matrices S \in Rn\timesn and T \in Rm\timesm, such that A˜ T−1AS. =
$$

$$
similar Definition 2.22 (Similarity). Two matrices A, A˜ \in Rn\timesn are similar if
$$

$$
there exists a regular matrix S \in Rn\timesn with A˜ = S−1AS Remark. Similar matrices are always equivalent. However, equivalent ma￾ trices are not necessarily similar. ♦ Remark. Consider vector spaces V, W, X. From the remark that follows Theorem 2.17, we already know that for linear mappings \Phi : V \rightarrow W and \Psi : W \rightarrow X the mapping \Psi ◦ \Phi : V \rightarrow X is also linear. With transformation matrices A\Phi and A\Psi of the corresponding mappings, the overall transformation matrix is A\Psi◦\Phi A\PsiA\Phi. ♦ = In light of this remark, we can look at basis changes from the perspec￾ tive of composing linear mappings: A\Phi is the transformation matrix of a linear mapping \PhiCB : V \rightarrow W with respect to the bases B, C. A˜ \Phi is the transformation matrix of the linear mapping \PhiC˜B˜ : V \rightarrow W with respect to the bases B,˜ C˜. S is the transformation matrix of a linear mapping \PsiBB˜ : V \rightarrow V (automorphism) that represents B˜ in terms of B. Normally, \Psi = id V is the identity mapping in V .
$$

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

2.7Linear Mappings 57
T is the transformation matrix of a linear mapping Ξ : W W
(automorphism)thatrepresents C˜ intermsof C.Normally,CC˜ Ξ = id→ is

theidentitymappingin W .
If we (informally) write down the transformations just in terms of bases,
then A : B C, A˜ : B˜ C˜, S : B˜ B, T : C˜ C and

$$
\Phi \Phi
$$

T−1 : C C˜,and→ → → →
→
B˜ C˜=B˜ B C C˜ (2.115)
→ → → →
A˜ = T −1A S . (2.116)

$$
\Phi \Phi
$$

Notethattheexecutionorderin(2.116)isfromrighttoleftbecausevec-
tors are multiplied at the right-hand side so that x Sx A (Sx)

$$
\Phi
$$

T −1(cid:0)A (Sx)(cid:1) = A˜ x. (cid:55)→ (cid:55)→ (cid:55)→

$$
\Phi \Phi
$$

**Definition (Example 2):**
Example 2.24 (Basis Change)

Consideralinearmapping Φ : R3 R4 whosetransformationmatrixis
→
 
1 2 0
 1 1 3
A=−  (2.117)
Φ 3 7 1
1 2 4
−
withrespecttothestandardbases
       
      1 0 0 0
1 0 0
0 1 0 0
B = (0 , 1 , 0) , C = (  ,   ,   ,  ). (2.118)
0 0 1 0
0 0 1
0 0 0 1
Weseekthetransformationmatrix A˜ of Φ withrespecttothenewbases

$$
\Phi
$$

       
      1 1 0 1
1 0 1
B˜ = (1 , 1 , 0) R3, C˜ = (1 , 0 , 1 , 0) . (2.119)
∈ 0 1 1 0
0 1 1
0 0 0 1
Then,
 
  1 1 0 1
1 0 1
1 0 1 0
S = 1 1 0, T =   , (2.120)
0 1 1 0
0 1 1
0 0 0 1
where the ith column of S is the coordinate representation of b˜ in

terms of the basis vectors of B. Since B is the standard basis, the co-
ordinate representation is straightforward to find. For a general basis B,
we would need to solve a linear equation system to find the λ such that

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

58 Linear Algebra

(cid:80)3 λ b = b˜ , j = 1,..., 3.Similarly,the jthcolumnof T isthecoordi-

$$
i=1 i i j
$$

naterepresentationof c˜ intermsofthebasisvectorsof C.

Therefore,weobtain
 
1 1 1 1 3 2 1
− −
A˜ Φ = T−1AΦS = 21  11 −11 11 −11100 48 24 (2.121a)
−
0 0 0 2 1 6 3
 
4 4 2
− − −
6 0 0
= . (2.121b)
4 8 4
1 6 3

In Chapter 4, we will be able to exploit the concept of a basis change
to find a basis with respect to which the transformation matrix of an en-
domorphismhasaparticularlysimple(diagonal)form.In Chapter10,we
will look at adata compression problem and finda convenient basis onto
whichwecanprojectthedatawhileminimizingthecompressionloss.

2.7.3 Image and Kernel

The image and kernel of a linear mapping are vector subspaces with cer-
tain important properties. In the following, we will characterize them
morecarefully.

**Definition (Definition 2):**
Definition 2.23 (Imageand Kernel).

kernel For Φ : V W ,wedefinethe kernel/nullspace
→

ker(Φ) := Φ−1(0 ) = v V : Φ(v) = 0 (2.122)

{∈ }
image andthe image/range

Im(Φ) := Φ(V ) = w W v V : Φ(v) = w . (2.123)
{ ∈ |∃ ∈ }
domain Wealsocall V and W alsothe domain and codomain of Φ,respectively.

Intuitively, the kernel is the set of vectors in v V that Φ maps onto
∈
theneutralelement 0 W.Theimageisthesetofvectors w W that

∈ ∈
can be “reached” by Φ from any vector in V . An illustration is given in
Figure2.12.
Remark. Consider a linear mapping Φ : V W, where V,W are vector
→
spaces.
It always holds that Φ(0 ) = 0 and, therefore, 0 ker(Φ). In

VW V

∈
particular,thenullspaceisneverempty.
Im(Φ) W isasubspaceof W ,and ker(Φ) V isasubspaceof V .
⊆ ⊆

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

2.7Linear Mappings 59

Φ:V W Figure2.12Kernel

V → W

andimageofa
linearmapping
Φ: V → W.

ker(Φ) Im(Φ)
0 0

Φ isinjective(one-to-one)ifandonlyif ker(Φ) = 0 .
{ }
♦
Remark (Null Space and Column Space). Let us consider A Rm×n and
alinearmapping Φ : Rn Rm, x Ax. ∈
→ (cid:55)→
For A = [a ,..., a ],where a arethecolumnsof A,weobtain

$$
1 n i
$$

(cid:40) (cid:41)

(cid:88)
Im(Φ)= Ax:x Rn = x a :x ,...,x R (2.124a)

$$
ii 1 n
$$

{ ∈} ∈

$$
i=1
$$

= span[a ,...,a ] Rm , (2.124b)

$$
1 n
$$

⊆
i.e., the image is the span of the columns of A, also called the column columnspace
space.Therefore,thecolumnspace(image)isasubspaceof Rm,where
m isthe“height”ofthematrix.
rk(A) = dim(Im(Φ)).
The kernel/null space ker(Φ) is the general solution to the homoge-
neous system of linear equations Ax = 0 and captures all possible
linearcombinationsoftheelementsin Rn thatproduce 0 Rm.
Thekernelisasubspaceof Rn,where n isthe“width”ofthematrix.∈
Thekernelfocusesontherelationshipamongthecolumns,andwecan
use it to determine whether/how we can express a column as a linear
combinationofothercolumns.

**Definition (Example 2):**
Example 2.25 (Image and Kernel of a Linear Mapping)

Themapping
   
x x

$$
1 1
$$

(cid:20) (cid:21) (cid:20) (cid:21)
Φ : R4 R2, x2 1 2 −1 0 x2 = x1 +2x2 − x3
→ x3 (cid:55)→ 1 0 0 1 x3 x1 + x4
x x

$$
4 4
$$

(2.125a)

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

60 Linear Algebra

(cid:20)(cid:21) (cid:20)(cid:21) (cid:20) (cid:21) (cid:20)(cid:21)
1 2 1 0
=x +x +x − +x (2.125b)
1 1 2 0 3 0 4 1
islinear.Todetermine Im(Φ),wecantakethespanofthecolumnsofthe
transformationmatrixandobtain
(cid:20) (cid:21) (cid:20) (cid:21) (cid:20) (cid:21) (cid:20) (cid:21)
1 2 1 0
Im(Φ)=span[ , , − , ]. (2.126)
1 0 0 1
To compute the kernel (null space) of Φ, we need to solve Ax = 0, i.e.,
we need to solve a homogeneous equation system. To do this, we use
Gaussianeliminationtotransform A intoreducedrow-echelonform:
(cid:20) (cid:21) (cid:20) (cid:21)
1 2 1 0 1 0 0 1
− (cid:32)(cid:32) . (2.127)
1 0 0 1 ··· 0 1 1 1
−2 −2
Thismatrixisinreducedrow-echelonform,andwecanusethe Minus-
1Tricktocomputeabasisofthekernel(see Section2.3.3).Alternatively,
we can express the non-pivot columns (columns 3 and 4) as linear com-
binationsofthepivotcolumns(columns 1 and 2).Thethirdcolumn a is

$$
3
$$

equivalentto 1 timesthesecondcolumn a .Therefore, 0 = a + 1a .In

$$
−2 2 3 2 2
$$

thesameway,weseethat a = a 1a and,therefore, 0 = a 1a a .

$$
4 1−2 2 1−2 2− 4
$$

Overall,thisgivesusthekernel(nullspace)as
   
0 1
−

$$
1 1
$$

   
ker(Φ) = span[2 ,  2 ] . (2.128)
1  0 
0 1

rank-nullity

theorem Theorem 2.24 (Rank-Nullity Theorem). Forvectorspaces V,W andalin-

earmapping Φ : V W itholdsthat
→
dim(ker(Φ))+dim(Im(Φ)) = dim(V ) . (2.129)
fundamental Therank-nullitytheoremisalsoreferredtoasthefundamentaltheorem
theoremoflinear of linear mappings (Axler, 2015, theorem 3.22). The following are direct

consequencesof Theorem2.24:
If dim(Im(Φ)) < dim(V ), then ker(Φ) is non-trivial, i.e., the kernel
containsmorethan 0 and dim(ker(Φ)) (cid:62) 1.

If A isthetransformationmatrixof Φ withrespecttoanorderedbasis

$$
\Phi
$$

and dim(Im(Φ)) < dim(V ),thenthesystemoflinearequations A x =

$$
\Phi
$$

0 hasinfinitelymanysolutions.
If dim(V ) = dim(W ),thenthefollowingthree-wayequivalenceholds:

– Φ isinjective
– Φ issurjective
– Φ isbijective

since Im(Φ) W .
⊆

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

2.8Affine Spaces 61

2.8 Affine Spaces

In the following, we will have a closer look at spaces that are offset from
the origin, i.e., spaces that are no longer vector subspaces. Moreover, we
will briefly discuss properties of mappings between these affine spaces,
whichresemblelinearmappings.
Remark. Inthemachinelearningliterature,thedistinctionbetweenlinear
and affine is sometimes not clear so that we can find references to affine
spaces/mappingsaslinearspaces/mappings.
♦

2.8.1 Affine Subspaces
Definition 2.25 (Affine Subspace). Let V be a vector space, x V and

$$
0
$$

∈
U Vasubspace.Thenthesubset
⊆
L = x + U := x + u : u U (2.130a)

$$
0 0
$$

{ ∈}
= v V u U:v=x +u V (2.130b)

$$
0
$$

{ ∈ |∃ ∈ }⊆
is called affine subspace or linear manifold of V . U is called direction or affinesubspace
direction space, and x0 is called support point. In Chapter 12, we refer to linearmanifold
suchasubspaceasahyperplane. direction

Note that the definition of an affine subspace excludes 0 if x0 / U. supportpoint
∈
Therefore,anaffinesubspaceisnota(linear)subspace(vectorsubspace) hyperplane
of V for x / U.

$$
0
$$

∈
Examplesofaffinesubspacesarepoints,lines,andplanesin R3,which
donot(necessarily)gothroughtheorigin.
Remark. Considertwoaffinesubspaces L = x + U and L˜ = x˜ + U˜ ofa

$$
0 0
$$

vectorspace V .Then, L L˜ ifandonlyif U U˜ and x x˜ U˜.

$$
0 0
$$

⊆ ⊆ −∈
Affinesubspacesareoftendescribedby parameters:Considera k-dimen-
sionalaffinespace L = x + U of V .If (b ,..., b ) isanorderedbasisof

$$
0 1k
$$

U,theneveryelement x L canbeuniquelydescribedas
∈
x = x + λ b + ... + λ b , (2.131)

$$
0 11 kk
$$

where λ1,...,λk R. This representation is called parametric equation parametricequation
∈
of L withdirectionalvectors b1,..., bk and parameters λ1,...,λk. parameters
♦

**Definition (Example 2):**
Example 2.26 (Affine Subspaces)

One-dimensional affine subspaces are called lines and can be written line
as y = x + λx , where λ R, where U = span[x ] Rn is a

$$
01 1
$$

one-dimensional subspace of R∈n. This means that a line is ⊆defined by
a support point x and a vector x that defines the direction. See Fig-

$$
0 1
$$

ure2.13foranillustration.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

62 Linear Algebra

plane Two-dimensional affine subspaces of Rn are called planes. The para-
metricequationforplanesis y = x + λ x + λ x ,where λ ,λ R

$$
0 11 22 1 2
$$

∈
and U = span[x ,x ] Rn. This means that a plane is defined by a

$$
1 2
$$

⊆
supportpoint x andtwolinearlyindependentvectors x ,x thatspan

$$
0 12
$$

thedirectionspace.
hyperplane In Rn,the (n 1)-dimensionalaffinesubspacesarecalled hyperplanes,
and the corresponding− parametric equation is y = x + (cid:80)n−1 λ x ,

$$
0 i=1 i i
$$

where x ,...,x form a basis of an (n 1)-dimensional subspace

$$
1 n−1
$$

U of Rn. This means that a hyperplane is −defined by a support point
x and (n 1) linearlyindependentvectors x ,...,x thatspanthe

$$
0 1 n−1
$$

directionspace.In− R2,alineisalsoahyperplane.In R3,aplaneisalso
ahyperplane.

Figure2.13y onalinelieinan Vectors L=x0+λu

affinesubspace L

withsupportpoint y

x0 anddirection u.

$$
0
$$

Remark (Inhomogeneoussystemsoflinearequationsandaffinesubspaces).
For A Rm×n and b Rm, the solution of the linear equation sys-
∈ ∈
tem Ax = b is either the empty set or an affine subspace of Rn of
dimension n rk(A). In particular, the solution of the linear equation
−
λ x + ... + λ x = b, where (λ ,...,λ ) = (0,..., 0), is a hyperplane

$$
11 nn 1 n
$$

in Rn. (cid:54)
In Rn, every k-dimensional affine subspace is the solution of a linear
inhomogeneousequationsystem Ax = b,where A Rm×n, b Rm and
∈ ∈
rk(A) = n k. Recall that for homogeneous equation systems Ax = 0
−
thesolutionwasavectorsubspace,whichwecanalsothinkofasaspecial
affinespacewithsupportpoint x = 0.

$$
0
$$

2.8.2 Affine Mappings

Similar to linear mappings between vector spaces, which we discussed
in Section 2.7, we can define affine mappings between two affine spaces.
Linearandaffinemappingsarecloselyrelated.Therefore,manyproperties
thatwealreadyknowfromlinearmappings,e.g.,thatthecompositionof
linearmappingsisalinearmapping,alsoholdforaffinemappings.

**Definition (Definition 2):**
Definition 2.26 (Affine Mapping). For two vector spaces V,W, a linear

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

2.9Further Reading 63
mapping Φ : V W ,and a W ,themapping
→ ∈
φ:V W (2.132)
→
x a+Φ(x) (2.133)
(cid:55)→
is an affine mapping from V to W. The vector a is called the translation affinemapping
vector of φ. translationvector
Every affine mapping φ : V W is also the composition of a linear
→
mapping Φ : V W and a translation τ : W W in W, such that
→ →
φ = τ Φ.Themappings Φ and τ areuniquelydetermined.
◦
The composition φ(cid:48) φ of affine mappings φ : V W , φ(cid:48) : W X is
◦ →→
affine.
Affine mappings keep the geometric structure invariant. They also pre-
servethedimensionandparallelism.

2.9 Further Reading

There are many resources for learning linear algebra, including the text-
books by Strang (2003), Golan (2007), Axler (2015), and Liesen and
Mehrmann (2015). There are also several online resources that we men-
tionedintheintroductiontothischapter.Weonlycovered Gaussianelim-
ination here, but there are many other approaches for solving systems of
linear equations, and we refer to numerical linear algebra textbooks by
Stoer and Burlirsch (2002), Golub and Van Loan (2012), and Horn and
Johnson(2013)foranin-depthdiscussion.
In this book, we distinguish between the topics of linear algebra (e.g.,
vectors, matrices, linear independence, basis) and topics related to the
geometry of a vector space. In Chapter 3, we will introduce the inner
product,whichinducesanorm.Theseconceptsallowustodefineangles,
lengths and distances, which we will use for orthogonal projections. Pro-
jections turn out to be key in many machine learning algorithms, such as
linearregressionandprincipalcomponentanalysis,bothofwhichwewill
coverin Chapters9and10,respectively.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

64 Linear Algebra

2.1 Weconsider (R\{−1},(cid:63)),where
a(cid:63)b := ab + a + b, a,b ∈ R\{−1} (2.134)
a. Showthat (R\{−1},(cid:63)) isan Abeliangroup.
b. Solve
3 (cid:63)x(cid:63)x =15
inthe Abeliangroup (R\{−1},(cid:63)),where (cid:63) isdefinedin(2.134).
2.2 Let n bein N\{0}.Let k,x bein Z.Wedefinethecongruenceclass k¯ ofthe
integer k astheset
k = {x ∈ Z | x − k =0 (modn)}
= {x ∈ Z | (∃a ∈ Z): (x − k = n · a)} .
We now define Z/n Z (sometimes written Zn) as the set of all congruence
classesmodulo n.Euclideandivisionimpliesthatthissetisafinitesetcon-
taining n elements:
Zn = {0, 1,...,n − 1}
Forall a,b ∈ Zn,wedefine
a ⊕ b := a + b
a. Showthat (Zn, ⊕) isagroup.Isit Abelian?
b. Wenowdefineanotheroperation ⊗ forall a and b in Zn as
a ⊗ b = a × b, (2.135)
where a × b representstheusualmultiplicationin Z.
Let n =5.Drawthetimestableoftheelementsof Z \{0} under ⊗,i.e.,
5
calculatetheproducts a ⊗ b forall a and b in Z \{0}.
5

Hence, show that Z \{0} is closed under ⊗ and possesses a neutral

$$
5
$$

element for ⊗. Display the inverse of all elements in Z \{0} under ⊗.

$$
5 Concludethat (Z \{0}, ⊗) isan Abeliangroup. 5 c. Showthat (Z \{0}, ⊗) isnotagroup. 8
$$

d. We recall that the B´ezout theorem states that two integers a and b are
relativelyprime(i.e., gcd(a,b)=1)ifandonlyifthereexisttwointegers
u and v suchthat au + bv =1.Showthat (Zn\{0}, ⊗) isagroupifand
onlyif n ∈ N\{0} isprime.
2.3 Considertheset G of 3 × 3 matricesdefinedasfollows:
  (cid:12) 
G = 10 x1 yz ∈ R3×3 (cid:12)(cid:12)(cid:12) x,y,z ∈ R (2.136)
 0 0 1 (cid:12)(cid:12) 
Wedefine · asthestandardmatrixmultiplication.
Is (G, ·) agroup?Ifyes,isit Abelian?Justifyyouranswer.
2.4 Computethefollowingmatrixproducts,ifpossible:

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

Exercises 65
a.
  
1 2 1 1 0
4 50 1 1
7 8 1 0 1
b.
  
1 2 3 1 1 0
4 5 60 1 1
7 8 9 1 0 1
c.
  
1 1 0 1 2 3
0 1 14 5 6
1 0 1 7 8 9
d.
 
0 3
(cid:20) (cid:21)
1 2 1 2 1 −1
 
4 1 −1 −4 2 1 
5 2
e.
 
0 3
(cid:20) (cid:21)
1 −1 1 2 1 2
 
2 1 4 1 −1 −4
5 2
2.5 Find the set S of all solutions in x of the following inhomogeneous linear
systems Ax = b,where A and b aredefinedasfollows:
a.
  
1 1 −1 −1 1
2 5 −7 −5 −2
A =   , b =  
2 −1 1 3 4
5 2 −4 2 6
b.
  
1 −1 0 0 1 3
1 1 0 −3 0 6
A =   , b =  
2 −1 0 1 −1 5
−1 2 0 −2 −1 −1
2.6 Using Gaussian elimination, find all solutions of the inhomogeneous equa-
tionsystem Ax = b with
  
0 1 0 0 1 0 2
A = 0 0 0 1 1 0 , b = −1
0 1 0 0 0 1 1

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

66 Linear Algebra
 
x
1

2.7 Find all solutions in x = x2 ∈ R3 of the equation system Ax = 12x,
x
3

$$
where   6 4 3 A = 6 0 9 0 8 0 and (cid:80)3 x =1.
$$

$$
i=1 i
$$

2.8 Determinetheinversesofthefollowingmatricesifpossible:
a.
 
2 3 4
A = 3 4 5
4 5 6
b.
 
1 0 1 0
0 1 1 0
A =  
1 1 0 1
1 1 1 0
2.9 Whichofthefollowingsetsaresubspacesof R3?
a. A = {(λ,λ + µ3,λ − µ3) | λ,µ ∈ R}
b. B = {(λ2, −λ2, 0) | λ ∈ R}
c. Let γ bein R.
C = {(ξ ,ξ ,ξ ) ∈ R3 | ξ − 2ξ +3ξ = γ}
123 1 2 3
d. D = {(ξ ,ξ ,ξ ) ∈ R3 | ξ ∈ Z}
1 2 3 2

2.10 Arethefollowingsetsofvectorslinearlyindependent?
a.
     
2 1 3
x1 = −1 , x2 =  1  , x3 = −3
3 −2 8
b.
     
1 1 1
2 1 0
     
x1 = 1 , x2 = 0 , x3 = 0
     
0 1 1
0 1 1
2.11 Write
 
1
y = −2
5
aslinearcombinationof
   
1 1 2
x1 = 1 , x2 = 2 , x3 = −1
1 3 1

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

Exercises 67
2.12 Considertwosubspacesof R4:
           
1 2 −1 −1 2 −3
 1  −1  1  −2 −2  6 
U1 =span[  ,   ,  ] , U2 =span[  ,   ,  ] .
−3  0  −1  2   0  −2
1 −1 1 1 0 −1
Determineabasisof U ∩U .
1 2

2.13 Consider two subspaces U and U , where U is the solution space of the

1 2 1
homogeneousequationsystem A x = 0 and U isthesolutionspaceofthe
1 2
homogeneousequationsystem A x = 0 with
2

   
1 0 1 3 −3 0
1 −2 −1 1 2 3
A1 =   , A2 =   .
2 1 3 7 −5 2
1 0 1 3 −1 2
a. Determinethedimensionof U ,U .

$$
1 2
$$

b. Determinebasesof U and U .

$$
1 2 c. Determineabasisof U \capU . 1 2
$$

2.14 Considertwosubspaces U and U ,where U isspannedbythecolumnsof

$$
1 2 1 A and U isspannedbythecolumnsof A with 12 2
$$

   
1 0 1 3 −3 0
1 −2 −1 1 2 3
A1 =   , A2 =   .
2 1 3 7 −5 2
1 0 1 3 −1 2
a. Determinethedimensionof U ,U
1 2

b. Determinebasesof U and U

1 2
c. Determineabasisof U ∩U
1 2
2.15 Let F = {(x,y,z) ∈ R3 | x+y−z =0} and G = {(a−b,a+b,a−3b) | a,b ∈ R}.
a. Showthat F and G aresubspacesof R3.
b. Calculate F ∩ G withoutresortingtoanybasisvector.
c. Findonebasisfor F andonefor G,calculate F∩G usingthebasisvectors
previouslyfoundandcheckyourresultwiththepreviousquestion.
2.16 Arethefollowingmappingslinear?
a. Let a,b ∈ R.
Φ: L1([a,b]) → R
(cid:90) b
f (cid:55)→ Φ(f)= f(x)dx,
a
where L1([a,b]) denotesthesetofintegrablefunctionson [a,b].
b.
Φ: C1 → C0
f (cid:55)→ Φ(f)= f(cid:48) ,
where for k (cid:62) 1, Ck denotes the set of k times continuously differen-
tiablefunctions,and C0 denotesthesetofcontinuousfunctions.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

68 Linear Algebra
c.
Φ: R → R
x (cid:55)→ Φ(x)=cos(x)
d.
Φ: R3 → R2
(cid:20) (cid:21)
1 2 3
x(cid:55)→ x
1 4 3
e. Let θ bein [0, 2π[.
Φ: R2 → R2
(cid:20) (cid:21)
cos(θ) sin(θ)
x(cid:55)→ x
− sin(θ) cos(θ)
2.17 Considerthelinearmapping
Φ: R3 → R4
 
  3x1 +2x2 + x3
x
1
Φ xx2 =  x1x+1 −x23+x2x3 
3
2x +3x + x
1 2 3

Findthetransformationmatrix A .

$$
\Phi Determine rk(A ). \Phi
$$

Computethekernelandimageof Φ.Whatare dim(ker(Φ)) and dim(Im(Φ))?
2.18 Let E beavectorspace.Let f and g betwoautomorphismson E suchthat
f ◦ g = id (i.e., f ◦ g is the identity mapping id ). Show that ker(f) =
E E
ker(g ◦ f), Im(g)=Im(g ◦ f) andthat ker(f) ∩ Im(g)= {0 }.
E

2.19 Consider an endomorphism Φ : R3 → R3 whose transformation matrix
(withrespecttothestandardbasisin R3)is
 
1 1 0
AΦ = 1 −1 0 .
1 1 1
1. Determine ker(Φ) and Im(Φ).
2. Determinethetransformationmatrix A˜ withrespecttothebasis

$$
\Phi
$$

     
1 1 1
B =(1 , 2 , 0) ,
1 1 0
i.e.,performabasischangetowardthenewbasis B.
2.20 Letusconsider b , b , b(cid:48) , b(cid:48) , 4 vectorsof R2 expressedinthestandardbasis
1 2 1 2

of R2 as
(cid:20)(cid:21) (cid:20) (cid:21) (cid:20) (cid:21) (cid:20)(cid:21)
2 −1 2 1
b = , b = , b(cid:48)= , b(cid:48)=
1 1 2 −1 1 −2 2 1
andletusdefinetwoorderedbases B =(b , b ) and B(cid:48) =(b(cid:48) , b(cid:48) ) of R2.
1 2 1 2

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

Exercises 69
1. Showthat B and B(cid:48) aretwobasesof R2 anddrawthosebasisvectors.
2. Computethematrix P thatperformsabasischangefrom B(cid:48) to B.

$$
1 3. Weconsider c ,c ,c ,threevectorsof R_{3} definedinthestandardbasis 1 2 3
$$

of R as
     
1 0 1
c1 =  2  , c2 = −1 , c3 =  0 
−1 2 −1
andwedefine C =(c , c , c ).
1 2 3

a. Show that C is a basis of R3, e.g., by using determinants (see Sec-
tion4.1).
b. Letuscall C(cid:48) = (c(cid:48) , c(cid:48) , c(cid:48) ) thestandardbasisof R3.Determinethe
1 2 3

matrix P thatperformsthebasischangefrom C to C(cid:48).

$$
2
$$

4. Weconsiderahomomorphism Φ: R2 −→ R3,suchthat
Φ(b +b ) = c +c
1 2 2 3
Φ(b −b ) = 2c −c +3c
1 2 1 2 3
where B =(b , b ) and C =(c , c , c ) areorderedbasesof R2 and R3,
1 2 1 2 3

respectively.
Determinethetransformationmatrix A of Φ withrespecttotheordered

$$
\Phi
$$

bases B and C.
5. Determine A(cid:48), the transformation matrix of Φ with respect to the bases
B(cid:48) and C(cid:48).
6. Letusconsiderthevector x ∈ R2 whosecoordinatesin B(cid:48) are [2, 3](cid:62).In
otherwords, x =2b(cid:48) +3b(cid:48) .
1 2

a. Calculatethecoordinatesof x in B.
b. Basedonthat,computethecoordinatesof Φ(x) expressedin C.
c. Then,write Φ(x) intermsof c(cid:48) , c(cid:48) , c(cid:48) .
1 2 3

d. Usetherepresentationof x in B(cid:48) andthematrix A(cid:48) tofindthisresult
directly.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

## 3 Analytic Geometry

### Content

In Chapter 2, we studied vectors, vector spaces, and linear mappings at
a general but abstract level. In this chapter, we will add some geomet-
ric interpretation and intuition to all of these concepts. In particular, we
will look at geometric vectors and compute their lengths and distances
or angles between two vectors. To be able to do this, we equip the vec-
tor space with an inner product that induces the geometry of the vector
space.Innerproductsandtheircorrespondingnormsandmetricscapture
the intuitive notions of similarity and distances, which we use to develop
the support vector machine in Chapter 12. We will then use the concepts
of lengths and angles between vectors to discuss orthogonal projections,
whichwillplayacentralrolewhenwediscussprincipalcomponentanal-
ysis in Chapter 10 and regression via maximum likelihood estimation in
Chapter 9. Figure 3.1 gives an overview of how concepts in this chapter
arerelatedandhowtheyareconnectedtootherchaptersofthebook.

Figure3.1 Amind

| col_0 | col_1 | col_2 | col_3 | col_4 |
| --- | --- | --- | --- | --- |
|  |  |  |  |  |
| Orthogonal
projection |  |  |  |  |
|  |  |  |  |  |


| Norm | col_1 |
| --- | --- |
|  |  |


Orthogonal
Lengths Angles Rotations
projection

Chapter9Chapter4 Chapter10
Regression Matrix Dimensionality
decomposition reduction

70
Thismaterialwillbepublishedby Cambridge University Pressas Mathematicsfor Machine Learn-
ing by Marc Peter Deisenroth,A.Aldo Faisal,and Cheng Soon Ong.Thispre-publicationversionis
freetoviewanddownloadforpersonaluseonly.Notforre-distribution,re-saleoruseinderiva-
tiveworks. (cid:13)c by M.P.Deisenroth,A.A.Faisal,and C.S.Ong,2019. https://mml-book.com.

3.1Norms 71

(cid:107)x(cid:107) =1 (cid:107)x(cid:107) =1 Figure3.3 For

1 1 1 2
differentnorms,the
redlinesindicate
thesetofvectors
withnorm 1.Left:
1 1
Manhattannorm;
Right:Euclidean
distance.

3.1 Norms

Whenwethinkofgeometricvectors,i.e.,directedlinesegmentsthatstart
at the origin, then intuitively the length of a vector is the distance of the
“end” of this directed line segment from the origin. In the following, we
willdiscussthenotionofthelengthofvectorsusingtheconceptofanorm.

**Definition (Definition 3):**
Definition 3.1 (Norm). A norm onavectorspace V isafunction norm

:V R, (3.1)
(cid:107)·(cid:107) →
x x, (3.2)
(cid:55)→(cid:107) (cid:107)
which assigns each vector x its length x R, such that for all λ R length
(cid:107) (cid:107) ∈ ∈
and x,y V thefollowinghold:
∈

Absolutelyhomogeneous: λx = λ x homogeneous
(cid:107) (cid:107) ||(cid:107) (cid:107)
Triangleinequality: x+y (cid:54) x + y triangleinequality
(cid:107) (cid:107) (cid:107) (cid:107) (cid:107) (cid:107)
Positivedefinite: x (cid:62)0and x =0 x=0 positivedefinite
(cid:107)(cid:107) (cid:107)(cid:107) ⇐⇒

Figure3.2 Triangle

In geometric terms, the triangle inequality states that for any triangle,

the sum of the lengths of any two sides must be greater than or equal
to the length of the remaining side; see Figure 3.2 for an illustration. a b
Definition 3.1 is in terms of a general vector space V (Section 2.4), but c ≤ a+b
in this book we will only consider a finite-dimensional vector space Rn.
Recallthatforavector x Rn wedenotetheelementsofthevectorusing
∈
asubscript,thatis, x isthe ith elementofthevector x.

**Definition (Example 3):**
Example 3.1 (Manhattan Norm)

The Manhattannorm on Rn isdefinedfor x Rn as Manhattannorm
∈

(cid:88)
x := x, (3.3)

$$
1 i
$$

(cid:107) (cid:107) | |

$$
i=1
$$

where is the absolute value. The left panel of Figure 3.3 shows all
vectors|x· | R2 with x 1 = 1. The Manhattan norm is also called (cid:96)1 (cid:96)1 norm
∈ (cid:107)(cid:107)
norm.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

72 Analytic Geometry

**Definition (Example 3):**
Example 3.2 (Euclidean Norm)

Euclideannorm The Euclideannorm of x Rn isdefinedas
∈
(cid:118)
(cid:117) n
(cid:117)(cid:88)
x := (cid:116) x2 = √x(cid:62)x (3.4)
(cid:107) (cid:107)2 i

$$
i=1
$$

Euclideandistance andcomputesthe Euclideandistance of x fromtheorigin.Therightpanel
of Figure 3.3 shows all vectors x R2 with x = 1. The Euclidean

$$
2
$$

∈ (cid:107)(cid:107)

(cid:96)2norm normisalsocalled (cid:96)2 norm.

Remark. Throughout this book, we will use the Euclidean norm (3.4) by
defaultifnotstatedotherwise.
♦

3.2 Inner Products

Inner products allow for the introduction of intuitive geometrical con-
cepts, such as the length of a vector and the angle or distance between
two vectors. A major purpose of inner products is to determine whether
vectorsareorthogonaltoeachother.

3.2.1 Dot Product

We may already be familiar with a particular type of inner product, the
scalarproduct scalarproduct/dotproduct in Rn,whichisgivenby

dotproduct n

(cid:88)
x(cid:62)y = x y . (3.5)

$$
i i i=1
$$

We will refer to this particular inner product as the dot product in this
book. However, inner products are more general concepts with specific
properties,whichwewillnowintroduce.

3.2.2 General Inner Products

Recall the linear mapping from Section 2.7, where we can rearrange the
bilinearmapping mapping with respect to addition and multiplication with a scalar. A bi-
linear mapping Ω is a mapping with two arguments, and it is linear in
each argument, i.e., when we look at a vector space V then it holds that
forall x, y, z V, λ,ψ R that
∈ ∈
Ω(λx + ψy, z) = λ Ω(x, z)+ ψ Ω(y, z) (3.6)
Ω(x,λy + ψz) = λ Ω(x, y)+ ψ Ω(x, z) . (3.7)
Here,(3.6)assertsthat Ω islinearinthefirstargument,and(3.7)asserts
that Ω islinearinthesecondargument(seealso(2.87)).

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

3.2Inner Products 73

Definition3.2. Let V beavectorspaceand Ω : V V R beabilinear

× →
mappingthattakestwovectorsandmapsthemontoarealnumber.Then
Ω is called symmetric if Ω(x,y) = Ω(y,x) for all x,y V , i.e., the symmetric
∈
orderoftheargumentsdoesnotmatter.
Ω iscalled positivedefinite if positivedefinite
x V 0 : Ω(x, x) > 0 , Ω(0, 0) = 0 . (3.8)
∀ ∈ \{ }

Definition3.3. Let V beavectorspaceand Ω : V V R beabilinear

× →
mappingthattakestwovectorsandmapsthemontoarealnumber.Then
Apositivedefinite,symmetricbilinearmapping Ω : V V R iscalled
× →
an innerproduct on V .Wetypicallywrite x, y insteadof Ω(x, y). innerproduct
(cid:104) (cid:105)
The pair (V, , ) is called an inner product space or (real) vector space innerproductspace
(cid:104)· ·(cid:105)
with inner product. If we use the dot product defined in (3.5), we call vectorspacewith
(V, , )a Euclideanvectorspace. innerproduct
(cid:104)· ·(cid:105)

Euclideanvector

Wewillrefertothesespacesasinnerproductspacesinthisbook.

**Definition (Example 3):**
Example 3.3 (Inner Product That Is Not the Dot Product)

Consider V = R2.Ifwedefine
x,y := x y (x y + x y )+2x y (3.9)

$$
1 1 1 2 2 1 2 2
$$

(cid:104)(cid:105) −
then , isaninnerproductbutdifferentfromthedotproduct.Theproof
(cid:104)· ·(cid:105)
willbeanexercise.

3.2.3 Symmetric, Positive Definite Matrices

Symmetric, positive definite matrices play an important role in machine
learning, and they are defined via the inner product. In Section 4.3, we
willreturntosymmetric,positivedefinitematricesinthecontextofmatrix
decompositions. The idea of symmetric positive semidefinite matrices is
keyinthedefinitionofkernels(Section12.4).
Consideran n-dimensionalvectorspace V withaninnerproduct , :
V V R (see Definition3.3)andanorderedbasis B = (b ,..., b(cid:104)· )·(cid:105)of

$$
1 n
$$

× →
V . Recall from Section 2.6.1 that any vectors x, y V can be written as
linear combinations of the basis vectors so that x =∈ (cid:80)n ψ b V and
y = (cid:80)n λ b V for suitable ψ ,λ R. Due to theibilinearity=1 i i ∈ of the

j=1 jj ∈ ij ∈

innerproduct,itholdsforall x,y V that
∈
(cid:42) (cid:43)

n n nn

(cid:88) (cid:88) (cid:88)(cid:88)
x,y = ψ b , λ b = ψ b ,b λ = xˆ(cid:62)Ayˆ , (3.10)

(cid:104) (cid:105) (cid:104) (cid:105)

$$
i=1 j=1 i=1 j=1
$$

where A := b , b and xˆ, yˆ arethecoordinatesof x and y withrespect

ij ij

(cid:104) (cid:105)
to the basis B. This implies that the inner product , is uniquely deter-
(cid:104)· ·(cid:105)
mined through A. The symmetry of the inner product also means that A

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

74 Analytic Geometry
is symmetric. Furthermore, the positive definiteness of the inner product
impliesthat
x V 0 : x(cid:62)Ax > 0 . (3.11)
∀ ∈ \{ }

Definition3.4 (Symmetric,Positive Definite Matrix). Asymmetricmatrix

symmetric,positive A Rn×n that satisfies (3.11) is called symmetric, positive definite, or
definite just∈positivedefinite.Ifonly (cid:62) holdsin(3.11),then A iscalled symmetric,
positivedefinite positivesemidefinite.

symmetric,positive
semidefinite

**Definition (Example 3):**
Example 3.4 (Symmetric, Positive Definite Matrices)

Considerthematrices
(cid:20) (cid:21) (cid:20) (cid:21)
9 6 9 6
A= ,A= . (3.12)
1 65 2 63
A ispositivedefinitebecauseitissymmetricand

$$
1
$$

(cid:20) (cid:21)(cid:20) (cid:21)
x(cid:62)A x = (cid:2)x x (cid:3) 9 6 x1 (3.13a)
1 1 2 6 5 x

$$
2
$$

= 9x2 +12x x +5x2 = (3x +2x )2 + x2 > 0 (3.13b)

$$
1 12 2 1 2 2
$$

for all x V 0 . In contrast, A is symmetric but not positive definite

$$
2
$$

∈ \{}
because x(cid:62)A x = 9x2 +12x x +3x2 = (3x +2x )2 x2 can be less

$$
2 1 12 2 1 2−2
$$

than 0,e.g.,for x = [2, 3](cid:62).
−

If A Rn×n issymmetric,positivedefinite,then
∈
x, y = xˆ(cid:62)Ayˆ (3.14)
(cid:104) (cid:105)
definesaninnerproductwithrespecttoanorderedbasis B,where xˆ and
yˆ arethecoordinaterepresentationsof x, y V withrespectto B.
∈

**Theorem (Theorem 3):**
Theorem 3.5. For a real-valued, finite-dimensional vector space V and an

orderedbasis B of V ,itholdsthat , : V V R isaninnerproductif
andonlyifthereexistsasymmetric,positivedefinitematrix(cid:104)··(cid:105) × → A Rn×nwith
∈
x, y = xˆ(cid:62)Ayˆ . (3.15)
(cid:104) (cid:105)
The following properties hold if A Rn×n is symmetric and positive
∈
definite:

The null space (kernel) of A consists only of 0 because x(cid:62)Ax > 0 for
all x = 0.Thisimpliesthat Ax = 0 if x = 0.
(cid:54) (cid:54)(cid:54)
The diagonal elements a of A are positive because a = e(cid:62)Ae > 0,

ii ii i i

where e isthe ithvectorofthestandardbasisin Rn.

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

3.3Lengthsand Distances 75

3.3 Lengths and Distances

In Section 3.1, we already discussed norms that we can use to compute
thelengthofavector.Innerproductsandnormsarecloselyrelatedinthe
sensethatanyinnerproductinducesanorm Innerproducts

(cid:113)
x := x,x (3.16)
(cid:107)(cid:107) (cid:104) (cid:105)
inanaturalway,suchthatwecancomputelengthsofvectorsusingthein-
nerproduct.However,noteverynormisinducedbyaninnerproduct.The
Manhattan norm (3.3) is an example of a norm without a corresponding
inner product. In the following, we will focus on norms that are induced
byinnerproductsandintroducegeometricconcepts,suchaslengths,dis-
tances,andangles.
Remark (Cauchy-Schwarz Inequality). For an inner product vector space
(V, , )theinducednorm satisfiesthe Cauchy-Schwarzinequality Cauchy-Schwarz
(cid:104)··(cid:105) (cid:107)·(cid:107)

x,y (cid:54) x y . (3.17)
|(cid:104) (cid:105)| (cid:107) (cid:107)(cid:107)(cid:107)
♦

**Definition (Example 3):**
Example 3.5 (Lengths of Vectors Using Inner Products)

Ingeometry,weareofteninterestedinlengthsofvectors.Wecannowuse
aninnerproducttocomputethemusing(3.16).Letustake x = [1, 1](cid:62)
R2.Ifweusethedotproductastheinnerproduct,with(3.16)weobtain∈
x = √x(cid:62)x = √12 +12 = √2 (3.18)
(cid:107) (cid:107)
asthelengthof x.Letusnowchooseadifferentinnerproduct:
(cid:20)1 1(cid:21) 1
x,y := x(cid:62) −2 y = x y (x y + x y )+ x y . (3.19)

$$
(cid:104) (cid:105) 1 1 1 1−2 1 2 2 1 2 2
$$

−2
Ifwecomputethenormofavector,thenthisinnerproductreturnssmaller
values than the dot product if x and x have the same sign (and x x >

$$
1 2 12
$$

0); otherwise, it returns greater values than the dot product. With this
innerproduct,weobtain
x, x = x2 x x + x2 = 1 1+1 = 1 = x = √1 = 1 , (3.20)
(cid:104) (cid:105) 1−12 2 − ⇒(cid:107)(cid:107)
suchthat x is“shorter”withthisinnerproductthanwiththedotproduct.

**Definition (Definition 3):**
Definition 3.6 (Distance and Metric). Consider an inner product space

(V, , ).Then
(cid:104)· ·(cid:105)
(cid:113)
d(x,y):= x y = x y,x y (3.21)
(cid:107) − (cid:107) (cid:104) − − (cid:105)
is called the distance between x and y for x,y V . If we use the dot distance
∈
productastheinnerproduct,thenthedistanceiscalled Euclideandistance. Euclideandistance

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

76 Analytic Geometry
Themapping
d:V V R (3.22)
× →
(x, y) d(x, y) (3.23)
(cid:55)→
metric iscalledametric.
Remark. Similar to the length of a vector, the distance between vectors
doesnotrequireaninnerproduct:anormissufficient.Ifwehaveanorm
induced by an inner product, the distance may vary depending on the
choiceoftheinnerproduct.
♦
Ametric d satisfiesthefollowing:
positivedefinite 1. d is positive definite, i.e., d(x, y) (cid:62) 0 for all x, y V and d(x, y) =
∈
0 x = y .
⇐⇒
symmetric 2. d is symmetric,i.e., d(x, y) = d(y, x) forall x, y V .
∈
triangleinequality 3. Triangleinequality: d(x, z) (cid:54) d(x, y)+ d(y, z) forall x, y, z V .
∈
Remark. At first glance, the lists of properties of inner products and met-
rics look very similar. However, by comparing Definition 3.3 with Defini-
tion3.6weobservethat x, y and d(x, y) behaveinoppositedirections.
(cid:104) (cid:105)
Verysimilar x and y willresultinalargevaluefortheinnerproductand
asmallvalueforthemetric.
♦

3.4 Angles and Orthogonality

Figure3.4 When

restrictedto [0,π] In addition to enabling the definition of lengths of vectors, as well as the
then f(ω)=cos(ω) distance between two vectors, inner products also capture the geometry
returnsaunique of a vector space by defining the angle ω between two vectors. We use

the Cauchy-Schwarz inequality (3.17) to define angles ω in inner prod-

interval [−1,1].

uct spaces between two vectors x,y, and this notion coincides with our
1 intuitionin R2 and R3.Assumethat x = 0, y = 0.Then
(cid:54) (cid:54)

)

ω(soc 0 1 (cid:54) (cid:104)x, y(cid:105) (cid:54) 1 . (3.24)
− xy
1 (cid:107) (cid:107)(cid:107) (cid:107)

−0 π/2 π

ω Therefore,thereexistsauniqueω [0,π],illustratedin Figure3.4,with
∈
x, y
cosω= (cid:104) (cid:105) . (3.25)
x y
(cid:107) (cid:107)(cid:107) (cid:107)
angle The number ω is the angle between the vectors x and y. Intuitively, the
angle between two vectors tells us how similar their orientations are. For
example, using the dot product, the angle between x and y = 4x, i.e., y
isascaledversionof x,is 0:Theirorientationisthesame.

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

3.4Anglesand Orthogonality 77

**Definition (Example 3):**
Example 3.6 (Angle between Vectors)
Letuscomputetheanglebetween x = [1, 1](cid:62) R2 and y = [1, 2](cid:62) R2; Figure3.5 The

∈ ∈
see Figure 3.5, where we use the dot product as the inner product. Then angle ω between

weget twovectors x,y is
computedusingthe

x,y x(cid:62)y 3 innerproduct.
cosω= (cid:104) (cid:105) = = , (3.26)
(cid:112) (cid:112)
x, x y, y x(cid:62)xy(cid:62)y √10
(cid:104) (cid:105)(cid:104) (cid:105) y
and the angle between the two vectors is arccos(√3 ) 0.32rad, which
10 ≈
correspondstoabout 18◦.

1
ω x
Akeyfeatureoftheinnerproductisthatitalsoallowsustocharacterize
vectorsthatareorthogonal.

Definition3.7 (Orthogonality). Twovectors x and y are orthogonal ifand orthogonal

only if x,y = 0, and we write x y. If additionally x = 1 = y ,
(cid:104)(cid:105) ⊥ (cid:107)(cid:107) (cid:107)(cid:107)
i.e.,thevectorsareunitvectors,then x and y are orthonormal. orthonormal
An implication of this definition is that the 0-vector is orthogonal to
everyvectorinthevectorspace.
Remark. Orthogonality is the generalization of the concept of perpendic-
ularity to bilinear forms that do not have to be the dot product. In our
context, geometrically, we can think of orthogonal vectors as having a
rightanglewithrespecttoaspecificinnerproduct.
♦

**Definition (Example 3):**
Example 3.7 (Orthogonal Vectors)

Figure3.6 The

1 angle ω between
y x twovectors x,y can
changedepending

ontheinner
product.
−1 0 1
Consider two vectors x = [1,1](cid:62),y = [ 1,1](cid:62) R2; see Figure 3.6.
− ∈
We are interested in determining the angle ω between them using two
differentinnerproducts.Usingthedotproductastheinnerproductyields
an angle ω between x and y of 90◦, such that x y. However, if we
⊥
choosetheinnerproduct
(cid:20) (cid:21)
2 0
x,y =x(cid:62) y, (3.27)
(cid:104) (cid:105) 0 1

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

78 Analytic Geometry

wegetthattheangle ω between x and y isgivenby
x,y 1
cosω= (cid:104) (cid:105) = = ω 1.91rad 109.5◦, (3.28)
x y −3 ⇒ ≈ ≈
(cid:107) (cid:107)(cid:107) (cid:107)
and x and y are not orthogonal. Therefore, vectors that are orthogonal
with respect to one inner product do not have to be orthogonal with re-
specttoadifferentinnerproduct.

**Definition (Definition 3):**
Definition 3.8 (Orthogonal Matrix). A square matrix A Rn×n is an

∈
orthogonalmatrix orthogonalmatrixifandonlyifitscolumnsareorthonormalsothat
AA(cid:62) = I = A(cid:62)A , (3.29)
whichimpliesthat
A−1 = A(cid:62) , (3.30)
Itisconventionto i.e.,theinverseisobtainedbysimplytransposingthematrix.

callthesematrices

Transformations by orthogonal matrices are special because the length

“orthogonal”buta

moreprecise of a vector x is not changed when transforming it using an orthogonal
descriptionwould matrix A.Forthedotproduct,weobtain

be“orthonormal”.

Transformations Ax 2 = (Ax)(cid:62)(Ax) = x(cid:62)A(cid:62)Ax = x(cid:62)Ix = x(cid:62)x = x 2 . (3.31)
(cid:107) (cid:107) (cid:107)(cid:107)

matricespreserve Moreover, the angle between any two vectors x, y, as measured by their
distancesand inner product, is also unchanged when transforming both of them using
angles. an orthogonal matrix A. Assuming the dot product as the inner product,
theangleoftheimages Ax and Ay isgivenas
(Ax)(cid:62)(Ay) x(cid:62)A(cid:62)Ay x(cid:62)y
cosω= = = ,(3.32)
(cid:113)
Ax Ay x y
(cid:107) (cid:107)(cid:107) (cid:107) x(cid:62)A(cid:62)Axy(cid:62)A(cid:62)Ay (cid:107) (cid:107)(cid:107) (cid:107)
which gives exactly the angle between x and y. This means that orthog-
onal matrices A with A(cid:62) = A−1 preserve both angles and distances. It
turns out that orthogonal matrices define transformations that are rota-
tions (with the possibility of flips). In Section 3.9, we will discuss more
detailsaboutrotations.

3.5 Orthonormal Basis

In Section 2.6.1, we characterized properties of basis vectors and found
that in an n-dimensional vector space, we need n basis vectors, i.e., n
vectors that are linearly independent. In Sections 3.3 and 3.4, we used
inner products to compute the length of vectors and the angle between
vectors. In the following, we will discuss the special case where the basis
vectors are orthogonal to each other and where the length of each basis
vectoris 1.Wewillcallthisbasisthenanorthonormalbasis.

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

3.6Orthogonal Complement 79
Letusintroducethismoreformally.

**Definition (Definition 3):**
Definition 3.9 (Orthonormal Basis). Consider an n-dimensional vector

space V andabasis b ,...,b of V .If

$$
1 n
$$

{ }
b , b = 0 for i = j (3.33)

(cid:104)(cid:105) (cid:54)
b , b = 1 (3.34)

(cid:104) (cid:105)
for all i,j = 1,...,n then the basis is called an orthonormal basis (ONB). orthonormalbasis
Ifonly(3.33)issatisfied,thenthebasisiscalledan orthogonalbasis.Note ONB
that(3.34)impliesthateverybasisvectorhaslength/norm1. orthogonalbasis
Recallfrom Section2.6.1thatwecanuse Gaussianeliminationtofinda
basis for a vector space spanned by a set of vectors. Assume we are given
a set b˜ ,..., b˜ of non-orthogonal and unnormalized basis vectors. We

$$
1 n
$$

concatenatethemintoamatrix{ } B˜ = [˜b ,...,b˜ ]andapply Gaussianelim-

$$
1 n
$$

ination to the augmented matrix (Section 2.3.2) [˜BB˜ (cid:62) B˜ ] to obtain an
|
orthonormalbasis.Thisconstructivewaytoiterativelybuildanorthonor-
malbasis b ,...,b iscalledthe Gram-Schmidtprocess (Strang,2003).

$$
1 n
$$

{ }

**Definition (Example 3):**
Example 3.8 (Orthonormal Basis)

The canonical/standard basis for a Euclidean vector space Rn is an or-
thonormalbasis,wheretheinnerproductisthedotproductofvectors.
In R2,thevectors
(cid:20)(cid:21) (cid:20) (cid:21)
1 1 1 1
b = , b = (3.35)
1 √2 1 2 √2 1
−
formanorthonormalbasissince b(cid:62)b = 0 and b = 1 = b .
1 2 (cid:107) 1(cid:107) (cid:107) 2(cid:107)

We will exploit the concept of an orthonormal basis in Chapter 12 and
Chapter 10 when we discuss support vector machines and principal com-
ponentanalysis.

3.6 Orthogonal Complement

Having defined orthogonality, we will now look at vector spaces that are
orthogonal to each other. This will play an important role in Chapter 10,
when we discuss linear dimensionality reduction from a geometric per-
spective.
Consider a D-dimensional vector space V and an M-dimensional sub-
space U V .Thenits orthogonalcomplement U⊥ isa (D M)-dimensional orthogonal
⊆ −
subspace of V and contains all vectors in V that are orthogonal to every complement
vectorin U.Furthermore, U U⊥ = 0 sothatanyvector x V canbe
∩ {} ∈

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

80 Analytic Geometry

Figure3.7 Aplane

e
Uina 3
three-dimensional
vectorspacecanbe w
describedbyits
normalvector,
e

whichspansits 2
orthogonal
complement U⊥.

uniquelydecomposedinto

M D−M

(cid:88) (cid:88)
x= λ b + ψ b⊥, λ , ψ R, (3.36)

$$
mm jj m j\in m=1 j=1
$$

where (b ,..., b ) isabasisof U and (b⊥,..., b⊥ ) isabasisof U⊥.

$$
1 M 1 D−M
$$

Therefore, the orthogonal complement can also be used to describe a
plane U (two-dimensionalsubspace)inathree-dimensionalvectorspace.
More specifically, the vector w with w = 1, which is orthogonal to the
(cid:107) (cid:107)
plane U, is the basis vector of U⊥. Figure 3.7 illustrates this setting. All
vectors that are orthogonal to w must (by construction) lie in the plane
normalvector U.Thevector w iscalledthe normalvector of U.
Generally,orthogonalcomplementscanbeusedtodescribehyperplanes
in n-dimensionalvectorandaffinespaces.

3.7 Inner Product of Functions

Thus far, we looked at properties of inner products to compute lengths,
angles and distances. We focused on inner products of finite-dimensional
vectors. In the following, we will look at an example of inner products of
adifferenttypeofvectors:innerproductsoffunctions.
The inner products we discussed so far were defined for vectors with a
finitenumberofentries.Wecanthinkofavector x Rn asfunctionwith
∈
n function values. The concept of an inner product can be generalized to
vectors with an infinite number of entries (countably infinite) and also
continuous-valued functions (uncountably infinite). Then the sum over
individual components of vectors (see Equation (3.5) for example) turns
intoanintegral.
An inner product of two functions u : R R and v : R R can be
→ →
definedasthedefiniteintegral
(cid:90) b
u,v := u(x)v(x)dx (3.37)
(cid:104) (cid:105)

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

3.8Orthogonal Projections 81
forlowerandupperlimits a,b < ,respectively.Aswithourusualinner
∞
product, we can define norms and orthogonality by looking at the inner
product.If(3.37)evaluatesto 0,thefunctions u and v areorthogonal.To
maketheprecedinginnerproductmathematicallyprecise,weneedtotake
careofmeasuresandthedefinitionofintegrals,leadingtothedefinitionof
a Hilbertspace.Furthermore,unlikeinnerproductsonfinite-dimensional
vectors,innerproductsonfunctionsmaydiverge(haveinfinitevalue).All
thisrequiresdivingintosomemoreintricatedetailsofrealandfunctional
analysis,whichwedonotcoverinthisbook.

**Definition (Example 3):**
Example 3.9 (Inner Product of Functions)
If we choose u = sin(x) and v = cos(x), the integrand f(x) = u(x)v(x) Figure3.8 f(x)=

of (3.37), is shown in Figure 3.8. We see that this function is odd, i.e., sin(x)cos(x).
f( x) = f(x).Therefore,theintegralwithlimits a = π,b = π ofthis
− − − 0.5
productevaluatesto 0.Therefore, sin and cos areorthogonalfunctions. )x

(so
c)x 0.0

Remark.Italsoholdsthatthecollectionoffunctions (nis

0.5
− 2.5 0.0 2.5

1, cos(x), cos(2x), cos(3x),... (3.38) − x
{ }
is orthogonal if we integrate from π to π, i.e., any pair of functions are
−
orthogonal to each other. The collection of functions in (3.38) spans a
largesubspaceofthefunctionsthatareevenandperiodicon [ π,π),and
−
projecting functions onto this subspace is the fundamental idea behind
Fourierseries.
♦
In Section6.4.6,wewillhavealookatasecondtypeofunconventional
innerproducts:theinnerproductofrandomvariables.

3.8 Orthogonal Projections

Projectionsareanimportantclassoflineartransformations(besidesrota-
tions and reflections) and play an important role in graphics, coding the-
ory, statistics and machine learning. In machine learning, we often deal
with data that is high-dimensional. High-dimensional data is often hard
to analyze or visualize. However, high-dimensional data quite often pos-
sessesthepropertythatonlyafewdimensionscontainmostinformation,
and most other dimensions are not essential to describe key properties
of the data. When we compress or visualize high-dimensional data, we
will lose information. To minimize this compression loss, we ideally find
the most informative dimensions in the data. As discussed in Chapter 1, “Feature”isa
data can be represented as vectors, and in this chapter, we will discuss commonexpression

someofthefundamentaltoolsfordatacompression.Morespecifically,we

representation.

can project the original high-dimensional data onto a lower-dimensional
feature space and work in this lower-dimensional space to learn more
about the dataset and extract relevant patterns. For example, machine

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

82 Analytic Geometry

Orthogonal
2
projection(orange
dots)ofa
1
two-dimensional
dataset(bluedots)
x2 0
ontoa
one-dimensional
1
subspace(straight −
line). 2
−
4 2 0 2 4
− − x

learningalgorithms,suchasprincipalcomponentanalysis(PCA)by Pear-
son (1901) and Hotelling (1933) and deep neural networks (e.g., deep
auto-encoders(Dengetal.,2010)),heavilyexploittheideaofdimension-
ality reduction. In the following, we will focus on orthogonal projections,
which we will use in Chapter 10 for linear dimensionality reduction and
in Chapter 12 for classification. Even linear regression, which we discuss
in Chapter9,canbeinterpretedusingorthogonalprojections.Foragiven
lower-dimensional subspace, orthogonal projections of high-dimensional
dataretainasmuchinformationaspossibleandminimizethedifference/
error between the original data and the corresponding projection. An il-
lustration of such an orthogonal projection is given in Figure 3.9. Before
we detail how to obtain these projections, let us define what a projection
actuallyis.

**Definition (Definition 3):**
Definition 3.10 (Projection). Let V be a vector space and U V a

⊆
projection subspace of V . A linear mapping π : V U is called a projection if
→
π2 = π π = π.
◦
Sincelinearmappingscanbeexpressedbytransformationmatrices(see
Section 2.7), the preceding definition applies equally to a special kind
projectionmatrix of transformation matrices, the projection matrices P π, which exhibit the
propertythat P 2 = P .

π π

Inthefollowing,wewillderiveorthogonalprojectionsofvectorsinthe
inner product space (Rn, , ) onto subspaces. We will start with one-
(cid:104)· ·(cid:105)
line dimensional subspaces, which are also called lines. If not mentioned oth-
erwise,weassumethedotproduct x, y = x(cid:62)y astheinnerproduct.
(cid:104) (cid:105)

3.8.1 Projection onto One-Dimensional Subspaces (Lines)

Assume we are given a line (one-dimensional subspace) through the ori-
gin with basis vector b Rn. The line is a one-dimensional subspace
U Rn spanned by b. When∈ we project x Rn onto U, we seek the
⊆ ∈
vector π (x) U that is closest to x. Using geometric arguments, let

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

3.8Orthogonal Projections 83

x Examplesof
projectionsonto
one-dimensional
subspaces.
b x
π (x)

ω sinω
ω cosω b
(a)Projectionof x ∈ R2 ontoasubspace U (b)Projectionofatwo-dimensionalvector
withbasisvector b. x with (cid:107)x(cid:107) = 1 onto a one-dimensional
subspacespannedby b.

us characterize some properties of the projection π (x) (Figure 3.10(a)

servesasanillustration):

The projection π (x) is closest to x, where “closest” implies that the

distance x π (x) isminimal.Itfollowsthatthesegmentπ (x) x

(cid:107)− (cid:107) −
from π (x) to x isorthogonalto U,andthereforethebasisvector b of

U. The orthogonality condition yields π (x) x, b = 0 since angles

(cid:104) − (cid:105)
betweenvectorsaredefinedviatheinnerproduct.

λ isthenthe

Theprojection π U(x) of x onto U mustbeanelementof U and,there- coordinateof π U(x)
fore,amultipleofthebasisvector b thatspans U.Hence, π (x) = λb, withrespectto b.

forsomeλ R.
∈
Inthefollowingthreesteps,wedeterminethecoordinate λ,theprojection
π (x) U,andtheprojectionmatrix P thatmapsany x Rn onto U:

U π

∈ ∈
1. Findingthecoordinate λ.Theorthogonalityconditionyields
x π (x), b = 0 π U(x)=λb x λb, b = 0 . (3.39)

(cid:104)− (cid:105) ⇐⇒(cid:104)− (cid:105)
Wecannowexploitthebilinearityoftheinnerproductandarriveat Withageneralinner

product,weget
x, b b, x λ = (cid:104)x,b(cid:105) if

x,b λ b,b = 0 λ = (cid:104) (cid:105) = (cid:104) (cid:105) . (3.40)
(cid:104) (cid:105)− (cid:104) (cid:105) ⇐⇒ b,b b2 (cid:107)b(cid:107)=1.
(cid:104) (cid:105) (cid:107)(cid:107)
In the last step, we exploited the fact that inner products are symmet-
ric.Ifwechoose , tobethedotproduct,weobtain
(cid:104)· ·(cid:105)
b(cid:62)x b(cid:62)x
λ= = . (3.41)
b(cid:62)b b 2
(cid:107) (cid:107)
If b = 1,thenthecoordinate λ oftheprojectionisgivenby b(cid:62)x.
(cid:107) (cid:107)

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

84 Analytic Geometry
2. Findingtheprojectionpoint π (x) U.Since π (x) = λb,weimme-

∈
diatelyobtainwith(3.40)that
x, b b(cid:62)x
π (x) = λb = (cid:104) (cid:105)b = b , (3.42)

$$
U b_{2} b_{2}
$$

(cid:107) (cid:107) (cid:107) (cid:107)
where the last equality holds for the dot product only. We can also
computethelengthof π (x) bymeansof Definition3.1as

π (x) = λb = λ b . (3.43)

(cid:107) (cid:107) (cid:107) (cid:107) ||(cid:107)(cid:107)
Hence, our projection is of length λ times the length of b. This also
| |
addstheintuitionthat λ isthecoordinateof π (x) withrespecttothe

basisvector b thatspansourone-dimensionalsubspace U.
Ifweusethedotproductasaninnerproduct,weget
b(cid:62)x b
π (x) (3.42)= | | b (3.25)= cosω x b (cid:107) (cid:107) = cosω x .
(cid:107) U (cid:107) b 2 (cid:107) (cid:107) | |(cid:107) (cid:107)(cid:107) (cid:107) b 2 | |(cid:107) (cid:107)
(cid:107) (cid:107) (cid:107) (cid:107)
(3.44)
Here, ω istheanglebetween x and b.Thisequationshouldbefamiliar
fromtrigonometry:If x = 1,then x liesontheunitcircle.Itfollows
(cid:107) (cid:107)
Thehorizontalaxis that the projection onto the horizontal axis spanned by b is exactly
isaone-dimensional cos ω, and the length of the corresponding vector π (x) = cos ω . An

subspace. ||
illustrationisgivenin Figure3.10(b).
3. Finding the projection matrix P . We know that a projection is a lin-

earmapping(see Definition3.10).Therefore,thereexistsaprojection
matrix P , such that π (x) = P x. With the dot product as inner

π U π

productand
b(cid:62)x bb(cid:62)
π (x) = λb = bλ = b = x , (3.45)

$$
U b_{2} b_{2}
$$

(cid:107) (cid:107) (cid:107) (cid:107)
weimmediatelyseethat
bb(cid:62)
P= . (3.46)

$$
\pi b_{2}
$$

(cid:107) (cid:107)
Projectionmatrices Note that bb(cid:62) (and, consequently, P π) is a symmetric matrix (of rank
arealways 1),and b 2= b,b isascalar.
symmetric. (cid:107)(cid:107) (cid:104) (cid:105)
Theprojectionmatrix P projectsanyvector x Rn ontothelinethrough

∈
theoriginwithdirection b (equivalently,thesubspace U spannedby b).
Remark. The projection π (x) Rn is still an n-dimensional vector and

∈
notascalar.However,wenolongerrequire n coordinatestorepresentthe
projection, but only a single one if we want to express it with respect to
thebasisvector b thatspansthesubspace U: λ.
♦

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

3.8Orthogonal Projections 85

x Figure3.11

Projectionontoa
two-dimensional
subspace U with
basis b1,b2.The
x π (x) projection π U(x) of
− U x ∈ R3 onto U can
beexpressedasa
linearcombination

b of b1,b2 andthe
2
displacementvector
π (x) x − π U(x) is
U orthogonaltoboth
b1 and b2.

$$
1
$$

**Definition (Example 3):**
Example 3.10 (Projection onto a Line)

Find the projection matrix P onto the line through the origin spanned

(cid:2) (cid:3)(cid:62)
by b = 1 2 2 . b is a direction and a basis of the one-dimensional
subspace(linethroughorigin).
With(3.46),weobtain
  
1 1 2 2
bb(cid:62) 1 (cid:2) (cid:3) 1
Pπ = b(cid:62)b = 9 2 1 2 2 = 9 2 4 4 . (3.47)
2 2 4 4
Let us now choose a particular x and see whether it lies in the subspace
(cid:2) (cid:3)(cid:62)
spannedbyb.Forx= 1 1 1 ,theprojectionis
   
1 2 2 1 5 1
1 1
π U(x) = P πx = 2 4 41 = 10 span[2] . (3.48)
9 9∈
2 4 4 1 10 2
Note that the application of P to π (x) does not change anything, i.e.,

π U

P π (x)=π (x).Thisisexpectedbecauseaccordingto Definition3.10,

π U U

weknowthataprojectionmatrix P satisfies P 2x = P x forall x.

π π π

Remark. With the results from Chapter 4, we can show that π (x) is an

eigenvectorof P ,andthecorrespondingeigenvalueis 1.

3.8.2 Projection onto General Subspaces

If U isgivenbyaset

In the following, we look at orthogonal projections of vectors x Rn ofspanningvectors,
onto lower-dimensional subspaces U Rn with dim(U) = m (cid:62) ∈1. An whicharenota
⊆ basis,makesure
illustrationisgivenin Figure3.11.

Assumethat (b ,..., b ) isanorderedbasisof U.Anyprojection π (x)

1 m U basisb1,...,bm

onto U isnecessarilyanelementof U.Therefore,theycanberepresented beforeproceeding.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

86 Analytic Geometry
as linear combinations of the basis vectors b ,...,b of U, such that

$$
1 m
$$

Thebasisvectors π U(x) = (cid:80)mi=1 λibi.
formthecolumnsof As in the 1D case, we follow a three-step procedure to find the projec-
B ∈ Rn×m,where tion π (x) andtheprojectionmatrix P :

U π
B =[b1,...,bm].

1. Find the coordinates λ ,...,λ of the projection (with respect to the

$$
1 m
$$

basisof U),suchthatthelinearcombination

(cid:88)
π (x) = λ b = Bλ , (3.49)

$$
U ii i=1
$$

B = [b ,..., b ] Rn×m, λ = [λ ,...,λ ](cid:62) Rm , (3.50)

$$
1 m 1 m
$$

∈ ∈
is closest to x Rn. As in the 1D case, “closest” means “minimum
∈
distance”, which implies that the vector connecting π (x) U and

x Rn must be orthogonal to all basis vectors of U. Therefore,∈ we
∈
obtain m simultaneous conditions (assuming the dot product as the
innerproduct)
b , x π (x) = b(cid:62)(x π (x)) = 0 (3.51)
(cid:104)1 − U (cid:105) 1 − U
.
.
.
b , x π (x) = b(cid:62)(x π (x)) = 0 (3.52)
(cid:104)m − U (cid:105) m − U
which,with π (x) = Bλ,canbewrittenas

b(cid:62)(x Bλ) = 0 (3.53)
1 −
.
.
.
b(cid:62)(x Bλ) = 0 (3.54)
m −
suchthatweobtainahomogeneouslinearequationsystem
b(cid:62)  

$$
1
$$

 ...  x − Bλ = 0 ⇐⇒ B(cid:62)(x − Bλ) = 0 (3.55)
b(cid:62)

B(cid:62)Bλ = B(cid:62)x . (3.56)
⇐⇒
normalequation The last expression is called normal equation. Since b1,...,bm are a
basisof U and,therefore,linearlyindependent, B(cid:62)B Rm×m isreg-
∈
ular and can be inverted. This allows us to solve for the coefficients/
coordinates
λ = (B(cid:62)B)−1B(cid:62)x . (3.57)
pseudo-inverse The matrix (B(cid:62)B)−1B(cid:62) is also called the pseudo-inverse of B, which
canbecomputedfornon-squarematrices B.Itonlyrequiresthat B(cid:62)B
is positive definite, which is the case if B is full rank. In practical ap-
plications (e.g., linear regression), we often add a “jitter term” (cid:15)I to

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

3.8Orthogonal Projections 87
B(cid:62)B toguaranteeincreasednumericalstabilityandpositivedefinite-
ness. This “ridge” can be rigorously derived using Bayesian inference.
See Chapter9fordetails.
2. Find the projection π (x) U. We already established that π (x) =

∈
Bλ.Therefore,with(3.57)
π (x) = B(B(cid:62)B)−1B(cid:62)x . (3.58)

3. Find the projection matrix P . From (3.58), we can immediately see

thattheprojectionmatrixthatsolves P x = π (x) mustbe

π U

$$
P = B(B(cid:62)B)−1B(cid:62) .
$$ ((3.59))

Remark. The solution for projecting onto general subspaces includes the
1D case as a special case: If dim(U) = 1, then B(cid:62)B R is a scalar and
we can rewrite the projection matrix in (3.59) P =∈B(B(cid:62)B)−1B(cid:62) as

P = BB(cid:62),whichisexactlytheprojectionmatrixin(3.46).

π B(cid:62)B ♦

**Definition (Example 3):**
Example 3.11 (Projection onto a Two-dimensional Subspace)

     
10 6
For a subspace U = span[1 , 1] R3 and x = 0 R3 find the
⊆ ∈
12 0
coordinates λ of x intermsofthesubspace U,theprojectionpoint π (x)

andtheprojectionmatrix P .

First, we see that the generating set of U is a basis (linear indepen-
 
1 0
dence)andwritethebasisvectorsof U intoamatrix B = 1 1.
1 2
Second,wecomputethematrix B(cid:62)B andthevector B(cid:62)x as
  
(cid:20) (cid:21)10 (cid:20) (cid:21) (cid:20) (cid:21)6 (cid:20)(cid:21)
1 1 1 3 3 1 1 1 6
B(cid:62)B = 1 1 = , B(cid:62)x = 0 = .
0 1 2 3 5 0 1 2 0
12 0
(3.60)
Third,wesolvethenormalequation B(cid:62)Bλ = B(cid:62)x tofind λ:
(cid:20) (cid:21)(cid:20) (cid:21) (cid:20)(cid:21) (cid:20) (cid:21)
33λ 6 5
1= λ= . (3.61)
3 5 λ2 0 ⇐⇒ 3
−
Fourth,theprojection π (x) of x onto U,i.e.,intothecolumnspaceof

B,canbedirectlycomputedvia
 
5
π U(x) = Bλ =  2  . (3.62)
1
−

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

88 Analytic Geometry

projectionerror The corresponding projection error is the norm of the difference vector
Theprojectionerror betweentheoriginalvectoranditsprojectiononto U,i.e.,
isalsocalledthe (cid:13)(cid:13)
reconstructionerror. x π (x) = (cid:13)(cid:2)1 2 1(cid:3)(cid:62)(cid:13) = √6 . (3.63)
U (cid:13) (cid:13)
(cid:107)− (cid:107) −
Fifth,theprojectionmatrix(forany x R3)isgivenby
∈
 
5 2 1
P π = B(B(cid:62)B)−1B(cid:62) = 1  2 2 −2  . (3.64)
6
1 2 5
−
Toverifytheresults,wecan(a)checkwhetherthedisplacementvector
π (x) x is orthogonal to all basis vectors of U, and (b) verify that

P = P−2 (see Definition3.10).

π π

Remark. Theprojections π (x) arestillvectorsin Rn althoughtheyliein

an m-dimensional subspace U Rn. However, to represent a projected
⊆
vector we only need the m coordinates λ ,...,λ with respect to the

$$
1 m
$$

basisvectors b ,..., b of U.

$$
1 m
$$

♦
Remark. In vector spaces with general inner products, we have to pay
attention when computing angles and distances, which are defined by
meansoftheinnerproduct.
Wecanfind ♦
approximate Projectionsallowustolookatsituationswherewehavealinearsystem
solutionsto Ax = b without a solution. Recall that this means that b does not lie in

unsolvablelinear

the span of A, i.e., the vector b does not lie in the subspace spanned by

equationsystems

thecolumnsof A.Giventhatthelinearequationcannotbesolvedexactly,

usingprojections.

we can find an approximate solution. The idea is to find the vector in the
subspacespannedbythecolumnsof A thatisclosestto b,i.e.,wecompute
theorthogonalprojectionof b ontothesubspacespannedbythecolumns
of A. This problem arises often in practice, and the solution is called the
least-squares least-squares solution (assuming the dot product as the inner product) of
solution an overdetermined system. This is discussed further in Section 9.4. Using
reconstruction errors (3.63) is one possible approach to derive principal
componentanalysis(Section10.3).
Remark. Wejustlookedatprojectionsofvectors x ontoasubspace U with
basis vectors b ,..., b . If this basis is an ONB, i.e., (3.33) and (3.34)

$$
1 k
$$

{ }
aresatisfied,theprojectionequation(3.58)simplifiesgreatlyto
π (x) = BB(cid:62)x (3.65)

since B(cid:62)B = I withcoordinates
λ = B(cid:62)x . (3.66)
This means that we no longer have to compute the inverse from (3.58),
whichsavescomputationtime.
♦

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

3.8Orthogonal Projections 89

3.8.3 Gram-Schmidt Orthogonalization

Projections are at the core of the Gram-Schmidt method that allows us to
constructivelytransformanybasis (b ,..., b ) ofan n-dimensionalvector

$$
1 n
$$

space V into an orthogonal/orthonormal basis (u ,...,u ) of V . This

$$
1 n
$$

basisalwaysexists(Liesenand Mehrmann,2015)and span[b ,..., b ] =

$$
1 n
$$

span[u1,..., un].The Gram-Schmidtorthogonalization methoditeratively Gram-Schmidt
constructsanorthogonalbasis (u ,..., u ) fromanybasis (b ,..., b ) of orthogonalization

$$
1 n 1 n
$$

V asfollows:
u :=b (3.67)

$$
1 1
$$

u := b π (b ), k = 2,...,n. (3.68)

kk − span[u1,...,uk−1] k

In (3.68), the kth basis vector b is projected onto the subspace spanned

by the first k 1 constructed orthogonal vectors u ,...,u ; see Sec-

$$
1 k−1
$$

−
tion 3.8.2. This projection is then subtracted from b and yields a vector

u that is orthogonal to the (k 1)-dimensional subspace spanned by

−
u ,...,u . Repeating this procedure for all n basis vectors b ,...,b

$$
1 k−1 1 n
$$

yields an orthogonal basis (u ,..., u ) of V . If we normalize the u , we

$$
1n k
$$

obtainan ONBwhere u = 1 for k = 1,...,n.

(cid:107) (cid:107)

**Definition (Example 3):**
Example 3.12 (Gram-Schmidt Orthogonalization)

$$
b_{2} b_{2} u_{2} b_{2} Gram-Schmidt
$$

orthogonalization.
(a)non-orthogonal
basis (b1,b2) of R2;

$$
0 b_{1} 0 \pispan[u_{1}](b_{2}) u_{1} 0 \pispan[u_{1}](b_{2}) u_{1} (b)firstconstructed
$$

(a) Original non-orthogonal (b) First new basis vector (c) Orthogonal basis vectors u1 basisvector u1 and
orthogonal
basisvectors b1,b2. uontothesubspacespannedby1 = b1 andprojectionof b2 and u2 = b2 − πspan[u1](b2). projectionof b2
u1. onto span[u1];
(c)orthogonalbasis
Considerabasis (b1, b2) of R2,where (u1,u2) of R2.

(cid:20) (cid:21) (cid:20) (cid:21)
2 1
b= , b= ; (3.69)
1 0 2 1
seealso Figure3.12(a).Usingthe Gram-Schmidtmethod,weconstructan
orthogonal basis (u , u ) of R2 as follows (assuming the dot product as

$$
1 2
$$

theinnerproduct):
(cid:20) (cid:21)
2
u :=b = , (3.70)

$$
1 1 0
$$

uu(cid:62) (cid:20)1(cid:21) (cid:20)1 0(cid:21)(cid:20)1(cid:21) (cid:20)0(cid:21)
u :=b π (b )(3.45)= b 1 1 b = = .
2 2− span[u1] 2 2− u 2 2 1 − 0 0 1 1

$$
1
$$

(cid:107) (cid:107)
(3.71)

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

90 Analytic Geometry

Figure3.13x x

Projectionontoan
affinespace.
(a)originalsetting;
(b)settingshifted L xx0 L
by −x0 sothat − π L(x)
x x
x − x0 canbe 0 0
projectedontothe
b b U=L x b

directionspace U; 2 2 −0 2

π (x x )
(c)projectionis U − 0
translatedbackto 0 b 0 b 0 b

1 1 1
x0 +π U(x−x0), (a)Setting. (b) Reduce problem to pro- (c)Addsupportpointbackin
whichgivesthefinal
jection π U onto vector sub- togetaffineprojection π L.
orthogonal
space.
projection π L(x).

Thesestepsareillustratedin Figures3.12(b)and(c).Weimmediatelysee
that u and u areorthogonal,i.e., u(cid:62)u = 0.

$$
1 2 12
$$

3.8.4 Projection onto Affine Subspaces

Thus far, we discussed how to project a vector onto a lower-dimensional
subspace U.Inthefollowing,weprovideasolutiontoprojectingavector
ontoanaffinesubspace.
Considerthesettingin Figure3.13(a).Wearegivenanaffinespace L =
x + U, where b , b are basis vectors of U. To determine the orthogonal

$$
0 12
$$

projection π (x) of x onto L, we transform the problem into a problem

that we know how to solve: the projection onto a vector subspace. In
order to get there, we subtract the support point x from x and from L,

$$
0
$$

sothat L x = U isexactlythevectorsubspace U.Wecannowusethe

$$
0
$$

−
orthogonalprojectionsontoasubspacewediscussedin Section3.8.2and
obtain the projection π (x x ), which is illustrated in Figure 3.13(b).

$$
U 0
$$

−
Thisprojectioncannowbetranslatedbackinto L byadding x ,suchthat

$$
0
$$

weobtaintheorthogonalprojectionontoanaffinespace L as
π (x) = x + π (x x ), (3.72)

$$
L 0 U 0
$$

−
where π ( ) is the orthogonal projection onto the subspace U, i.e., the

·
directionspaceof L;see Figure3.13(c).
From Figure3.13,itisalsoevidentthatthedistanceof x fromtheaffine
space L isidenticaltothedistanceof x x from U,i.e.,

$$
0
$$

−
d(x,L)= x π (x) = x (x +π (x x )) (3.73a)

$$
L 0 U 0
$$

(cid:107)− (cid:107) (cid:107)− − (cid:107)
= d(x x ,π (x x )). (3.73b)

$$
0U 0
$$

− −
Wewilluseprojectionsontoanaffinesubspacetoderivetheconceptof
aseparatinghyperplanein Section12.1.

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

3.9Rotations 91

Figure3.14 A

rotationrotates
objectsinaplane
abouttheorigin.If
Original
therotationangleis
Rotatedby112.5◦ positive,werotate
counterclockwise.

Figure3.15 The

roboticarmneedsto
rotateitsjointsin
ordertopickup
objectsortoplace
themcorrectly.
Figuretaken
from(Deisenroth
etal.,2015).

3.9 Rotations

Length and angle preservation, as discussed in Section 3.4, are the two
characteristics of linear mappings with orthogonal transformation matri-
ces. In the following, we will have a closer look at specific orthogonal
transformationmatrices,whichdescriberotations.
A rotation is a linear mapping (more specifically, an automorphism of rotation
a Euclidean vector space) that rotates a plane by an angle θ about the
origin, i.e., the origin is a fixed point. For a positive angle θ > 0, by com-
monconvention,werotateinacounterclockwisedirection.Anexampleis
shownin Figure3.14,wherethetransformationmatrixis
(cid:20) (cid:21)
0.38 0.92
R=− − . (3.74)
0.92 0.38
−
Important application areas of rotations include computer graphics and
robotics. For example, in robotics, it is often important to know how to
rotate the joints of a robotic arm in order to pick up or place an object,
see Figure3.15.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

92 Analytic Geometry

Figure3.16 Φ(e )=[ sinθ,cosθ](cid:62)

Rotationofthe 2− cosθ
standardbasisin R2
byanangle θ. e2
Φ(e )=[cosθ,sinθ](cid:62)

$$
1
$$

$$
sin\theta \theta \theta sin\theta e cos\theta − 1
$$

3.9.1 Rotations in R2

(cid:26) (cid:20)(cid:21) (cid:20)(cid:21)(cid:27)
1 0
Consider the standard basis e = , e = of R2, which defines
1 0 2 1
the standard coordinate system in R2. We aim to rotate this coordinate
system by an angle θ as illustrated in Figure 3.16. Note that the rotated
vectorsarestilllinearlyindependentand,therefore,areabasisof R2.This
meansthattherotationperformsabasischange.
Rotations Φ are linear mappings so that we can express them by a
rotationmatrix rotation matrix R(θ). Trigonometry (see Figure 3.16) allows us to de-
terminethecoordinatesoftherotatedaxes(theimageof Φ)withrespect
tothestandardbasisin R2.Weobtain
(cid:20) (cid:21) (cid:20) (cid:21)
cos θ sin θ
Φ(e )= , Φ(e )= − . (3.75)
1 sinθ 2 cosθ
Therefore, the rotation matrix that performs the basis change into the
rotatedcoordinates R(θ) isgivenas
(cid:20) (cid:21)
(cid:2) (cid:3) cosθ sinθ
R(θ) = Φ(e1) Φ(e2) = sin θ −cos θ . (3.76)

3.9.2 Rotations in R3

Incontrasttothe R2 case,in R3 wecanrotateanytwo-dimensionalplane
aboutaone-dimensionalaxis.Theeasiestwaytospecifythegeneralrota-
tionmatrixistospecifyhowtheimagesofthestandardbasis e ,e ,e are

$$
1 2 3
$$

supposedtoberotated,andmakingsuretheseimages Re ,Re ,Re are

$$
1 2 3
$$

orthonormal to each other. We can then obtain a general rotation matrix
R bycombiningtheimagesofthestandardbasis.
To have a meaningful rotation angle, we have to define what “coun-
terclockwise” means when we operate in more than two dimensions. We
use the convention that a “counterclockwise” (planar) rotation about an
axis refers to a rotation about an axis when we look at the axis “head on,
fromtheendtowardtheorigin”.In R3,therearethereforethree(planar)
rotationsaboutthethreestandardbasisvectors(see Figure3.17):

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

3.9Rotations 93

e Figure3.17

3
Rotationofavector
(gray)in R3 byan
angle θ aboutthe
e3-axis.Therotated
vectorisshownin
blue.
e

e
θ 1

Rotationaboutthe e -axis

$$
1
$$

 
1 0 0
(cid:2) (cid:3)
R1(θ) = Φ(e1) Φ(e2) Φ(e3) = 0 cos θ sin θ . (3.77)
−
0 sinθ cosθ
Here, the e coordinate is fixed, and the counterclockwise rotation is

$$
1
$$

performedinthe e e plane.

$$
2 3
$$

Rotationaboutthe e -axis

$$
2
$$

 
cosθ 0 sinθ
R2(θ) =  0 1 0  . (3.78)
sinθ 0 cosθ
−
Ifwerotatethe e e planeaboutthe e axis,weneedtolookatthe e

$$
13 2 2
$$

axisfromits“tip”towardtheorigin.
Rotationaboutthe e -axis

$$
3
$$

 
cosθ sinθ 0
−
R3(θ) = sin θ cos θ 0 . (3.79)
0 0 1
Figure3.17illustratesthis.

3.9.3 Rotations in n Dimensions

The generalization of rotations from 2D and 3D to n-dimensional Eu-
clidean vector spaces can be intuitively described as fixing n 2 dimen-
−
sionsandrestricttherotationtoatwo-dimensionalplaneinthe n-dimen-
sional space. As in the three-dimensional case, we can rotate any plane
(two-dimensionalsubspaceof Rn).

**Definition (Definition 3):**
Definition 3.11 (Givens Rotation). Let V bean n-dimensional Euclidean

vector space and Φ : V V an automorphism with transformation ma-
→

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

94 Analytic Geometry
trix
 
I0 0

$$
i−1
$$

··· ···
0 cosθ 0 sinθ 0
Rij(θ) :=  0 0 Ij−i−1 − 0 0  Rn×n , (3.80)
 ∈
0 sinθ 0 cosθ 0
0 0I

··· ···
Givensrotation for 1 (cid:54) i < j (cid:54) n and θ R. Then Rij(θ) is called a Givens rotation.
∈
Essentially, R (θ) istheidentitymatrix I with

ij n

r =cosθ, r = sinθ, r =sinθ, r =cosθ. (3.81)

ii ij ji jj

−
Intwodimensions(i.e., n = 2),weobtain(3.76)asaspecialcase.

3.9.4 Properties of Rotations

Rotations exhibit a number of useful properties, which can be derived by
consideringthemasorthogonalmatrices(Definition3.8):
Rotationspreservedistances,i.e., x y = R (x) R (y) .Inother

θ θ

(cid:107) − (cid:107) (cid:107) − (cid:107)
words,rotationsleavethedistancebetweenanytwopointsunchanged
afterthetransformation.
Rotationspreserveangles,i.e.,theanglebetween R x and R y equals

θ θ

theanglebetween x and y.
Rotations in three (or more) dimensions are generally not commuta-
tive. Therefore, the order in which rotations are applied is important,
eveniftheyrotateaboutthesamepoint.Onlyintwodimensionsvector
rotations are commutative, such that R(φ)R(θ) = R(θ)R(φ) for all
φ,θ [0, 2π).Theyforman Abeliangroup(withmultiplication)onlyif
∈
theyrotateaboutthesamepoint(e.g.,theorigin).

3.10 Further Reading

Inthischapter,wegaveabriefoverviewofsomeoftheimportantconcepts
ofanalyticgeometry,whichwewilluseinlaterchaptersofthebook.Fora
broader and more in-depth overview of some the concepts we presented,
we refer to the following excellent books: Axler (2015) and Boyd and
Vandenberghe(2018).
Innerproductsallowustodeterminespecificbasesofvector(sub)spaces,
whereeachvectorisorthogonaltoallothers(orthogonalbases)usingthe
Gram-Schmidt method. These bases are important in optimization and
numerical algorithms for solving linear equation systems. For instance,
Krylov subspace methods, such as conjugate gradients or the generalized
minimal residual method (GMRES), minimize residual errors that are or-
thogonaltoeachother(Stoerand Burlirsch,2002).
In machine learning, inner products are important in the context of

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

3.10Further Reading 95
kernelmethods(Scho¨lkopfand Smola,2002).Kernelmethodsexploitthe
fact that many linear algorithms can be expressed purely by inner prod-
uct computations. Then, the “kernel trick” allows us to compute these
inner products implicitly in a (potentially infinite-dimensional) feature
space,withoutevenknowingthisfeaturespaceexplicitly.Thisallowedthe
“non-linearization”ofmanyalgorithmsusedinmachinelearning,suchas
kernel-PCA (Scho¨lkopf et al., 1997) for dimensionality reduction. Gaus-
sianprocesses(Rasmussenand Williams,2006)alsofallintothecategory
of kernel methods and are the current state of the art in probabilistic re-
gression (fitting curves to data points). The idea of kernels is explored
furtherin Chapter12.
Projectionsareoftenusedincomputergraphics,e.g.,togenerateshad-
ows.Inoptimization,orthogonalprojectionsareoftenusedto(iteratively)
minimize residual errors. This also has applications in machine learning,
e.g., in linear regression where we want to find a (linear) function that
minimizes the residual errors, i.e., the lengths of the orthogonal projec-
tions of the data onto the linear function (Bishop, 2006). We will investi-
gate this further in Chapter 9. PCA (Pearson, 1901; Hotelling, 1933) also
uses projections to reduce the dimensionality of high-dimensional data.
Wewilldiscussthisinmoredetailin Chapter10.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

96 Analytic Geometry

3.1 Showthat (cid:104)·, ·(cid:105) definedforall x =[x ,x ](cid:62) ∈ R2 and y =[y ,y ](cid:62) ∈ R2 by
1 2 1 2
(cid:104)x,y(cid:105) := x y −(x y +x y )+2(x y )
1 1 1 2 2 1 2 2

isaninnerproduct.
3.2 Consider R2 with (cid:104)·, ·(cid:105) definedforall x and y in R2 as
(cid:20) (cid:21)
2 0
(cid:104)x, y(cid:105) := x(cid:62) y .
1 2
(cid:124) (cid:123)(cid:122) (cid:125)

=:A
Is (cid:104)·, ·(cid:105) aninnerproduct?
3.3 Computethedistancebetween
  
1 −1
x = 2 , y = −1
3 0
using
a. (cid:104)x, y(cid:105) := x(cid:62)y
 
2 1 0
b. (cid:104)x, y(cid:105) := x(cid:62)Ay , A := 1 3 −1
0 −1 2
3.4 Computetheanglebetween
(cid:20)(cid:21) (cid:20) (cid:21)
1 −1
x= , y=
2 −1
using
a. (cid:104)x, y(cid:105) := x(cid:62)y
(cid:20) (cid:21)
2 1
b. (cid:104)x, y(cid:105) := x(cid:62)By , B :=
1 3
3.5 Consider the Euclidean vector space R5 with the dot product. A subspace
U ⊆ R5 and x ∈ R5 aregivenby
         
0 1 −3 −1 −1
−1 −3  4  −3 −9
         
U =span[ 2 ,  1 ,  1 ,  5 ] , x = −1
         
 0  −1  2   0   4 
2 2 1 7 1
a. Determinetheorthogonalprojection π (x) of x onto U
U
b. Determinethedistance d(x,U)
3.6 Consider R3 withtheinnerproduct
 
2 1 0
(cid:104)x, y(cid:105) := x(cid:62) 1 2 −1 y .
0 −1 2
Furthermore,wedefine e , e , e asthestandard/canonicalbasisin R3.
1 2 3

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

Exercises 97
a. Determinetheorthogonalprojection π (e ) of e onto
U2 2
U =span[e ,e ].
1 3

Hint:Orthogonalityisdefinedthroughtheinnerproduct.
b. Computethedistance d(e ,U).
2
c. Drawthescenario:standardbasisvectorsand π (e )
U 2

3.7 Let V beavectorspaceand π anendomorphismof V .
a. Provethat π isaprojectionifandonlyif id − π isaprojection,where
V
id istheidentityendomorphismon V .
V
b. Assumenowthat π isaprojection.Calculate Im(id −π) and ker(id −π)
V V
asafunctionof Im(π) and ker(π).

3.8 Using the Gram-Schmidt method, turn the basis B = (b ,b ) of a two-

1 2
dimensionalsubspace U ⊆ R3 intoan ONB C =(c , c ) of U,where
1 2

  
1 −1
b1 := 1 , b2 :=  2  .
1 0
3.9 Let n ∈ N∗ and let x1,...,xn > 0 be n positive real numbers so that x1 +
··· + xn =1.Usethe Cauchy-Schwarzinequalityandshowthat
a. (cid:80)n x2 (cid:62) 1

i=1 i n

b. (cid:80)n 1 (cid:62)n2

i=1 xi

Hint: Think about the dot product on Rn. Then, choose specific vectors
x, y ∈ Rn andapplythe Cauchy-Schwarzinequality.
3.10 Rotatethevectors
(cid:20)(cid:21) (cid:20) (cid:21)
2 0
x := , x :=
1 2
3 −1
by 30◦.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

## 4 Matrix Decompositions

### Content

In Chapters2and3,westudiedwaystomanipulateandmeasurevectors,
projections of vectors, and linear mappings. Mappings and transforma-
tionsofvectorscanbeconvenientlydescribedasoperationsperformedby
matrices.Moreover,dataisoftenrepresentedinmatrixformaswell,e.g.,
where the rows of the matrix represent different people and the columns
describedifferentfeaturesofthepeople,suchasweight,height,andsocio-
economicstatus.Inthischapter,wepresentthreeaspectsofmatrices:how
tosummarizematrices,howmatricescanbedecomposed,andhowthese
decompositionscanbeusedformatrixapproximations.
We first consider methods that allow us to describe matrices with just
a few numbers that characterize the overall properties of matrices. We
will do this in the sections on determinants (Section 4.1) and eigenval-
ues(Section4.2)fortheimportantspecialcaseofsquarematrices.These
characteristic numbers have important mathematical consequences and
allow us to quickly grasp what useful properties a matrix has. From here
we will proceed to matrix decomposition methods: An analogy for ma-
trix decomposition is the factoring of numbers, such as the factoring of
21 into prime numbers 7 3. For this reason matrix decomposition is also
·
matrixfactorization often referred to as matrix factorization. Matrix decompositions are used
to describe a matrix by means of a different representation using factors
ofinterpretablematrices.
We will first cover a square-root-like operation for symmetric, positive
definite matrices, the Cholesky decomposition (Section 4.3). From here
we will look at two related methods for factorizing matrices into canoni-
cal forms. The first one is known as matrix diagonalization (Section 4.4),
which allows us to represent the linear mapping using a diagonal trans-
formation matrix if we choose an appropriate basis. The second method,
singular value decomposition (Section 4.5), extends this factorization to
non-squarematrices,anditisconsideredoneofthefundamentalconcepts
inlinearalgebra.Thesedecompositionsarehelpful,asmatricesrepresent-
ingnumericaldataareoftenverylargeandhardtoanalyze.Weconclude
the chapter with a systematic overview of the types of matrices and the
characteristicpropertiesthatdistinguishthemintheformofamatrixtax-
onomy(Section4.7).
The methods that we cover in this chapter will become important in
98
Thismaterialwillbepublishedby Cambridge University Pressas Mathematicsfor Machine Learn-
ing by Marc Peter Deisenroth,A.Aldo Faisal,and Cheng Soon Ong.Thispre-publicationversionis
freetoviewanddownloadforpersonaluseonly.Notforre-distribution,re-saleoruseinderiva-
tiveworks. (cid:13)c by M.P.Deisenroth,A.A.Faisal,and C.S.Ong,2019. https://mml-book.com.

4.1Determinantand Trace 99

tests usedin Figure4.1Amind

Determinant Invertibility Cholesky
mapoftheconcepts
introducedinthis

u uchapter,alongwith sse ewheretheyareused dd

in ininotherpartsofthe

book.
Eigenvalues Chapter6
Probability
&distributions

d
eter usedin

constructs usedin
Eigenvectors Orthogonalmatrix Diagonalization

usedin
u n
sedin SVD usedi

Chapter10
Dimensionality
reduction

both subsequent mathematical chapters, such as Chapter 6, but also in
appliedchapters,suchasdimensionalityreductionin Chapters10orden-
sity estimation in Chapter 11. This chapter’s overall structure is depicted
inthemindmapof Figure4.1.

4.1 Determinant and Trace

Determinants are important concepts in linear algebra. A determinant is notation |A| must
a mathematical object in the analysis and solution of systems of linear notbeconfused
equations. Determinants are only defined for square matrices A Rn×n, withtheabsolute
∈ value.
i.e., matrices with the same number of rows and columns. In this book,
wewritethedeterminantas det(A) orsometimesas A sothat
| |
(cid:12) (cid:12)
(cid:12) a11 a12 ... a1n (cid:12)
(cid:12) (cid:12)
(cid:12) a21 a22 ... a2n (cid:12)
det(A)=(cid:12)(cid:12) .. ... .. (cid:12)(cid:12). (4.1)
(cid:12) . . (cid:12)
(cid:12) (cid:12)
(cid:12)a a ... a (cid:12)

$$
n_{1} n_{2} nn
$$

The determinant of a square matrix A Rn×n is a function that maps A determinant
∈

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

100 Matrix Decompositions
onto a real number. Before providing a definition of the determinant for
general n n matrices, let us have a look at some motivating examples,
×
anddefinedeterminantsforsomespecialmatrices.

**Definition (Example 4):**
Example 4.1 (Testing for Matrix Invertibility)

Let us begin with exploring if a square matrix A is invertible (see Sec-
tion 2.2.2). For the smallest cases, we already know when a matrix
is invertible. If A is a 1 1 matrix, i.e., it is a scalar number, then
A = a = A−1 = 1.Thus×a 1 = 1 holds,ifandonlyif a = 0.
⇒ a a (cid:54)
For 2 2 matrices, by the definition of the inverse (Definition 2.3), we
knowthat× AA−1 = I.Then,with(2.24),theinverseof A is
(cid:20) (cid:21)
1 a a

$$
A−1= 22 − 12 .
$$ ((4.2))

aa aa a a

$$
11 22− 12 21 − 21 11
$$

Hence, A isinvertibleifandonlyif aaaa =0. (4.3)

$$
11 22 12 21
$$

− (cid:54)
Thisquantityisthedeterminantof A R2×2,i.e.,
∈
(cid:12) (cid:12)
(cid:12)a a (cid:12)
det(A) = (cid:12) 11 12(cid:12) = a a a a . (4.4)

$$
(cid:12)a a (cid:12) 11 22− 12 21
$$

$$
(cid:12) 21 22(cid:12)
$$

**Definition (Example 4):**
Example 4.1 points already at the relationship between determinants
and the existence of inverse matrices. The next theorem states the same
resultfor n n matrices.
×

Theorem4.1. Foranysquarematrix A Rn×n itholdsthat A isinvertible

∈
ifandonlyif det(A) = 0.
(cid:54)
We have explicit (closed-form) expressions for determinants of small
matricesintermsoftheelementsofthematrix.For n = 1,
det(A) = det(a ) = a . (4.5)

$$
11 11
$$

For n = 2,
(cid:12) (cid:12)
det(A) = (cid:12)(cid:12)(cid:12)aa1121 aa1222(cid:12)(cid:12)(cid:12) = a11a22 − a12a21 , (4.6)
whichwehaveobservedintheprecedingexample.
For n = 3 (knownas Sarrus’rule),
(cid:12) (cid:12)
(cid:12)a11 a12 a13(cid:12)
(cid:12) (cid:12)
(cid:12)a21 a22 a23(cid:12) = a11a22a33 + a21a32a13 + a31a12a23 (4.7)
(cid:12) (cid:12)
(cid:12)a a a(cid:12)

$$
31 32 33
$$

aaaaaaaaa .

$$
31 22 13 11 32 23 21 12 33
$$

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

4.1Determinantand Trace 101
For a memory aid of the product terms in Sarrus’ rule, try tracing the
elementsofthetripleproductsinthematrix.
We call a square matrix T an upper-triangular matrix if Tij = 0 for upper-triangular
i > j,i.e.,thematrixiszerobelowitsdiagonal.Analogously,wedefinea matrix
lower-triangularmatrixasamatrixwithzerosaboveitsdiagonal.Foratri- lower-triangular

angularmatrix T Rn×n,thedeterminantistheproductofthediagonal matrix

∈
elements,i.e.,

(cid:89)
det(T)= T . (4.8)

ii
i=1
Thedeterminantis
thesignedvolume
oftheparallelepiped

**Definition (Example 4):**
Example 4.2 (Determinants as Measures of Volume) formedbythe

The notion of a determinant is natural when we consider it as a mapping columnsofthe
from a set of n vectors spanning an object in Rn. It turns out that the de- matrix.

Figure4.2 Thearea

terminant det(A) isthesignedvolumeofan n-dimensionalparallelepiped

oftheparallelogram

formedbycolumnsofthematrix A. (shadedregion)
For n = 2, the columns of the matrix form a parallelogram; see Fig- spannedbythe

vectors b and g is

ure 4.2. As the angle between vectors gets smaller, the area of a parallel-

|det([b, g])|.

ogram shrinks, too. Consider two vectors b, g that form the columns of a
matrix A = [b, g].Then,theabsolutevalueofthedeterminantof A isthe
area of the parallelogram with vertices 0, b, g, b + g. In particular, if b, g b
are linearly dependent so that b = λg for some λ R, they no longer
∈ g
formatwo-dimensionalparallelogram.Therefore,thecorrespondingarea

is 0. On the contrary, if b, g are linearly independent and are multiples of Figure4.3 The

(cid:20)b(cid:21) volumeofthe
thecanonicalbasisvectors e ,e thentheycanbewrittenas b = and parallelepiped

$$
12 0 (shadedvolume)
$$

(cid:20)(cid:21) (cid:12) (cid:12)
0 (cid:12)b 0(cid:12) spannedbyvectors
g = ,andthedeterminantis (cid:12) (cid:12) = bg 0 = bg.

g (cid:12)0 g(cid:12) − r,b,g is
|det([r, b, g])|.

The sign of the determinant indicates the orientation of the spanning
vectors b, g with respect to the standard basis (e , e ). In our figure, flip-

$$
1 2
$$

pingtheorderto g, b swapsthecolumnsof A andreversestheorientation
of the shaded area. This becomes the familiar formula: area = height
length. This intuition extends to higher dimensions. In R3, we consider× b
three vectors r, b, g R3 spanning the edges of a parallelepiped, i.e., a r
∈ g
solidwithfacesthatareparallelparallelograms(see Figure4.3).Theab- Thesignofthe
solutevalueofthedeterminantofthe 3 3 matrix [r, b, g] isthevolume determinant
× indicatesthe
of the solid. Thus, the determinant acts as a function that measures the

orientationofthe

signedvolumeformedbycolumnvectorscomposedinamatrix. spanningvectors.
Considerthethreelinearlyindependentvectors r, g, b R3 givenas
∈
    
2 6 1
r =  0  , g = 1 , b =  4  . (4.9)
8 0 1
− −

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

102 Matrix Decompositions

Writingthesevectorsasthecolumnsofamatrix
 
2 6 1
A = [r, g, b] =  0 1 4  (4.10)
8 0 1
− −
allowsustocomputethedesiredvolumeas
V = det(A) = 186. (4.11)
| |

Computingthedeterminantofan n n matrixrequiresageneralalgo-
×
rithmtosolvethecasesfor n > 3,whichwearegoingtoexploreinthefol-
lowing. Theorem 4.2 below reduces the problem of computing the deter-
minantofann nmatrixtocomputingthedeterminantof(n 1) (n 1)
× − × −
matrices. By recursively applying the Laplace expansion (Theorem 4.2),
we can therefore compute determinants of n n matrices by ultimately
×
computingdeterminantsof 2 2 matrices.
Laplaceexpansion ×

**Theorem (Theorem 4):**
Theorem 4.2 (Laplace Expansion). Consider a matrix A Rn×n. Then,

∈
forall j = 1,...,n:

det(Ak,j) iscalled 1. Expansionalongcolumn j
a minor and
n

(−1)k+j det(Ak,j) det(A) = (cid:88)( 1)k+ja det(A ) . (4.12)

acofactor. − kj k,j
k=1

2. Expansionalongrow j

(cid:88)
det(A)= ( 1)k+ja det(A ). (4.13)

jk j,k

$$
k=1
$$

Here A R(n−1)×(n−1) is the submatrix of A that we obtain when delet-

∈
ingrow k andcolumn j.

**Definition (Example 4):**
Example 4.3 (Laplace Expansion)

Letuscomputethedeterminantof
 
1 2 3
A=3 1 2 (4.14)
0 0 1
usingthe Laplaceexpansionalongthefirstrow.Applying(4.13)yields
(cid:12) (cid:12)
(cid:12)1 2 3(cid:12) (cid:12) (cid:12)
(cid:12) (cid:12) (cid:12)1 2(cid:12)
(cid:12)3 1 2(cid:12)=( 1)1+1 1(cid:12) (cid:12)
(cid:12) (cid:12) − · (cid:12)0 1(cid:12)
(cid:12)0 0 1(cid:12) (4.15)
(cid:12) (cid:12) (cid:12) (cid:12)
(cid:12)3 2(cid:12) (cid:12)3 1(cid:12)
+( 1)1+2 2(cid:12) (cid:12)+( 1)1+3 3(cid:12) (cid:12).
− · (cid:12)0 1(cid:12) − · (cid:12)0 0(cid:12)

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

4.1Determinantand Trace 103

Weuse(4.6)tocomputethedeterminantsofall 2 2 matricesandobtain
×
det(A)=1(1 0) 2(3 0)+3(0 0)= 5. (4.16)
− − − − −
Forcompletenesswecancomparethisresulttocomputingthedetermi-
nantusing Sarrus’rule(4.7):
det(A) = 1 1 1+3 0 3+0 2 2 0 1 3 1 0 2 3 2 1 = 1 6 = 5 . (4.17)
· · · · · · − · · − · · − · · − −

For A Rn×n thedeterminantexhibitsthefollowingproperties:

∈
Thedeterminantofamatrixproductistheproductofthecorresponding
determinants, det(AB) = det(A)det(B).
Determinantsareinvarianttotransposition,i.e., det(A) = det(A(cid:62)).
If A isregular(invertible),then det(A−1) = 1 .

$$
det(A)
$$

Similarmatrices(Definition2.22)possessthesamedeterminant.There-
fore, for a linear mapping Φ : V V all transformation matrices A

$$
\Phi
$$

→
of Φ have the same determinant. Thus, the determinant is invariant to
thechoiceofbasisofalinearmapping.
Adding a multiple of a column/row to another one does not change
det(A).
Multiplication of a column/row with λ R scales det(A) by λ. In
∈
particular, det(λ A) = λn det(A).
Swappingtworows/columnschangesthesignof det(A).
Becauseofthelastthreeproperties,wecanuse Gaussianelimination(see
Section 2.1) to compute det(A) by bringing A into row-echelon form.
We can stop Gaussian elimination when we have A in a triangular form
wheretheelementsbelowthediagonalareall 0.Recallfrom(4.8)thatthe
determinantofatriangularmatrixistheproductofthediagonalelements.

**Theorem (Theorem 4):**
Theorem 4.3. A square matrix A Rn×n has det(A) = 0 if and only if

∈ (cid:54)
rk(A) = n.Inotherwords, A isinvertibleifandonlyifitisfullrank.
When mathematics was mainly performed by hand, the determinant
calculation was considered an essential way to analyze matrix invertibil-
ity. However, contemporary approaches in machine learning use direct
numerical methods that superseded the explicit calculation of the deter-
minant. For example, in Chapter 2, we learned that inverse matrices can
be computed by Gaussian elimination. Gaussian elimination can thus be
usedtocomputethedeterminantofamatrix.
Determinants will play an important theoretical role for the following
sections, especially when we learn about eigenvalues and eigenvectors
(Section4.2)throughthecharacteristicpolynomial.

**Definition (Definition 4):**
Definition 4.4. The trace ofasquarematrix A Rn×n isdefinedas trace

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

104 Matrix Decompositions

(cid:88)
tr(A) := a , (4.18)

$$
ii i=1
$$

i.e.,thetraceisthesumofthediagonalelementsof A.
Thetracesatisfiesthefollowingproperties:
tr(A + B) = tr(A)+ tr(B) for A, B Rn×n
∈
tr(α A) = αtr(A) ,α R for A Rn×n
∈ ∈
tr(I ) = n

tr(AB) = tr(BA) for A Rn×k, B Rk×n
∈ ∈
It can be shown that only one function satisfies these four properties to-
gether–thetrace(Gohbergetal.,2012).
Thepropertiesofthetraceofmatrixproductsaremoregeneral.Specif-
Thetraceis ically,thetraceisinvariantundercyclicpermutations,i.e.,

cyclicpermutations. tr(AKL) = tr(KLA) (4.19)

formatrices A Ra×k, K Rk×l, L Rl×a.Thispropertygeneralizesto

∈ ∈ ∈
productsofanarbitrarynumberofmatrices.Asaspecialcaseof(4.19),it
followsthatfortwovectors x, y Rn
∈
tr(xy(cid:62)) = tr(y(cid:62)x) = y(cid:62)x R . (4.20)
∈
Given a linear mapping Φ : V V , where V is a vector space, we
→
define the trace of this map by using the trace of matrix representation
of Φ. For a given basis of V , we can describe Φ by means of the transfor-
mation matrix A. Then the trace of Φ is the trace of A. For a different
basis of V , it holds that the corresponding transformation matrix B of Φ
canbeobtainedbyabasischangeoftheform S−1AS forsuitable S (see
Section2.7.2).Forthecorrespondingtraceof Φ,thismeans
tr(B) = tr(S−1AS) (4.19)= tr(ASS−1) = tr(A) . (4.21)
Hence, while matrix representations of linear mappings are basis depen-
dentthetraceofalinearmapping Φ isindependentofthebasis.
In this section, we covered determinants and traces as functions char-
acterizingasquarematrix.Takingtogetherourunderstandingofdetermi-
nants and traces we can now define an important equation describing a
matrix A in terms of a polynomial, which we will use extensively in the
followingsections.

**Definition (Definition 4):**
Definition 4.5 (Characteristic Polynomial). For λ R and a square ma-

trix A Rn×n ∈

∈
p (λ) := det(A λ I) (4.22a)

−
= c + c λ + c λ2 + + c λn−1 +( 1)nλn , (4.22b)

$$
0 1 2 n−1
$$

··· −
characteristic c0,...,cn−1 R,isthe characteristicpolynomial of A.Inparticular,
∈

polynomial
Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

4.2Eigenvaluesand Eigenvectors 105
c = det(A) , (4.23)

$$
0
$$

$$
c = ( 1)n−1tr(A) .
$$ ((4.24))

$$
n−1
$$

−
The characteristic polynomial (4.22a) will allow us to compute eigen-
valuesandeigenvectors,coveredinthenextsection.

4.2 Eigenvalues and Eigenvectors

Wewillnowgettoknowanewwaytocharacterizeamatrixanditsassoci-
ated linear mapping. Recall from Section 2.7.1 that every linear mapping
has a unique transformation matrix given an ordered basis. We can in-
terpret linear mappings and their associated transformation matrices by
performing an “eigen” analysis. As we will see, the eigenvalues of a lin- Eigen isa German
ear mapping will tell us how a special set of vectors, the eigenvectors, is wordmeaning

“characteristic”,

transformedbythelinearmapping.

“self”,or“own”.

**Definition (Definition 4):**
Definition 4.6. Let A Rn×n be a square matrix. Then λ R is an

∈ ∈
eigenvalue of A and x Rn 0 isthecorresponding eigenvector of A if eigenvalue
∈ \{}

Ax = λx . (4.25)
Wecall(4.25)theeigenvalueequation. eigenvalueequation
Remark. Inthelinearalgebraliteratureandsoftware,itisoftenaconven-
tion that eigenvalues are sorted in descending order, so that the largest
eigenvalue and associated eigenvector are called the first eigenvalue and
itsassociatedeigenvector,andthesecondlargestcalledthesecondeigen-
value and its associated eigenvector, and so on. However, textbooks and
publicationsmayhavedifferentornonotionoforderings.Wedonotwant
topresumeanorderinginthisbookifnotstatedexplicitly.
♦
Thefollowingstatementsareequivalent:
λ isaneigenvalueof A Rn×n.
There exists an x Rn∈ 0 with Ax = λx, or equivalently, (A
∈ \{} −
λ I )x = 0 canbesolvednon-trivially,i.e., x = 0.

(cid:54)
rk(A λ I ) < n.

−
det(A λ I ) = 0.

**Definition (Definition 4):**
Definition 4.7 (Collinearity and Codirection). Two vectors that point in

the same direction are called codirected. Two vectors are collinear if they codirected
pointinthesameortheoppositedirection. collinear
Remark (Non-uniqueness of eigenvectors). If x is an eigenvector of A
associated with eigenvalue λ, then for any c R 0 it holds that cx is
∈ \{}
aneigenvectorof A withthesameeigenvaluesince
A(cx) = c Ax = cλx = λ(cx) . (4.26)
Thus,allvectorsthatarecollinearto x arealsoeigenvectorsof A.
♦

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

106 Matrix Decompositions

Theorem4.8. λ R iseigenvalueof A Rn×n ifandonlyif λ isarootof

∈ ∈
thecharacteristicpolynomial p (λ) of A.

algebraic Definition4.9. Letasquarematrix A haveaneigenvalue λi.The algebraic

multiplicity multiplicityofλ isthenumberoftimestherootappearsinthecharacter-

isticpolynomial.

**Definition (Definition 4):**
Definition 4.10 (Eigenspaceand Eigenspectrum). For A Rn×n,theset

∈
ofalleigenvectorsof A associatedwithaneigenvalue λ spansasubspace
eigenspace of Rn,whichiscalledthe eigenspace of A withrespectto λ andisdenoted
eigenspectrum by Eλ. The set of all eigenvalues of A is called the eigenspectrum, or just
spectrum spectrum,of A.
If λ is an eigenvalue of A Rn×n, then the corresponding eigenspace
∈
E is the solution space of the homogeneous system of linear equations

(A λ I)x = 0.Geometrically,theeigenvectorcorrespondingtoanonzero
−
eigenvalue points in a direction that is stretched by the linear mapping.
The eigenvalue is the factor by which it is stretched. If the eigenvalue is
negative,thedirectionofthestretchingisflipped.

**Definition (Example 4):**
Example 4.4 (The Case of the Identity Matrix)

The identity matrix I Rn×n has characteristic polynomial p (λ) =

∈
det(I λ I) = (1 λ)n = 0,whichhasonlyoneeigenvalue λ = 1 thatoc-
curs n−times.Moreover,− Ix = λx = 1x holdsforallvectors x Rn 0 .
∈ \{}
Because of this, the sole eigenspace E of the identity matrix spans n di-

$$
1
$$

mensions,andall n standardbasisvectorsof Rn areeigenvectorsof I.

Useful properties regarding eigenvalues and eigenvectors include the
following:
Amatrix A anditstranspose A(cid:62) possessthesameeigenvalues,butnot
necessarilythesameeigenvectors.
Theeigenspace E isthenullspaceof A λ I since

−
Ax = λx Ax λx = 0 (4.27a)
⇐⇒ −
(A λ I)x = 0 x ker(A λ I). (4.27b)
⇐⇒ − ⇐⇒∈ −
Similar matrices (see Definition 2.22) possess the same eigenvalues.
Therefore,alinearmapping Φ haseigenvaluesthatareindependentof
thechoiceofbasisofitstransformationmatrix.Thismakeseigenvalues,
together with the determinant and the trace, key characteristic param-
etersofalinearmappingastheyareallinvariantunderbasischange.
Symmetric, positive definite matrices always have positive, real eigen-
values.

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

4.2Eigenvaluesand Eigenvectors 107

**Definition (Example 4):**
Example 4.5 (Computing Eigenvalues, Eigenvectors, and
Eigenspaces)

Letusfindtheeigenvaluesandeigenvectorsofthe 2 2 matrix
×
(cid:20) (cid:21)
4 2
A= . (4.28)
1 3

Step 1: Characteristic Polynomial. From our definition of the eigen-

vector x = 0 and eigenvalue λ of A, there will be a vector such that
(cid:54)
Ax = λx,i.e., (A λ I)x = 0.Since x = 0,thisrequiresthatthekernel
− (cid:54)
(null space) of A λ I contains more elements than just 0. This means
−
that A λ I is not invertible and therefore det(A λ I) = 0. Hence, we
− −
needtocomputetherootsofthecharacteristicpolynomial(4.22a)tofind
theeigenvalues.

Step 2: Eigenvalues. Thecharacteristicpolynomialis

p (λ) = det(A λ I) (4.29a)

−
(cid:18)(cid:20) (cid:21) (cid:20) (cid:21)(cid:19) (cid:12) (cid:12)
4 2 λ 0 (cid:12)4 λ 2 (cid:12)
=det =(cid:12)− (cid:12) (4.29b)
1 3 − 0 λ (cid:12) 1 3 λ(cid:12)
−
=(4 λ)(3 λ) 2 1. (4.29c)
− − − ·
Wefactorizethecharacteristicpolynomialandobtain
p(λ) = (4 λ)(3 λ) 2 1 = 10 7λ + λ2 = (2 λ)(5 λ) (4.30)
− − −· − − −
givingtheroots λ = 2 and λ = 5.

$$
1 2
$$

Step 3: Eigenvectors and Eigenspaces. We find the eigenvectors that

correspondtotheseeigenvaluesbylookingatvectors x suchthat
(cid:20) (cid:21)
4 λ 2
− x = 0 . (4.31)
1 3 λ
−
For λ = 5 weobtain
(cid:20) (cid:21)(cid:20) (cid:21) (cid:20) (cid:21)(cid:20) (cid:21)
4 5 2 x 1 2 x
− 1 = − 1 =0. (4.32)
1 3 5 x 1 2 x

$$
2 2
$$

− −
Wesolvethishomogeneoussystemandobtainasolutionspace
(cid:20) (cid:21)
2
E =span[ ]. (4.33)
5 1
Thiseigenspaceisone-dimensionalasitpossessesasinglebasisvector.
Analogously, we find the eigenvector for λ = 2 by solving the homoge-
neoussystemofequations
(cid:20) (cid:21) (cid:20) (cid:21)
4 2 2 2 2
− x = x = 0 . (4.34)
1 3 2 1 1
−

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

108 Matrix Decompositions

(cid:20) (cid:21) (cid:20) (cid:21)
x 1
This means any vector x = 1 , where x = x , such as , is an

$$
x_{2} 2 −1 1
$$

−
eigenvectorwitheigenvalue 2.Thecorrespondingeigenspaceisgivenas
(cid:20) (cid:21)
1
E =span[ ]. (4.35)
2 1
−

The two eigenspaces E and E in Example 4.5 are one-dimensional

$$
5 2
$$

as they are each spanned by a single vector. However, in other cases
we may have multiple identical eigenvalues (see Definition 4.9) and the
eigenspacemayhavemorethanonedimension.

**Definition (Definition 4):**
Definition 4.11. Let λ be an eigenvalue of a square matrix A. Then the

geometric geometric multiplicity of λi is the number of linearly independent eigen-
multiplicity vectors associated with λ . In other words, it is the dimensionality of the

eigenspacespannedbytheeigenvectorsassociatedwith λ .

Remark. A specific eigenvalue’s geometric multiplicity must be at least
one because every eigenvalue has at least one associated eigenvector. An
eigenvalue’s geometric multiplicity cannot exceed its algebraic multiplic-
ity,butitmaybelower.
♦

**Definition (Example 4):**
Example 4.6

(cid:20) (cid:21)
2 1
Thematrix A = hastworepeatedeigenvalues λ = λ = 2 andan
02 1 2
algebraicmultiplicityof 2.Theeigenvaluehas,however,onlyonedistinct
(cid:20) (cid:21)
1
uniteigenvector x = and,thus,geometricmultiplicity 1.
1 0

Graphical Intuition in Two Dimensions
Let us gain some intuition for determinants, eigenvectors, and eigenval-
uesusingdifferentlinearmappings.Figure4.4depictsfivetransformation
matrices A ,...,A andtheirimpactonasquaregridofpoints,centered

$$
1 5
$$

Ingeometry,the attheorigin:
area-preserving (cid:20)1 0(cid:21)
propertiesofthis A = 2 . The direction of the two eigenvectors correspond to the
typeofshearing 1 02
paralleltoanaxisis canonicalbasisvectorsin R2,i.e.,totwocardinalaxes.Theverticalaxis
alsoknownas isextendedbyafactorof 2 (eigenvalue λ = 2),andthehorizontalaxis

$$
Cavalieri’sprinciple 1
$$

is compressed by factor 1 (eigenvalue λ = 1). The mapping is area

$$
ofequalareasfor 2 22
$$

parallelograms(Katz,2004). preserving((cid:20)1 1det((cid:21) A1) = 1 = 2 · 12).
A = 2 corresponds to a shearing mapping , i.e., it shears the
2 01
points along the horizontal axis to the right if they are on the positive

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

4.2Eigenvaluesand Eigenvectors 109

$$
Determinantsand eigenspaces. Overviewoffive \lambda_{1} =2.0 linearmappingsand \lambda_{2} =0.5 theirassociated det(A)=1.0 transformation matrices Ai \in R_{2}\times_{2} projecting 400 color-codedpoints x \in R_{2} (left \lambda_{1} =1.0 column)ontotarget \lambda_{2} =1.0 det(A)=1.0 points Aix (right column).The centralcolumn depictsthefirst eigenvector, stretchedbyits
$$

$$
\lambda_{1} =(0.87-0.5j) associated
$$

$$
\lambda_{2} =(0.87+0.5j) eigenvalue \lambda_{1},and det(A)=1.0 thesecond eigenvector stretchedbyits eigenvalue \lambda_{2}.Each rowdepictsthe effectofoneoffive \lambda_{1} =0.0 transformation \lambda_{2} =2.0 det(A)=0.0 matrices Ai with respecttothe standardbasis.
$$

$$
\lambda_{1} =0.5 \lambda_{2} =1.5 det(A)=0.75
$$

half of the vertical axis, and to the left vice versa. This mapping is area
preserving (det(A ) = 1). The eigenvalue λ = 1 = λ is repeated

$$
2 12
$$

and the eigenvectors are collinear (drawn here for emphasis in two
opposite directions). This indicates that the mapping acts only along
onedirection(thehorizontalaxis).
(cid:20)cos(π) sin(π)(cid:21) (cid:20)√3 1(cid:21)
A = 6 − 6 =1 − Thematrix A rotatesthe
3 sin(π) cos(π) 2 1 √3 3

$$
6 6
$$

points by π rad = 30◦ counter-clockwise and has only complex eigen-

$$
6
$$

values,reflectingthatthemappingisarotation(hence,noeigenvectors
are drawn). A rotation has to be volume preserving, and so the deter-
minantis 1.Formoredetailsonrotations,wereferto Section3.9.
(cid:20) (cid:21)
1 1
A = − represents a mapping in the standard basis that col-
4 11
−
lapsesatwo-dimensionaldomainontoonedimension.Sinceoneeigen-

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

110 Matrix Decompositions
valueis 0,thespaceindirectionofthe(blue)eigenvectorcorresponding
to λ = 0 collapses, while the orthogonal (red) eigenvector stretches

$$
1
$$

spacebyafactor λ = 2.Therefore,theareaoftheimageis 0.

$$
2
$$

(cid:20)1 1(cid:21)
A = 2 is a shear-and-stretch mapping that scales space by 75%

$$
5 1 1 2
$$

since det(A ) = 3. It stretches space along the (blue) eigenvector
| 5| 4
of λ by a factor 1.5 and compresses it along the orthogonal (blue)

$$
2
$$

eigenvectorbyafactor 0.5.

**Definition (Example 4):**
Example 4.7 (Eigenspectrum of a Biological Neural Network)

$$
0 Caenorhabditis 25 elegansneural 50 20 network(Kaiserand Hilgetag,2006). 15
$$

$$
(a)Symmetrizedconnectivitymatrix;(b)Eigenspectrum. xedninoruen_{100150} eulavnegie_{105}
$$

$$
0 200 5 − 250 10 − 0 50 100 150 200 250 0 100 200 neuronindex indexofsortedeigenvalue (a)Connectivitymatrix. (b)Eigenspectrum.
$$

Methods to analyze and learn from network data are an essential com-
ponentofmachinelearningmethods.Thekeytounderstandingnetworks
is the connectivity between network nodes, especially if two nodes are
connected to each other or not. In data science applications, it is often
usefultostudythematrixthatcapturesthisconnectivitydata.
Webuildaconnectivity/adjacencymatrix A R277×277 ofthecomplete
∈
neural network of the worm C.Elegans. Each row/column represents one
of the 277 neurons of this worm’s brain. The connectivity matrix A has
a value of a = 1 if neuron i talks to neuron j through a synapse, and

a = 0 otherwise. The connectivity matrix is not symmetric, which im-

plies that eigenvalues may not be real valued. Therefore, we compute a
symmetrizedversionoftheconnectivitymatrixas A := A + A(cid:62).This

newmatrix A isshownin Figure4.5(a)andhasanonzerovaluea if

sym ij

and only if two neurons are connected (white pixels), irrespective of the
direction of the connection. In Figure 4.5(b), we show the correspond-
ing eigenspectrum of A . The horizontal axis shows the index of the

eigenvalues,sortedindescendingorder.Theverticalaxisshowsthecorre-
spondingeigenvalue.The S-likeshapeofthiseigenspectrumistypicalfor
many biological neural networks. The underlying mechanism responsible
forthisisanareaofactiveneuroscienceresearch.

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

4.2Eigenvaluesand Eigenvectors 111

**Theorem (Theorem 4):**
Theorem 4.12. Theeigenvectors x ,..., x ofamatrix A Rn×n with n

$$
1 n
$$

∈
distincteigenvalues λ ,...,λ arelinearlyindependent.

$$
1 n
$$

This theorem states that eigenvectors of a matrix with n distinct eigen-
valuesformabasisof Rn.

**Definition (Definition 4):**
Definition 4.13. A square matrix A Rn×n is defective if it possesses defective

∈
fewerthan n linearlyindependenteigenvectors.
A non-defective matrix A Rn×n does not necessarily require n dis-
∈
tincteigenvalues,butitdoesrequirethattheeigenvectorsformabasisof
Rn. Looking at the eigenspaces of a defective matrix, it follows that the
sumofthedimensionsoftheeigenspacesislessthan n.Specifically,ade-
fectivematrixhasatleastoneeigenvalueλ withanalgebraicmultiplicity

m > 1 andageometricmultiplicityoflessthan m.
Remark. Adefectivematrixcannothave n distincteigenvalues,asdistinct
eigenvalueshavelinearlyindependenteigenvectors(Theorem4.12).
♦

**Theorem (Theorem 4):**
Theorem 4.14. Given a matrix A Rm×n, we can always obtain a sym-

metric,positivesemidefinitematrix S∈ Rn×n bydefining
∈
S := A(cid:62)A . (4.36)
Remark. If rk(A) = n, then S := A(cid:62)A is symmetric, positive definite.
♦
Understanding why Theorem 4.14 holds is insightful for how we can
use symmetrized matrices: Symmetry requires S = S(cid:62), and by insert-
ing (4.36) we obtain S = A(cid:62)A = A(cid:62)(A(cid:62))(cid:62) = (A(cid:62)A)(cid:62) = S(cid:62). More-
over, positive semidefiniteness (Section 3.2.3) requires that x(cid:62)Sx (cid:62) 0
and inserting (4.36) we obtain x(cid:62)Sx = x(cid:62)A(cid:62)Ax = (x(cid:62)A(cid:62))(Ax) =
(Ax)(cid:62)(Ax) (cid:62) 0, because the dot product computes a sum of squares
(whicharethemselvesnon-negative).

spectraltheorem

**Theorem (Theorem 4):**
Theorem 4.15 (Spectral Theorem). If A Rn×n is symmetric, there ex-

∈
ists an orthonormal basis of the corresponding vector space V consisting of
eigenvectorsof A,andeacheigenvalueisreal.
A direct implication of the spectral theorem is that the eigendecompo-
sition of a symmetric matrix A exists (with real eigenvalues), and that
we can find an ONB of eigenvectors so that A = PDP(cid:62), where D is
diagonalandthecolumnsof P containtheeigenvectors.

**Definition (Example 4):**
Example 4.8

Considerthematrix
 
3 2 2
A = 2 3 2 . (4.37)
2 2 3

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

112 Matrix Decompositions

Thecharacteristicpolynomialof A is
p (λ) = (λ 1)2(λ 7) , (4.38)

−− −
so that we obtain the eigenvalues λ = 1 and λ = 7, where λ is a

$$
1 2 1
$$

repeated eigenvalue. Following our standard procedure for computing
eigenvectors,weobtaintheeigenspaces
   
11 1
− −
E1 = span[ 1 ,  0 ], E7 = span[1] . (4.39)
01 1
(cid:124) (cid:123)(cid:122) (cid:125) (cid:124) (cid:123)(cid:122) (cid:125) (cid:124)(cid:123)(cid:122)(cid:125)

$$
=:x_{1} =:x_{2} =:x_{3}
$$

We see that x is orthogonal to both x and x . However, since x(cid:62)x =

$$
3 12 12
$$

1 = 0, they are not orthogonal. The spectral theorem (Theorem 4.15)
(cid:54)
states that there exists an orthogonal basis, but the one we have is not
orthogonal.However,wecanconstructone.
To construct such a basis, we exploit the fact that x , x are eigenvec-

$$
1 2
$$

torsassociatedwiththesameeigenvalue λ.Therefore,forany α,β R it
∈
holdsthat
A(αx + βx ) = Ax α + Ax β = λ(αx + βx ) , (4.40)

$$
1 2 1 2 1 2
$$

i.e., any linear combination of x and x is also an eigenvector of A as-

$$
1 2
$$

sociatedwith λ.The Gram-Schmidtalgorithm(Section3.8.3)isamethod
foriterativelyconstructinganorthogonal/orthonormalbasisfromasetof
basisvectorsusingsuchlinearcombinations.Therefore,evenif x and x

$$
1 2
$$

are not orthogonal, we can apply the Gram-Schmidt algorithm and find
eigenvectors associated with λ = 1 that are orthogonal to each other

$$
1
$$

(andto x ).Inourexample,wewillobtain

$$
3
$$

   
1 1
− 1−
x(cid:48) =  1 , x(cid:48) =  1 , (4.41)
1 2 2 −
0 2
whichareorthogonaltoeachother,orthogonalto x ,andeigenvectorsof

$$
3
$$

A associatedwith λ = 1.

$$
1
$$

Beforeweconcludeourconsiderationsofeigenvaluesandeigenvectors
itisusefultotiethesematrixcharacteristicstogetherwiththeconceptsof
thedeterminantandthetrace.

**Theorem (Theorem 4):**
Theorem 4.16. The determinant of a matrix A Rn×n is the product of

∈
itseigenvalues,i.e.,

(cid:89)
det(A) = λ , (4.42)

$$
i i=1
$$

where λ are(possiblyrepeated)eigenvaluesof A.

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

4.2Eigenvaluesand Eigenvectors 113

x A interpretationof

$$
2 eigenvalues.The
$$

$$
2 eigenvectorsof A
$$

x v getstretchedbythe

$$
1 1 corresponding eigenvalues.The
$$

**Theorem (Theorem 4):**
Theorem 4.17. The trace of a matrix A Rn×n is the sum of its eigenval- areaoftheunit

∈ squarechangesby
ues,i.e.,

|λ1λ2|,the
n circumference

(cid:88)
tr(A) = λ , (4.43) changesbyafactor

i
i=1 2(|λ1| + |λ2|).

where λ are(possiblyrepeated)eigenvaluesof A.

Let us provide a geometric intuition of these two theorems. Consider
a matrix A R2×2 that possesses two linearly independent eigenvectors
x ,x .Forthisexample,weassume∈ (x ,x ) arean ONBof R2 sothatthey

$$
1 2 1 2
$$

are orthogonal and the area of the square they span is 1; see Figure 4.6.
From Section4.1, weknowthatthedeterminantcomputes thechangeof
area of unit square under the transformation A. In this example, we can
compute the change of area explicitly: Mapping the eigenvectors using
A gives us vectors v = Ax = λ x and v = Ax = λ x , i.e., the

$$
1 1 11 2 2 22
$$

new vectors v are scaled versions of the eigenvectors x , and the scaling

factors are the corresponding eigenvalues λ . v ,v are still orthogonal,

$$
i 1 2
$$

andtheareaoftherectangletheyspanis λ λ .

$$
1 2
$$

| |
Given that x ,x (in our example) are orthonormal, we can directly

$$
1 2
$$

compute the circumference of the unit square as 2(1 + 1). Mapping the
eigenvectorsusing A createsarectanglewhosecircumferenceis 2( λ +

$$
1
$$

| |
λ ).Therefore,thesumoftheabsolutevaluesoftheeigenvaluestellsus

$$
2
$$

| |
how the circumference of the unit square changes under the transforma-
tionmatrix A.

**Definition (Example 4):**
Example 4.9 (Google’s Page Rank – Webpages as Eigenvectors)

Google uses the eigenvector corresponding to the maximal eigenvalue of
a matrix A to determine the rank of a page for search. The idea for the
Page Rank algorithm, developed at Stanford University by Larry Page and
Sergey Brinin1996,wasthattheimportanceofanywebpagecanbeap-
proximated by the importance of pages that link to it. For this, they write
down all web sites as a huge directed graph that shows which page links
to which. Page Rank computes the weight (importance) x (cid:62) 0 of a web

site a by counting the number of pages pointing to a . Moreover, Page R-

anktakesintoaccounttheimportanceofthewebsitesthatlinkto a .The

navigationbehaviorofauseristhenmodeledbyatransitionmatrix A of
thisgraphthattellsuswithwhat(click)probabilitysomebodywillendup

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

114 Matrix Decompositions

on a different web site. The matrix A has the property that for any ini-
tialrank/importancevector x ofawebsitethesequence x, Ax, A2x,...
Page Rank converges to a vector x∗. This vector is called the Page Rank and satisfies
Ax∗ = x∗, i.e., it is an eigenvector (with corresponding eigenvalue 1) of
A.Afternormalizing x∗,suchthat x∗ = 1,wecaninterprettheentries
(cid:107) (cid:107)
as probabilities. More details and different perspectives on Page Rank can
befoundintheoriginaltechnicalreport(Pageetal.,1999).

4.3 Cholesky Decomposition

There are many ways to factorize special types of matrices that we en-
counter often in machine learning. In the positive real numbers, we have
the square-root operation that gives us a decomposition of the number
into identical components, e.g., 9 = 3 3. For matrices, we need to be
·
careful that we compute a square-root-like operation on positive quanti-
ties. For symmetric, positive definite matrices (see Section 3.2.3), we can
Cholesky choosefromanumberofsquare-rootequivalentoperations.The Cholesky
decomposition decomposition/Choleskyfactorization providesasquare-rootequivalentop-
Cholesky erationonsymmetric,positivedefinitematricesthatisusefulinpractice.

**Theorem (Theorem 4):**
Theorem 4.18 (Cholesky Decomposition). A symmetric, positive definite

matrix A can be factorized into a product A = LL(cid:62), where L is a lower-
triangularmatrixwithpositivediagonalelements:
   
a a l 0l l

$$
11 1n 11 11 n_{1}
$$

··· ··· ···
 ... ... ... = ... ... ...  ... ... ...  . (4.44)
a a l l 0 l

$$
n_{1} nn n_{1} nn nn
$$

··· ··· ···
Choleskyfactor L iscalledthe Choleskyfactorof A,and L isunique.

**Definition (Example 4):**
Example 4.10 (Cholesky Factorization)

Consider a symmetric, positive definite matrix A R3×3. We are inter-
estedinfindingits Choleskyfactorization A = LL(cid:62)∈,i.e.,
    
a a a l 0 0 l l l

$$
11 21 31 11 11 21 31
$$

A = a21 a22 a32 = LL(cid:62) = l21 l22 0  0 l22 l32 . (4.45)
a a a l l l 0 0 l

$$
31 32 33 31 32 33 33
$$

Multiplyingouttheright-handsideyields
 l2 l l l l 

$$
11 2111 3111
$$

$$
A = l_{21}l_{11} l_{212} + l_{222} l_{31}l_{21} + l_{32}l_{22} . l l l l +l l l_{2} +l_{2} +l_{2}
$$ ((4.46))

$$
3111 3121 3222 31 32 33
$$

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

4.4Eigendecompositionand Diagonalization 115

Comparing the left-hand side of (4.45) and the right-hand side of (4.46)
showsthatthereisasimplepatterninthediagonalelementsl :

(cid:113) (cid:113)
l =√a , l = a l2 , l = a (l2 +l2). (4.47)

$$
11 11 22 22−21 33 33−31 32
$$

Similarly for the elements below the diagonal (l , where i > j), there is

alsoarepeatingpattern:
1 1 1
l = a , l = a , l = (a l l ). (4.48)

$$
21 l 21 31 l 31 32 l 32−3121 11 11 22
$$

Thus,weconstructedthe Choleskydecompositionforanysymmetric,pos-
itive definite 3 3 matrix. The key realization is that we can backward
×
calculate what the components l for the L should be, given the values

a for A andpreviouslycomputedvaluesof l .

ij ij

The Cholesky decomposition is an important tool for the numerical
computationsunderlyingmachinelearning.Here,symmetricpositivedef-
inite matrices require frequent manipulation, e.g., the covariance matrix
ofamultivariate Gaussianvariable(see Section6.5)issymmetric,positive
definite.The Choleskyfactorizationofthiscovariancematrixallowsusto
generatesamplesfroma Gaussiandistribution.Italsoallowsustoperform
a linear transformation of random variables, which is heavily exploited
when computing gradients in deep stochastic models, such as the varia-
tional auto-encoder (Jimenez Rezende et al., 2014; Kingma and Welling,
2014). The Cholesky decomposition also allows us to compute determi-
nants very efficiently. Given the Cholesky decomposition A = LL(cid:62), we
know that det(A) = det(L)det(L(cid:62)) = det(L)2. Since L is a triangular
matrix, the determinant is simply the product of its diagonal entries so
that det(A) = (cid:81) l2. Thus, many numerical software packages use the

i ii

Choleskydecompositiontomakecomputationsmoreefficient.

4.4 Eigendecomposition and Diagonalization

A diagonal matrix is a matrix that has value zero on all off-diagonal ele- diagonalmatrix
ments,i.e.,theyareoftheform
 
c 0

$$
1
$$

···
D =  ... ... ...  . (4.49)
0 c

···
They allow fast computation of determinants, powers, and inverses. The
determinant is the product of its diagonal entries, a matrix power Dk is
given by each diagonal element raised to the power k, and the inverse

D−1 isthereciprocalofitsdiagonalelementsifallofthemarenonzero.

Inthissection,wewilldiscusshowtotransformmatricesintodiagonal

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

116 Matrix Decompositions
form. This is an important application of the basis change we discussed in
Section 2.7.2 and eigenvalues from Section 4.2.
Recall that two matrices A, D are similar (Definition 2.22) if there ex￾
ists an invertible matrix P, such that D = P−1AP. More specifically, we
will look at matrices A that are similar to diagonal matrices D that con￾
tain the eigenvalues of A on the diagonal.

diagonalizable Definition 4.19 (Diagonalizable). A matrix A ∈ Rn×n is diagonalizable

$$
if it is similar to a diagonal matrix, i.e., if there exists an invertible matrix P \in Rn\timesn such that D = P−1AP. In the following, we will see that diagonalizing a matrix A \in Rn\timesn is a way of expressing the same linear mapping but in another basis (see Section 2.6.1), which will turn out to be a basis that consists of the eigen￾ vectors of A. Let A \in Rn\timesn let \lambda_{1}, \lambdan be a set of scalars, and let p_{1} pn be a , . . . , , . . . , set of vectors in Rn We define P := [p_{1} pn] and let D \in Rn\timesn be a . , . . . , diagonal matrix with diagonal entries \lambda_{1}, \lambdan. Then we can show that . . . , AP PD = if and only if \lambda_{1}, \lambdan are the eigenvalues of A and p_{1} pn are cor￾ . . . , , . . . , responding eigenvectors of A. We can see that this statement holds because AP = A[p_{1} , . . . , pn] = [Ap_{1} , . . . , Apn] , \lambda_{1} 0  PD = [p_{1} , . . . , pn]  . . .  = [\lambda_{1}p_{1} , . . . , \lambdanpn] . 0 \lambdan Thus, implies that Ap_{1}\lambda_{1}p_{1} =
$$ ((4.50))

$$
. . . Apn\lambdanpn = . Therefore, the columns of P must be eigenvectors of A. Our definition of diagonalization requires that P \in Rn\timesn is invertible, i.e., P has full rank (Theorem 4.3). This requires us to have n linearly independent eigenvectors p_{1} pn i.e., the pi form a basis of Rn , . . . , , .
$$ ((4.54))

**Theorem (Theorem 4):**
Theorem 4.20 (Eigendecomposition). A square matrix A ∈ Rn×n can be

$$
factored into A PDP−1 = , where P \in Rn\timesn and D is a diagonal matrix whose diagonal entries are the eigenvalues of A, if and only if the eigenvectors of Aform a basis of Rn .
$$ ((4.55))

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

4.4Eigendecompositionand Diagonalization 117

Figure4.7 Intuition

2 eigendecomposition

λ p λ p

p1 22 11 assequential
A
transformations.
Top-leftto
bottom-left: P−1
performsabasis
P −1 P
change(heredrawn
in R2 anddepicted

e2 asarotation-like
λe operation),mapping

2 2
D theeigenvectors
e1 λe intothestandard

11 basis.Bottom-leftto
bottom-right: D
performsascaling
alongtheremapped

Theorem4.20impliesthatonlynon-defectivematricescanbediagonal- orthogonal
izedandthatthecolumnsof P arethe n eigenvectorsof A.Forsymmetric eigenvectors,

depictedherebya

matriceswecanobtainevenstrongeroutcomesfortheeigenvaluedecom-

stretchedtoan
ellipse.Bottom-right

Theorem4.21. Asymmetricmatrix S Rn×n canalwaysbediagonalized.

totop-right: P

**Theorem (Theorem 4):**
Theorem 4.21 follows directly from the spectral theorem 4.15. More- change(depictedas
over,thespectraltheoremstatesthatwecanfindan ONBofeigenvectors areverserotation)
of Rn.Thismakes P anorthogonalmatrixsothat D = P (cid:62)AP . andrestoresthe

originalcoordinate

Remark.The Jordannormalformofamatrixoffersadecompositionthat frame.
works for defective matrices (Lang, 1987) but is beyond the scope of this
book.
♦

Geometric Intuition for the Eigendecomposition

We can interpret the eigendecomposition of a matrix as follows (see also
Figure4.7):Let A bethetransformationmatrixofalinearmappingwith
respecttothestandardbasis. P −1 performsabasischangefromthestan-
dardbasisintotheeigenbasis.Thisidentifiestheeigenvectorsp (redand

orangearrowsin Figure4.7)ontothestandardbasisvectors e .Then,the

diagonal D scales the vectors along these axes by the eigenvalues λ . Fi-

nally, P transformsthesescaledvectorsbackintothestandard/canonical
coordinatesyielding λ p .

**Definition (Example 4):**
Example 4.11 (Eigendecomposition)

(cid:20) (cid:21)
2 1
Letuscomputetheeigendecompositionof A = .
1 2

Step 1: Compute eigenvalues and eigenvectors. The characteristic

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

118 Matrix Decompositions

polynomialof A is
(cid:18)(cid:20) (cid:21)(cid:19)
2 λ 1
det(A λ I) = det − (4.56a)
− 1 2 λ
−
= (2 λ)2 1 = λ2 4λ +3 = (λ 3)(λ 1) . (4.56b)
− − − − −
Therefore, the eigenvalues of A are λ = 1 and λ = 3 (the roots of the

$$
1 2
$$

characteristic polynomial), and the associated (normalized) eigenvectors
areobtainedvia
(cid:20) (cid:21) (cid:20) (cid:21)
2 1 2 1
p =1p , p =3p . (4.57)
1 2 1 1 1 2 2 2
Thisyields
(cid:20) (cid:21) (cid:20)(cid:21)
1 1 1 1
p= ,p= . (4.58)
1 √2 1 2 √2 1
−

Step 2: Check for existence. The eigenvectors p ,p form a basis of

$$
1 2
$$

R2.Therefore, A canbediagonalized.

Step 3: Construct the matrix P to diagonalize A. We collect the

eigenvectorsof A in P sothat
(cid:20) (cid:21)
1 1 1
P = [p , p ] = . (4.59)
1 2 √2 1 1
−
Wethenobtain
(cid:20) (cid:21)
1 0
P −1AP = = D . (4.60)
0 3
Equivalently,weget(exploitingthat P −1 = P (cid:62) sincetheeigenvectors p

$$
1
$$

andp inthisexampleforman ONB)

$$
2
$$

(cid:20) (cid:21) (cid:20) (cid:21)(cid:20) (cid:21) (cid:20) (cid:21)
2 1 1 1 1 1 0 1 1 1
= −. (4.61)
1 2 √2 1 1 0 3 √2 1 1
−
(cid:124) (cid:123)(cid:122) (cid:125) (cid:124) (cid:123)(cid:122) (cid:125)(cid:124) (cid:123)(cid:122) (cid:125)(cid:124) (cid:123)(cid:122) (cid:125)

A P D P(cid:62)

Diagonal matrices D can efficiently be raised to a power. Therefore,
we can find a matrix power for a matrix A Rn×n via the eigenvalue
∈
decomposition(ifitexists)sothat
Ak = (PDP −1)k = PDk P −1 . (4.62)
Computing Dk isefficientbecauseweapplythisoperationindividually
toanydiagonalelement.
Assumethattheeigendecomposition A = PDP −1 exists.Then,
det(A) = det(PDP −1) = det(P )det(D)det(P −1) (4.63a)

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

4.5Singular Value Decomposition 119
(cid:89)
= det(D) = d (4.63b)

allowsforanefficientcomputationofthedeterminantof A.

The eigenvalue decomposition requires square matrices. It would be
useful to perform a decomposition on general matrices. In the next sec-
tion, we introduce a more general matrix decomposition technique, the
singularvaluedecomposition.

4.5 Singular Value Decomposition

The singular value decomposition (SVD) of a matrix is a central matrix
decomposition method in linear algebra. It has been referred to as the
“fundamentaltheoremoflinearalgebra”(Strang,1993)becauseitcanbe
applied to all matrices, not only to square matrices, and it always exists.
Moreover, as we will explore in the following, the SVD of a matrix A,
which represents a linear mapping Φ : V W, quantifies the change
→
between the underlying geometry of these two vector spaces. We recom-
mend the work by Kalman (1996) and Roy and Banerjee (2014) for a
deeperoverviewofthemathematicsofthe SVD.

Theorem4.22 (SVDTheorem). Let Am×n bearectangularmatrixofrank

r [0, min(m,n)].The SVDof A isadecompositionoftheform SVD
∈

singularvalue nmn decomposition n

m A = m U m Σ V(cid:62) n
(4.64)
withanorthogonalmatrix U Rm×m withcolumnvectors u , i = 1,...,m,

andanorthogonalmatrix V ∈ Rn×n withcolumnvectors v , j = 1,...,n.

Moreover, Σ isan m n matrixwith∈ Σ = σ (cid:62) 0 and Σ = 0, i = j.

iii ij

× (cid:54)
Thediagonalentries σi, i = 1,...,r,of Σ arecalledthe singularvalues, singularvalues
ui are called the left-singular vectors, and vj are called the right-singular left-singularvectors
vectors. By convention, the singular values are ordered, i.e., σ1 (cid:62) σ2 (cid:62) right-singular
σ (cid:62)0. vectors

The singular value matrix Σ is unique, but it requires some attention. singularvalue
Observethatthe Σ Rm×n isrectangular.Inparticular, Σ isofthesame matrix
∈
size as A. This means that Σ has a diagonal submatrix that contains the
singularvaluesandneedsadditionalzeropadding.Specifically,if m > n,
thenthematrix Σ hasdiagonalstructureuptorow n andthenconsistsof

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

120 Matrix Decompositions

Figure4.8 Intuition

behindthe SVDofa

matrix A ∈ R3×2 2

assequential V σu

1 A 22
transformations.
Top-leftto

bottom-left: V(cid:62) σ u

1 1
performsabasis
changein R2. V (cid:62) U
Bottom-leftto
bottom-right: Σ

scalesandmaps e2

from R2 to R3.The σ2e2
Σ
ellipseinthe

bottom-rightlivesin e1 σ1e1

R3.Thethird
dimensionis
orthogonaltothe

surfaceofthe 0(cid:62) rowvectorsfrom n +1 to m belowsothat

ellipticaldisk.

 
Bottom-rightto σ 0 0

$$
1
$$

top-right:U  ... 
performsabasis 0 0
changewithin R3. Σ =  0 0 σn . (4.65)
0 ... 0
 
 .. .. 
 . . 
0 ... 0
If m < n, the matrix Σ has a diagonal structure up to column m and
columnsthatconsistof 0 from m +1 to n:
 
σ 0 0 0 ... 0

$$
1
$$

Σ=0 ... 0 0 0. (4.66)
0 0 σ 0 ... 0

Remark. The SVDexistsforanymatrix A Rm×n.
∈ ♦

4.5.1 Geometric Intuitions for the SVD

The SVD offers geometric intuitions to describe a transformation matrix
A. In the following, we will discuss the SVD as sequential linear trans-
formations performed on the bases. In Example 4.12, we will then apply
transformationmatricesofthe SVDtoasetofvectorsin R2,whichallows
ustovisualizetheeffectofeachtransformationmoreclearly.
The SVD of a matrix can be interpreted as a decomposition of a corre-
sponding linear mapping (recall Section 2.7.1) Φ : Rn Rm into three
→
operations; see Figure 4.8. The SVD intuition follows superficially a simi-
larstructuretooureigendecompositionintuition,see Figure4.7:Broadly
speaking, the SVD performs a basis change via V (cid:62) followed by a scal-
ing and augmentation (or reduction) in dimensionality via the singular

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

4.5Singular Value Decomposition 121
valuematrix Σ.Finally,itperformsasecondbasischangevia U.The SVD
entails a number of important details and caveats, which is why we will
reviewourintuitioninmoredetail. Itisusefultorevise
Assume we are given a transformation matrix of a linear mapping Φ : basischanges
Rn Rm with respect to the standard bases B and C of Rn and Rm, (Section2.7.2),
respectively.Moreover,assumeasecondbasis→ B˜ of Rn and C˜ of Rm.Then orthogonalmatrices

(Definition3.8)and
orthonormalbases

1. Thematrix V performsabasischangeinthedomain Rn from B˜ (rep-

(Section3.5).

resentedbytheredandorangevectorsv andv inthetop-leftof Fig-

$$
1 2
$$

ure 4.8) to the standard basis B. V (cid:62) = V −1 performs a basis change
from B to B˜. The red and orange vectors are now aligned with the
canonicalbasisinthebottom-leftof Figure4.8.
2. Having changed the coordinate system to B˜, Σ scales the new coordi-
nates by the singular values σ (and adds or deletes dimensions), i.e.,

Σ is the transformation matrix of Φ with respect to B˜ and C˜, rep-
resented by the red and orange vectors being stretched and lying in
the e -e plane, which is now embedded in a third dimension in the

$$
1 2
$$

bottom-rightof Figure4.8.
3. U performsabasischangeinthecodomain Rm from C˜ intothecanoni-
calbasisof Rm,representedbyarotationoftheredandorangevectors
outofthe e -e plane.Thisisshowninthetop-rightof Figure4.8.

$$
1 2
$$

The SVD expresses a change of basis in both the domain and codomain.
This is in contrast with the eigendecomposition that operates within the
same vector space, where the same basis change is applied and then un-
done. What makes the SVD special is that these two different bases are
simultaneouslylinkedbythesingularvaluematrix Σ.

**Definition (Example 4):**
Example 4.12 (Vectors and the SVD)

Consideramappingofasquaregridofvectors R2 thatfitinaboxof
X ∈
size 2 2 centered at the origin. Using the standard basis, we map these
×
vectorsusing
 
1 0.8
A = 0 −1  = UΣV (cid:62) (4.67a)
1 0
  
0.79 0 0.62 1.62 0 (cid:20) (cid:21)
− − 0.78 0.62
= 0.38 0.78 0.49 0 1.0 − . (4.67b)
− − 0.62 0.78
0.48 0.62 0.62 0 0 − −
− −
We start with a set of vectors (colored dots; see top-left panel of Fig-
ure 4.9) arranged in a grid. We Xthen apply V (cid:62) R2×2, which rotates .
∈ X
The rotated vectors are shown in the bottom-left panel of Figure 4.9. We
nowmapthesevectorsusingthesingularvaluematrix Σ tothecodomain
R3 (see the bottom-right panel in Figure 4.9). Note that all vectors lie in

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

122 Matrix Decompositions

the x -x plane.Thethirdcoordinateisalways 0.Thevectorsinthe x -x

$$
1 2 1 2
$$

planehavebeenstretchedbythesingularvalues.
The direct mapping of the vectors by A to the codomain R3 equals
the transformation of by UΣV (cid:62), where X U performs a rotation within
the codomain R3 so that X the mapped vectors are no longer restricted to
the x -x plane; they still are on a plane as shown in the top-right panel

$$
1 2
$$

of Figure4.9.

Figure4.9 SVDand

1.5
mappingofvectors
(representedby
1.0
discs).Thepanels 1.0
followthesame
0.5 0.5
anti-clockwise

structureof 0.0x3

Figure4.8. x2 0.0
-0.5
0.5
− -1.01.5
−1.0 0.5
-1.5
−1.−51.5 −1.0 −0.5 0x.10 0.5 1.0 1.5 -0.5x1 0.5 1.5 -0.5 x2
-1.5
1.5

0 x3

x2 0.0

0.5
−
1.5
1.0
− 0.5
-1.5
-0.5 -0.5x2
−1.−51.5 −1.0 −0.5 0x.10 0.5 1.0 1.5 x1 0.5 1.5 -1.5

4.5.2 Construction of the SVD

We will next discuss why the SVD exists and show how to compute it
in detail. The SVD of a general matrix shares some similarities with the
eigendecompositionofasquarematrix.
Remark. Comparetheeigendecompositionofan SPDmatrix
S = S(cid:62) = PDP (cid:62) (4.68)

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

4.5Singular Value Decomposition 123
withthecorresponding SVD
S = UΣV (cid:62) . (4.69)
Ifweset
U = P = V , D = Σ, (4.70)
weseethatthe SVDof SPDmatricesistheireigendecomposition.
♦
In the following, we will explore why Theorem 4.22 holds and how
the SVD is constructed. Computing the SVD of A Rm×n is equivalent
∈
to finding two sets of orthonormal bases U = (u ,...,u ) and V =

$$
1 m
$$

(v ,..., v ) of the codomain Rm and the domain Rn, respectively. From

$$
1 n
$$

theseorderedbases,wewillconstructthematrices U and V .
Our plan is to start with constructing the orthonormal set of right-
singular vectors v ,..., v Rn. We then construct the orthonormal set

$$
1 n
$$

ofleft-singularvectors u ,...,∈ u Rm.Thereafter,wewilllinkthetwo

$$
1 m
$$

∈
and require that the orthogonality of the v is preserved under the trans-

formation of A. This is important because we know that the images Av

form a set of orthogonal vectors. We will then normalize these images by
scalarfactors,whichwillturnouttobethesingularvalues.
Let us begin with constructing the right-singular vectors. The spectral
theorem (Theorem 4.15) tells us that a symmetric matrix possesses an
ONB of eigenvectors, which also means it can be diagonalized. More-
over, from Theorem 4.14 we can always construct a symmetric, positive
semidefinite matrix A(cid:62)A Rn×n from any rectangular matrix A
Rm×n.Thus,wecanalwaysdiagonalize∈ A(cid:62)A andobtain ∈
 
λ 0

$$
1
$$

···
A(cid:62)A = PDP (cid:62) = P  ... ... ...  P (cid:62) , (4.71)
0 λ

···
where P is an orthogonal matrix, which is composed of the orthonormal
eigenbasis. The λ (cid:62) 0 are the eigenvalues of A(cid:62)A. Let us assume the

SVDof A existsandinject(4.64)into(4.71).Thisyields
A(cid:62)A = (UΣV (cid:62))(cid:62)(UΣV (cid:62)) = V Σ(cid:62)U(cid:62)UΣV (cid:62) , (4.72)
where U, V are orthogonal matrices. Therefore, with U(cid:62)U = I we ob-
tain
σ2 0 0

$$
1
$$

A(cid:62)A = V Σ(cid:62)ΣV (cid:62) = V  0 ... 0  V (cid:62) . (4.73)
0 0 σ2

Comparingnow(4.71)and(4.73),weidentify
V (cid:62) = P (cid:62) , (4.74)
σ2 = λ . (4.75)

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

124 Matrix Decompositions
Therefore,theeigenvectorsof A(cid:62)A thatcompose P aretheright-singular
vectors V of A (see (4.74)). The eigenvalues of A(cid:62)A are the squared
singularvaluesof Σ (see(4.75)).
To obtain the left-singular vectors U, we follow a similar procedure.
We start by computing the SVD of the symmetric matrix AA(cid:62) Rm×m

(insteadoftheprevious A(cid:62)A Rn×n).The SVDof A yields ∈

∈
AA(cid:62) = (UΣV (cid:62))(UΣV (cid:62))(cid:62) = UΣV (cid:62)V Σ(cid:62)U(cid:62) (4.76a)
σ2 0 0

$$
1
$$

= U  0 ... 0  U(cid:62) . (4.76b)
0 0 σ2

The spectral theorem tells us that AA(cid:62) = SDS(cid:62) can be diagonalized
and we can find an ONB of eigenvectors of AA(cid:62), which are collected in
S. The orthonormal eigenvectors of AA(cid:62) are the left-singular vectors U
andformanorthonormalbasissetinthecodomainofthe SVD.
This leaves the question of the structure of the matrix Σ. Since AA(cid:62)
and A(cid:62)A havethesamenonzeroeigenvalues(seepage106)thenonzero
entriesofthe Σ matricesinthe SVDforbothcaseshavetobethesame.
Thelaststepistolinkupallthepartswetoucheduponsofar.Wehave
an orthonormal set of right-singular vectors in V . To finish the construc-
tion of the SVD, we connect them with the orthonormal vectors U. To
reach this goal, we use the fact the images of the v under A have to be

orthogonal, too. We can show this by using the results from Section 3.4.
We require that the inner product between Av and Av must be 0 for

i = j.Foranytwoorthogonaleigenvectors v , v , i = j,itholdsthat

(cid:54) (cid:54)
(Av )(cid:62)(Av ) = v(cid:62)(A(cid:62)A)v = v(cid:62)(λ v ) = λ v(cid:62)v = 0 . (4.77)

ijiji jj jij

For the case m (cid:62) r, it holds that Av ,...,Av is a basis of an r-

$$
1 r
$$

dimensionalsubspaceof Rm. { }
To complete the SVD construction, we need left-singular vectors that
are orthonormal: We normalize the images of the right-singular vectors
Av andobtain

Av 1 1
u:= i = Av= Av, (4.78)

i Av √λ iσi (cid:107)i(cid:107) ii

where the last equality was obtained from (4.75) and (4.76b), showing
usthattheeigenvaluesof AA(cid:62) aresuchthat σ2 = λ .

Therefore, the eigenvectors of A(cid:62)A, which we know are the right-
singularvectors v ,andtheirnormalizedimagesunder A,theleft-singular

vectors u ,formtwoself-consistent ONBsthatareconnectedthroughthe

singularvaluematrix Σ.
singularvalue Letusrearrange(4.78)toobtainthesingularvalueequation

Av = σ u , i = 1,...,r. (4.79)

i ii

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

4.5Singular Value Decomposition 125
This equation closely resembles the eigenvalue equation (4.25), but the
vectorsontheleft-andtheright-handsidesarenotthesame.
For n > m, (4.79) holds only for i (cid:54) m and (4.79) says nothing about
the u for i > m. However, we know by construction that they are or-

thonormal.Conversely,for m > n,(4.79)holdsonlyfor i (cid:54) n.For i > n,
wehave Av = 0 andwestillknowthatthe v formanorthonormalset.

This means that the SVD also supplies an orthonormal basis of the kernel
(nullspace)of A,thesetofvectors x with Ax = 0 (see Section2.7.3).
Moreover, concatenating the v as the columns of V and the u as the

columnsof U yields
AV = UΣ , (4.80)
where Σ hasthesamedimensionsas A andadiagonalstructureforrows
1,...,r. Hence, right-multiplying with V (cid:62) yields A = UΣV (cid:62), which is
the SVDof A.

**Definition (Example 4):**
Example 4.13 (Computing the SVD)

Letusfindthesingularvaluedecompositionof
(cid:20) (cid:21)
1 0 1
A= . (4.81)
2 1 0
−
The SVDrequiresustocomputetheright-singularvectors v ,thesingular

values σ ,andtheleft-singularvectors u .

Step 1: Right-singular vectors as the eigenbasis of A(cid:62)A.

Westartbycomputing
   
1 2(cid:20) (cid:21) 5 21
A(cid:62)A=0 −1 1 0 1 = 2 −1 0. (4.82)
2 1 0 −
1 0 − 1 0 1
We compute the singular values and right-singular vectors v through

theeigenvaluedecompositionof A(cid:62)A,whichisgivenas
   

$$
\sqrt_{5} 0 \sqrt−1 6 0 0 \sqrt_{5} \sqrt−2 \sqrt_{1} 30 6 303030 A(cid:62)A = \sqrt−2 \sqrt_{1} \sqrt−2 0 1 0  0 \sqrt_{1} \sqrt_{2}  = PDP (cid:62) , 30 5 6  5 5 \sqrt_{1} \sqrt_{2} \sqrt_{1} 0 0 0 \sqrt−1 \sqrt−2 \sqrt_{1} 30 5 6 6 6 6
$$

(4.83)
andweobtaintheright-singularvectorsasthecolumnsof P sothat
 

$$
\sqrt_{5} 0 \sqrt−1 30 6 V = P = \sqrt−2 \sqrt_{1} \sqrt−2 . 30 5 6 \sqrt_{1} \sqrt_{2} \sqrt_{1} 30 5 6
$$ ((4.84))

Step 2: Singular-value matrix.

As the singular values σ are the square roots of the eigenvalues of

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

126 Matrix Decompositions

A(cid:62)A we obtain them straight from D. Since rk(A) = 2, there are only
two nonzero singular values: σ = √6 and σ = 1. The singular value

$$
1 2
$$

matrixmustbethesamesizeas A,andweobtain
(cid:20) (cid:21)
√6 0 0
Σ= . (4.85)
0 1 0

Step 3: Left-singular vectors as the normalized image of the right-
singular vectors.

We find the left-singular vectors by computing the image of the right-
singularvectorsunder A andnormalizingthembydividingthembytheir
correspondingsingularvalue.Weobtain
 
√5 (cid:34) (cid:35)
1 1 (cid:20)1 0 1(cid:21) 30 √1
u= Av = √−2= 5 , (4.86)
1 σ 1 √6 2 1 030 √2

$$
1 − \sqrt_{1} −5 30
$$

0 (cid:34) (cid:35)
1 1(cid:20)1 0 1(cid:21) √2
u2 = σ Av2 = 1 2 1 0 √15 = √15 , (4.87)

$$
2 − \sqrt_{2} 5 5
$$

(cid:20) (cid:21)
1 1 2
U = [u ,u ] = . (4.88)
1 2 √5 2 1
−
Notethatonacomputertheapproachillustratedherehaspoornumerical
behavior,andthe SVDof A isnormallycomputedwithoutresortingtothe
eigenvaluedecompositionof A(cid:62)A.

4.5.3 Eigenvalue Decomposition vs. Singular Value Decomposition

Let us consider the eigendecomposition A = PDP −1 and the SVD A =
UΣV (cid:62) andreviewthecoreelementsofthepastsections.
The SVDalwaysexistsforanymatrix Rm×n.Theeigendecompositionis
only defined for square matrices Rn×n and only exists if we can find a
basisofeigenvectorsof Rn.
The vectors in the eigendecomposition matrix P are not necessarily
orthogonal,i.e.,thechangeofbasisisnotasimplerotationandscaling.
Ontheotherhand,thevectorsinthematrices U and V inthe SVDare
orthonormal,sotheydorepresentrotations.
Both the eigendecomposition and the SVD are compositions of three
linearmappings:
1. Changeofbasisinthedomain
2. Independentscalingofeachnewbasisvectorandmappingfromdo-
maintocodomain
3. Changeofbasisinthecodomain

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

4.5Singular Value Decomposition 127

a Figure4.10Movie

xirtardna ratingsofthreepeopleforfour il AeBhC moviesandits SVD

| 0.6710 | col_1 |
| --- | --- |
| −
0.7197 |  |
|  | 0.7705 |
|  | −
0.6030 |


| 9.6438 | col_1 |
| --- | --- |
|  | 6.3639 |


| 0.7367 | 0.6515 | col_2 |
| --- | --- | --- |
|  |  | −
0.9807 |


A key difference between the eigendecomposition and the SVD is that
in the SVD, domain and codomain can be vector spaces of different
dimensions.
In the SVD, the left- and right-singular vector matrices U and V are
generally not inverse of each other (they perform basis changes in dif-
ferent vector spaces). In the eigendecomposition, the basis change ma-
trices P and P −1 areinversesofeachother.
In the SVD, the entries in the diagonal matrix Σ are all real and non-
negative, which is not generally true for the diagonal matrix in the
eigendecomposition.
The SVD and the eigendecomposition are closely related through their
projections

– Theleft-singularvectorsof A areeigenvectorsof AA(cid:62)
– Theright-singularvectorsof A areeigenvectorsof A(cid:62)A.
– Thenonzerosingularvaluesof A arethesquarerootsofthenonzero

eigenvalues of AA(cid:62) and are equal to the nonzero eigenvalues of
A(cid:62)A.
For symmetric matrices A Rn×n, the eigenvalue decomposition and
∈
the SVD are one and the same, which follows from the spectral theo-
rem4.15.

**Definition (Example 4):**
Example 4.14 (Finding Structure in Movie Ratings and Consumers)

Let us add a practical interpretation of the SVD by analyzing data on
people and their preferred movies. Consider three viewers (Ali, Beatrix,
Chandra) rating four different movies (Star Wars, Blade Runner, Amelie,
Delicatessen).Theirratingsarevaluesbetween 0 (worst)and 5 (best)and
encoded in a data matrix A R4×3 as shown in Figure 4.10. Each row
∈

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

128 Matrix Decompositions

represents a movie and each column a user. Thus, the column vectors of
movie ratings, one for each viewer, are x Ali, x Beatrix, x Chandra.
Factoring A using the SVD offers us a way to capture the relationships
of how people rate movies, and especially if there is a structure linking
which people like which movies. Applying the SVD to our data matrix A
makes a number of assumptions:
1. All viewers rate movies consistently using the same linear mapping.
2. There are no errors or noise in the ratings.
3. We interpret the left-singular vectors ui as stereotypical movies and
the right-singular vectors vj as stereotypical viewers.
We then make the assumption that any viewer’s specific movie preferences
can be expressed as a linear combination of the vj Similarly, any movie’s
.
like-ability can be expressed as a linear combination of the ui Therefore,
.
a vector in the domain of the SVD can be interpreted as a viewer in the
“space” of stereotypical viewers, and a vector in the codomain of the SVD
These two “spaces” correspondingly as a movie in the “space” of stereotypical movies. Let us
are only inspect the SVD of our movie-user matrix. The first left-singular vector u1

has large absolute values for the two science fiction movies and a large

spanned by the

respective viewer first singular value (red shading in Figure 4.10). Thus, this groups a type
and movie data if of users with a specific set of movies (science fiction theme). Similarly, the
the data itself covers first right-singular v1 shows large absolute values for Ali and Beatrix, who

a sufficient diversity

ofviewers and give high ratings to science fiction movies (green shading in Figure 4.10).
movies. This suggests that v1 reflects the notion of a science fiction lover.
Similarly, u2, seems to capture a French art house film theme, and v2
indicates that Chandra is close to an idealized lover of such movies. An
idealized science fiction lover is a purist and only loves science fiction
movies, so a science fiction lover v1 gives a rating of zero to everything
but science fiction themed this logic is implied the diagonal substructure
–
for the singular value matrix Σ. A specific movie is therefore represented
by how it decomposes (linearly) into its stereotypical movies. Likewise, a
person would be represented by how they decompose (via linear combi￾
nation) into movie themes.

It is worth, to briefly discuss SVD terminology and conventions, as there
are different versions used in the literature. The mathematics remains in￾
variant to these differences, but these differences can be confusing.

For convenience in notation and abstraction, we use an SVD notation
where the SVD is described as having two square left- and right-singular
vector matrices, but a non-square singular value matrix. Our defini￾
full SVD tion (4.64) for the SVD is sometimes called thefull SVD.
Some authors define the SVD a bit differently and focus on square sin￾

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

4.6Matrix Approximation 129
gularmatrices.Then,for A Rm×n and m (cid:62) n,
∈
A = U Σ V(cid:62). (4.89)

m×n m×n n×n n×n

Sometimesthisformulationiscalledthe reduced SVD (e.g.,Datta(2010)) reduced SVD
or the SVD (e.g., Press et al. (2007)). This alternative format changes
merely how the matrices are constructed but leaves the mathematical
structure of the SVD unchanged. The convenience of this alternative
formulationisthat Σ isdiagonal,asintheeigenvaluedecomposition.
In Section 4.6, we will learn about matrix approximation techniques
usingthe SVD,whichisalsocalledthetruncated SVD. truncated SVD
It is possible to define the SVD of a rank-r matrix A so that U is an
m r matrix, Σ a diagonal matrix r r, and V an r n matrix.
× ××
This construction is very similar to our definition, and ensures that the
diagonal matrix Σ has only nonzero entries along the diagonal. The
main convenience of this alternative notation is that Σ is diagonal, as
intheeigenvaluedecomposition.
A restriction that the SVD for A only applies to m n matrices with
×
m > n ispracticallyunnecessary.When m < n,the SVDdecomposition
will yield Σ with more zero columns than rows and, consequently, the
singularvalues σ ,...,σ are 0.

$$
m+1 n
$$

The SVD is used in a variety of applications in machine learning from
least-squares problems in curve fitting to solving systems of linear equa-
tions.Theseapplicationsharnessvariousimportantpropertiesofthe SVD,
itsrelationtotherankofamatrix,anditsabilitytoapproximatematrices
of a given rank with lower-rank matrices. Substituting a matrix with its
SVD has often the advantage of making calculation more robust to nu-
merical roundingerrors. As wewill explore inthe next section,the SVD’s
ability to approximate matrices with “simpler” matrices in a principled
manneropensupmachinelearningapplicationsrangingfromdimension-
alityreductionandtopicmodelingtodatacompressionandclustering.

4.6 Matrix Approximation

We considered the SVD as a way to factorize A = UΣV (cid:62) Rm×n into
∈
the product of three matrices, where U Rm×m and V Rn×n are or-
∈ ∈
thogonaland Σ containsthesingularvaluesonitsmaindiagonal.Instead
of doing the full SVD factorization, we will now investigate how the SVD
allowsustorepresentamatrix A asasumofsimpler(low-rank)matrices
A , which lends itself to a matrix approximation scheme that is cheaper

tocomputethanthefull SVD.
Weconstructarank-1 matrix A Rm×n as

∈
A := u v(cid:62) , (4.90)

i ii

whichisformedbytheouterproductofthe ithorthogonalcolumnvector

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

130 Matrix Decompositions

Figure4.11 Image

processingwiththe
SVD.(a)The
originalgrayscale
imageisa
1,432 × 1,910
matrixofvalues
between 0 (black) (a)Originalimage A. (b) A1, σ1 ≈ 228,052. (c) A2, σ2 ≈ 40,647.
and 1 (white).
(b)–(f)Rank-1
matrices
A1,...,A5 and
theircorresponding
singularvalues
σ1,...,σ5.The
grid-likestructureof
eachrank-1 matrix
(d) A3, σ3 ≈ 26,125. (e) A4, σ4 ≈ 20,232. (f) A5, σ5 ≈ 15,436.
isimposedbythe
outer-productofthe
leftand
right-singular

of U and V . Figure 4.11 shows an image of Stonehenge, which can be

represented by a matrix A R1432×1910, and some outer products A , as

∈
definedin(4.90).
Amatrix A Rm×n ofrank r canbewrittenasasumofrank-1matrices
∈
A sothat

(cid:88) (cid:88)
A = σ u v(cid:62) = σ A , (4.91)

$$
iiiii i=1 i=1
$$

where the outer-product matrices A are weighted by the ith singular

value σ . We can see why (4.91) holds: The diagonal structure of the

singular value matrix Σ multiplies only matching left- and right-singular
vectors u v(cid:62) and scales them by the corresponding singular value σ . All

ii i

terms Σ u v(cid:62) vanishfor i = j because Σ isadiagonalmatrix.Anyterms

ij i j (cid:54)

i > r vanishbecausethecorrespondingsingularvaluesare 0.
In (4.90), we introduced rank-1 matrices A . We summed up the r in-

dividual rank-1 matrices to obtain a rank-r matrix A; see (4.91). If the
sum does not run over all matrices A , i = 1,...,r, but only up to an

rank-k intermediatevalue k < r,weobtaina rank-k approximation

approximation
k k

(cid:88) (cid:88)
A(cid:98) (k) := σ u v(cid:62) = σ A (4.92)

$$
iiiii i=1 i=1
$$

of A with rk(A(cid:98)(k)) = k. Figure 4.12 shows low-rank approximations
A(cid:98) (k) of an original image A of Stonehenge. The shape of the rocks be-
comes increasingly visible and clearly recognizable in the rank-5 approx-
imation. While the original image requires 1,432 1,910 = 2,735,120
·
numbers, the rank-5 approximation requires us only to store the five sin-
gularvaluesandthefiveleft-andright-singularvectors(1, 432 and 1, 910-

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

4.6Matrix Approximation 131

Figure4.12 Image

reconstructionwith
the SVD.(a)
Originalimage.
(b)–(f)Image
reconstructionusing
thelow-rank
(a)Originalimage A. (b)Rank-1approximation A(cid:98)(1).(c)Rank-2approximation A(cid:98)(2). approximationof
the SVD,wherethe
rank-k
approximationis
givenby A(cid:98)(k)=
(cid:80)ki=1 σi Ai.

(d)Rank-3approximation A(cid:98)(3).(e)Rank-4approximation A(cid:98)(4).(f)Rank-5approximation A(cid:98)(5).

dimensionaleach)foratotalof 5 (1, 432+1, 910+1) = 16, 715 numbers
·
–justabove 0.6% oftheoriginal.
Tomeasurethedifference(error)between A anditsrank-k approxima-
tion A(cid:98) (k),weneedthenotionofanorm.In Section3.1,wealreadyused
norms on vectors that measure the length of a vector. By analogy we can
alsodefinenormsonmatrices.

Definition4.23(Spectral Normofa Matrix). Forx Rn 0 ,thespectral spectralnorm

∈ \{}
norm ofamatrix A Rm×n isdefinedas
∈
Ax
A :=max(cid:107) (cid:107)2. (4.93)
(cid:107)(cid:107)2 x x
(cid:107) (cid:107)2
We introduce the notation of a subscript in the matrix norm (left-hand
side), similar to the Euclidean norm for vectors (right-hand side), which
hassubscript 2.Thespectralnorm(4.93)determineshowlonganyvector
x canatmostbecomewhenmultipliedby A.

**Theorem (Theorem 4):**
Theorem 4.24. Thespectralnormof A isitslargestsingularvalue σ .

$$
1
$$

Weleavetheproofofthistheoremasanexercise.

Eckart-Young

**Theorem (Theorem 4):**
Theorem 4.25 (Eckart-Young Theorem (Eckart and Young, 1936)). Con- theorem

sidera matrix A Rm×n ofrank r andlet B Rm×n bea matrixofrank
k.Forany k (cid:54) r with∈ A(cid:98) (k) = (cid:80)k σ u v(cid:62) itholdsthat∈

$$
i=1 i i i
$$

A(cid:98)(k)=argmin A B , (4.94)

$$
rk(B)=k (cid:107) − (cid:107)2
$$

(cid:13) (cid:13)
(cid:13)A A(cid:98) (k)(cid:13) = σ . (4.95)
(cid:13) (cid:13) k+1
− 2
The Eckart-Young theorem states explicitly how much error we intro-
duce by approximating A using a rank-k approximation. We can inter-
pret the rank-k approximation obtained with the SVD as a projection of

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

132 Matrix Decompositions
the full-rank matrix A onto a lower-dimensional space of rank-at-most-k
matrices. Of all possible projections, the SVD minimizes the error (with
respecttothespectralnorm)between A andanyrank-k approximation.
Wecanretracesomeofthestepstounderstandwhy(4.95)shouldhold.
We observe that the difference between A A(cid:98) (k) is a matrix containing
−
thesumoftheremainingrank-1 matrices

(cid:88)
A A(cid:98) (k) = σ u v(cid:62) . (4.96)

$$
− iii i=k+1
$$

By Theorem4.24,weimmediatelyobtainσ asthespectralnormofthe

$$
k+1
$$

difference matrix. Let us have a closer look at (4.94). If we assume that
thereisanothermatrix B with rk(B) (cid:54) k,suchthat
(cid:13) (cid:13)
A B <(cid:13)A A(cid:98)(k)(cid:13) , (4.97)
(cid:107) − (cid:107)2 (cid:13) − (cid:13)2
thenthereexistsanatleast(n k)-dimensionalnullspace Z Rn,such
− ⊆
that x Z impliesthat Bx = 0.Thenitfollowsthat
∈
Ax = (A B)x , (4.98)
(cid:107) (cid:107)2 (cid:107) − (cid:107)2
and by using a version of the Cauchy-Schwartz inequality (3.17) that en-
compassesnormsofmatrices,weobtain
Ax (cid:54) A B x <σ x . (4.99)
(cid:107) (cid:107)2 (cid:107) − (cid:107)2(cid:107) (cid:107)2 k+1(cid:107) (cid:107)2
However, there exists a (k + 1)-dimensional subspace where Ax (cid:62)
σ x ,whichisspannedbytheright-singularvectors v ,j (cid:54)(cid:107) k +1(cid:107)2 of

$$
k+1(cid:107) (cid:107)2 j
$$

A.Addingupdimensionsofthesetwospacesyieldsanumbergreaterthan
n,astheremustbeanonzerovectorinbothspaces.Thisisacontradiction
oftherank-nullitytheorem(Theorem2.24)in Section2.7.3.
The Eckart-Young theorem implies that we can use SVD to reduce a
rank-r matrix A to a rank-k matrix A(cid:98) in a principled, optimal (in the
spectralnormsense)manner.Wecaninterprettheapproximationof A by
a rank-k matrix as a form of lossy compression. Therefore, the low-rank
approximationofamatrixappearsinmanymachinelearningapplications,
e.g.,imageprocessing,noisefiltering,andregularizationofill-posedprob-
lems. Furthermore, it plays a key role in dimensionality reduction and
principalcomponentanalysis,aswewillseein Chapter10.

**Definition (Example 4):**
Example 4.15 (Finding Structure in Movie Ratings and Consumers
(continued))

Coming back to our movie-rating example, we can now apply the con-
ceptoflow-rankapproximationstoapproximatetheoriginaldatamatrix.
Recall that our first singular value captures the notion of science fiction
theme in movies and science fiction lovers. Thus, by using only the first

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

4.6Matrix Approximation 133

singularvalueterminarank-1 decompositionofthemovie-ratingmatrix,
weobtainthepredictedratings
 
0.6710
−
A1 = u1v(cid:62)1 = −00..71970939(cid:2) −0.7367 −0.6515 −0.1811(cid:3) (4.100a)
−
0.1515
−
 
0.4943 0.4372 0.1215
0.5302 0.4689 0.1303
= . (4.100b)
0.0692 0.0612 0.0170
0.1116 0.0987 0.0274
This first rank-1 approximation A is insightful: it tells us that Ali and

$$
1
$$

Beatrix like science fiction movies, such as Star Wars and Bladerunner
(entries have values > 0.4), but fails to capture the ratings of the other
movies by Chandra. This is not surprising, as Chandra’s type of movies is
not captured by the first singular value. The second singular value gives
usabetterrank-1 approximationforthosemovie-themelovers:
 
0.0236
A2 = u2v(cid:62)2 =  00.2054.7705(cid:2) 0.0852 0.1762 −0.9807(cid:3) (4.101a)
−
0.6030
−
 
0.0154 0.0042 0.0174
− −
 0.1338 0.0362 0.1516
=− − . (4.101b)
 0.5019 0.1358 0.5686 
−
0.3928 0.1063 0.445
−
In this second rank-1 approximation A , we capture Chandra’s ratings

$$
2
$$

and movie types well, but not the science fiction movies. This leads us to
considertherank-2 approximation A(cid:98) (2),wherewecombinethefirsttwo
rank-1 approximations
 
4.7801 4.2419 1.0244
5.2252 4.7522 0.0250
A(cid:98)(2) = σ A + σ A =  −  . (4.102)
1 1 2 2 0.2493 0.2743 4.9724
−
0.7495 0.2756 4.0278
A(cid:98) (2) issimilartotheoriginalmovieratingstable
 
5 4 1
5 5 0
A =   , (4.103)
0 0 5
1 0 4
and this suggests that we can ignore the contribution of A . We can in-

$$
3
$$

terpretthissothatinthedatatablethereisnoevidenceofathirdmovie-

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

134 Matrix Decompositions

Figure4.13 A
functional Realmatrices

Pseudo-inverse
phylogenyof ∃SVD
matrices ∃
encounteredin

Rn×n Rn×m

machinelearning. Square
Determinant Nonsquare

∃ Trace
∃
Nobasisof det=0
eigenvectors

Defective Basisof ddeett(cid:54)=(cid:54)= Singular Singular

eigenvectors 00

Non-defective
(diagonalizable)

A(cid:62)A = AA(cid:62) A(cid:62)A (cid:54)= AA(cid:62)

Normal Non-normal

A(cid:62)
A
=
A

eigenvalues Symmetric R A(cid:62)=I ∃Inverse Regular Matrix
∈ (invertible)
Diagonal Columnsare

orthogonal
eigenvectors

Positive definite

Identity eigenvalues>0 Rotation Orthogonal
matrix

theme/movie-lovers category. This also means that the entire space of
movie-themes/movie-lovers in our example is a two-dimensional space
spannedbysciencefictionand Frencharthousemoviesandlovers.

4.7 Matrix Phylogeny

“phylogenetic” In Chapters 2 and 3, we covered the basics of linear algebra and analytic
describeshowwe geometry.Inthischapter,welookedatfundamentalcharacteristicsofma-

trices and linear mappings. Figure 4.13 depicts the phylogenetic tree of

relationshipsamong

relationshipsbetweendifferenttypesofmatrices(blackarrowsindicating

groupsandderived “is a subset of”) and the covered operations we can perform on them (in
fromthe Greek blue). We consider all real matrices A Rn×m. For non-square matrices
wordsfor“tribe” (where n = m), the SVD always exists,∈as we saw in this chapter. Focus-
and“source”. ing on square(cid:54) matrices A Rn×n, the determinant informs us whether a
∈
square matrix possesses an inverse matrix, i.e., whether it belongs to the
classofregular,invertiblematrices.Ifthesquare n n matrixpossesses n
×
linearlyindependenteigenvectors,thenthematrixis non-defective andan

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

4.8Further Reading 135
eigendecomposition exists (Theorem 4.12). We know that repeated eigen-
valuesmayresultindefectivematrices,whichcannotbediagonalized.
Non-singular and non-defective matrices are not the same. For exam-
ple, a rotation matrix will be invertible (determinant is nonzero) but not
diagonalizableintherealnumbers(eigenvaluesarenotguaranteedtobe
realnumbers).
Wedivefurtherintothebranchofnon-defectivesquare n n matrices.
A is normal if the condition A(cid:62)A = AA(cid:62) holds. Moreover,× if the more
restrictive condition holds that A(cid:62)A = AA(cid:62) = I, then A is called or-
thogonal(see Definition3.8).Thesetoforthogonalmatricesisasubsetof
theregular(invertible)matricesandsatisfies A(cid:62) = A−1.
Normal matrices have a frequently encountered subset, the symmetric
matrices S Rn×n,whichsatisfy S = S(cid:62).Symmetricmatriceshaveonly
∈
real eigenvalues. A subset of the symmetric matrices consists of the pos-
itive definite matrices P that satisfy the condition of x(cid:62)Px > 0 for all
x Rn 0 . In this case, a unique Cholesky decomposition exists (Theo-
∈ \{}
rem 4.18). Positive definite matrices have only positive eigenvalues and
arealwaysinvertible(i.e.,haveanonzerodeterminant).
Another subset of symmetric matrices consists of the diagonal matrices
D.Diagonalmatricesareclosedundermultiplicationandaddition,butdo
not necessarily form a group (this is only the case if all diagonal entries
are nonzero so that the matrix is invertible). A special diagonal matrix is
theidentitymatrix I.

4.8 Further Reading

Most of the content in this chapter establishes underlying mathematics
andconnectsthemtomethodsforstudyingmappings,manyofwhichare
attheheartofmachinelearningatthelevelofunderpinningsoftwareso-
lutionsandbuildingblocksforalmostallmachinelearningtheory.Matrix
characterization using determinants, eigenspectra, and eigenspaces pro-
videsfundamentalfeaturesandconditionsforcategorizingandanalyzing
matrices. This extends to all forms of representations of data and map-
pings involving data, as well as judging the numerical stability of compu-
tationaloperationsonsuchmatrices(Pressetal.,2007).
Determinants are fundamental tools in order to invert matrices and
compute eigenvalues “by hand”. However, for almost all but the smallest
instances, numerical computation by Gaussian elimination outperforms
determinants (Press et al., 2007). Determinants remain nevertheless a
powerful theoretical concept, e.g., to gain intuition about the orientation
of a basis based on the sign of the determinant. Eigenvectors can be used
to perform basis changes to transform data into the coordinates of mean-
ingful orthogonal, feature vectors. Similarly, matrix decomposition meth-
ods, such as the Cholesky decomposition, reappear often when we com-
puteorsimulaterandomevents(Rubinsteinand Kroese,2016).Therefore,

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

136 Matrix Decompositions
the Cholesky decomposition enables us to compute the reparametrization
trick where we want to perform continuous differentiation over random
variables, e.g., in variational autoencoders (Jimenez Rezende et al., 2014;
Kingma and Welling, 2014).
Eigendecomposition is fundamental in enabling us to extract mean￾
ingful and interpretable information that characterizes linear mappings.
Therefore, the eigendecomposition underlies a general class of machine
learning algorithms called spectral methods that perform eigendecomposi￾
tion of a positive-definite kernel. These spectral decomposition methods
encompass classical approaches to statistical data analysis, such as the
following:

principal component

analysis Principal component analysis (PCA (Pearson, 1901), see also Chapter 10),
in which a low-dimensional subspace, which explains most of the vari￾
ability in the data, is sought.

Fisher discriminant

analysis Fisher discriminant analysis, which aims to determine a separating hy￾
multidimensional perplane for data classification (Mika et al., 1999).
scaling Multidimensional scaling (MDS) (Carroll and Chang, 1970).
The computational efficiency of these methods typically comes from find￾
ing the best rank-k approximation to a symmetric, positive semidefinite
matrix. More contemporary examples of spectral methods have different
origins, but each of them requires the computation of the eigenvectors
Isomap and eigenvalues of a positive-definite kernel, such as Isomap (Tenenbaum
Laplacian et al., 2000), Laplacian eigenmaps (Belkin and Niyogi, 2003), Hessian
eigenmaps eigenmaps (Donoho and Grimes, 2003), and spectral clustering (Shi and
Hessian eigenmaps Malik, 2000). The core computations of these are generally underpinned
spectral clustering by low-rank matrix approximation techniques (Belabbas and Wolfe, 2009)
as we encountered here via the SVD.
The SVD allows us to discover some of the same kind of information as
the eigendecomposition. However, the SVD is more generally applicable
to non-square matrices and data tables. These matrix factorization meth￾
ods become relevant whenever we want to identify heterogeneity in data
when we want to perform data compression by approximation, e.g., in￾
stead of storing n×m values just storing (n+m)k values, or when we want
to perform data pre-processing, e.g., to decorrelate predictor variables of
a design matrix (Ormoneit et al., 2001). The SVD operates on matrices,
which we can interpret as rectangular arrays with two indices (rows and
columns). The extension of matrix-like structure to higher-dimensional
arrays are called tensors. It turns out that the SVD is the special case of
a more general family of decompositions that operate on such tensors
(Kolda and Bader, 2009). SVD-like operations and low-rank approxima￾
Tucker tions on tensors are, for example, the Tucker decomposition (Tucker, 1966)
decomposition or the CP decomposition (Carroll and Chang, 1970).
CP decomposition The SVD low-rank approximation is frequently used in machine learn￾
ing for computational efficiency reasons. This is because it reduces the

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

Exercises 137
amount ofmemory and operationswith nonzero multiplicationswe need
toperformonpotentiallyverylargematricesofdata(Trefethenand Bau III,
1997). Moreover, low-rank approximations are used to operate on ma-
trices that may contain missing values as well as for purposes of lossy
compression and dimensionality reduction (Moonen and De Moor, 1995;
Markovsky,2011).

4.1 Computethedeterminantusingthe Laplaceexpansion(usingthefirstrow)
andthe Sarrus Rulefor
 
1 3 5
A =  2 4 6  .
0 2 4
4.2 Computethefollowingdeterminantefficiently:
 
2 0 1 2 0
2 −1 0 1 1
 
0 1 2 1 2.
 
−2 0 2 −1 2
2 0 0 1 1
(cid:20) (cid:21)(cid:20) (cid:21)
1 0 −2 2
4.3Computetheeigenspacesof , .
1 1 2 1
4.4 Computealleigenspacesof
 
0 −1 1 1
−1 1 −2 3
A =   .
2 −1 0 0
1 −1 1 0
4.5 Diagonalizability of a matrix is unrelated to its invertibility. Determine for
thefollowingfourmatriceswhethertheyarediagonalizableand/orinvert-
ible
(cid:20) (cid:21) (cid:20) (cid:21) (cid:20) (cid:21) (cid:20) (cid:21)
1 0 1 0 1 1 0 1
, , , .
0 1 0 0 0 1 0 0
4.6 Computetheeigenspacesofthefollowingtransformationmatrices.Arethey
diagonalizable?
a.
 
2 3 0
A = 1 4 3
0 0 1
b.
 
1 1 0 0
0 0 0 0
A =  
0 0 0 0
0 0 0 0

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

138 Matrix Decompositions
4.7 Arethefollowingmatricesdiagonalizable?Ifyes,determinetheirdiagonal
form and a basis with respect to which the transformation matrices are di-
agonal.Ifno,givereasonswhytheyarenotdiagonalizable.
a.
(cid:20) (cid:21)
0 1
A =
−8 4
b.
 
1 1 1
A = 1 1 1
1 1 1
c.
 
5 4 2 1
0 1 −1 −1
A =  
 −1 −1 3 0 
1 1 −1 2
d.
 
5 −6 −6
A = −1 4 2 
3 −6 −4
4.8 Findthe SVDofthematrix
(cid:20) (cid:21)
3 2 2
A= .
2 3 −2
4.9 Findthesingularvaluedecompositionof
(cid:20) (cid:21)
2 2
A= .
−1 1
4.10 Findthebestrank-1 approximationof
(cid:20) (cid:21)
3 2 2
A= .
2 3 −2
4.11 Show that for any A ∈ Rm×n the matrices A(cid:62)A and AA(cid:62) possess the
samenonzeroeigenvalues.
4.12 Showthatfor x (cid:54)= 0 Theorem4.24holds,i.e.,showthat
(cid:107)Ax(cid:107)
max 2 =σ ,
1
x (cid:107)x(cid:107)
2
where σ isthelargestsingularvalueof A ∈ Rm×n.
1

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

## 5 Vector Calculus

### Content

Manyalgorithmsinmachinelearningoptimizeanobjectivefunctionwith
respecttoasetofdesiredmodelparametersthatcontrolhowwellamodel
explains the data: Finding good parameters can be phrased as an opti-
mization problem (see Sections 8.2 and 8.3). Examples include: (i) lin-
ear regression (see Chapter 9), where we look at curve-fitting problems
and optimize linear weight parameters to maximize the likelihood; (ii)
neural-networkauto-encodersfordimensionalityreductionanddatacom-
pression, where the parameters are the weights and biases of each layer,
andwhereweminimizeareconstructionerrorbyrepeatedapplicationof
the chain rule; and (iii) Gaussian mixture models (see Chapter 11) for
modeling data distributions, where we optimize the location and shape
parameters of each mixture component to maximize the likelihood of the
model. Figure 5.1 illustrates some of these problems, which we typically
solve by using optimization algorithms that exploit gradient information
(Section 7.1). Figure 5.2 gives an overview of how concepts in this chap-
terarerelatedandhowtheyareconnectedtootherchaptersofthebook.
Central to this chapter is the concept of a function. A function f is
a quantity that relates two quantities to each other. In this book, these
quantitiesaretypicallyinputs x RD andtargets(functionvalues) f(x),
which we assume are real-valued∈ if not stated otherwise. Here RD is the
domain of f, and the function values f(x) are the image/codomain of f. domain

image/codomain

10 Figure5.1Vector

4Trainingdata calculusplaysa
MLE centralrolein(a)
5
2
regression(curve
fitting)and(b)

y 0 x2 0

densityestimation,
2 i.e.,modelingdata
− 5
− distributions.
4
−
10
4 2 0 2 4 −10 5 0 5 10
− − x − − x1
(a) Regression problem: Find parameters, (b)Densityestimationwitha Gaussianmixture
such that the curve explains the observations model: Find means and covariances, such that
(crosses)well. thedata(dots)canbeexplainedwell.

139
Thismaterialwillbepublishedby Cambridge University Pressas Mathematicsfor Machine Learn-
ing by Marc Peter Deisenroth,A.Aldo Faisal,and Cheng Soon Ong.Thispre-publicationversionis
freetoviewanddownloadforpersonaluseonly.Notforre-distribution,re-saleoruseinderiva-
tiveworks. (cid:13)c by M.P.Deisenroth,A.A.Faisal,and C.S.Ong,2019. https://mml-book.com.

140 Vector Calculus

Figure5.2Amind Chapter9

Differencequotient
mapoftheconcepts Regression
introducedinthis
chapter,alongwith
whentheyareusedinotherpartsofthe definusedin

e
book. s

Chapter10
Chapter7usedin usedin
Partialderivatives Dimensionality
Optimization
reduction

lle sed

c in

in u

s
Chapter6 usedin Jacobian ed Chapter11
Probability Hessian in Densityestimation

Chapter12
Taylorseries
Classification

Section 2.7.3 provides much more detailed discussion in the context of
linearfunctions.Weoftenwrite
f:RD R (5.1a)
→
x f(x) (5.1b)
(cid:55)→
to specify a function, where (5.1a) specifies that f is a mapping from
RD to R and (5.1b) specifies the explicit assignment of an input x to
a function value f(x). A function f assigns every input x exactly one
functionvalue f(x).

**Definition (Example 5):**
Example 5.1

Recallthedotproductasaspecialcaseofaninnerproduct(Section3.2).
In the previous notation, the function f(x) = x(cid:62)x, x R2, would be
∈
specifiedas
f:R2 R (5.2a)
→
x x2 + x2 . (5.2b)

$$
(cid:55)\rightarrow_{1} 2
$$

In this chapter, we will discuss how to compute gradients of functions,
which is often essential to facilitate learning in machine learning models
since the gradient points in the direction of steepest ascent. Therefore,

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

5.1Differentiationof Univariate Functions 141

Figure5.3 The

y f(x) averageinclineofa
function f between
x0 and x0 + δx is
theinclineofthe
secant(blue)
through f(x0) and
f(x + δx)
0 f(x0 + δx) and
δy givenbyδy/δx.
f(x )

0

vector calculus is one of the fundamental mathematical tools we need in
machine learning. Throughout this book, we assume that functions are
differentiable. With some additional technical definitions, which we do
not cover here, many of the approaches presented can be extended to
sub-differentials (functions that are continuous but not differentiable at
certain points). We will look at an extension to the case of functions with
constraintsin Chapter7.

5.1 Differentiation of Univariate Functions

Inthefollowing,webrieflyrevisitdifferentiationofaunivariatefunction,
which may be familiar from high school mathematics. We start with the
differencequotientofaunivariatefunction y = f(x), x,y R,whichwe
∈
willsubsequentlyusetodefinederivatives.

**Definition (Definition 5):**
Definition 5.1 (Difference Quotient). The differencequotient differencequotient

δy f(x + δx) f(x)
:=− (5.3)
δx δx
computes the slope of the secant line through two points on the graph of
f.In Figure5.3,thesearethepointswith x-coordinates x and x + δx.

$$
0 0
$$

The difference quotient can also be considered the average slope of f
between x and x + δx ifweassume f tobealinearfunction.Inthelimit
for δx 0, we obtain the tangent of f at x, if f is differentiable. The
→
tangentisthenthederivativeof f at x.

**Definition (Definition 5):**
Definition 5.2 (Derivative). More formally, for h > 0 the derivative of f derivative

at x isdefinedasthelimit
df f(x + h) f(x)
:=lim − , (5.4)
dx h→0 h
andthesecantin Figure5.3becomesatangent.
Thederivativeof f pointsinthedirectionofsteepestascentof f.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

142 Vector Calculus

**Definition (Example 5):**
Example 5.2 (Derivative of a Polynomial)

Wewanttocomputethederivativeof f(x) = xn,n N.Wemayalready
∈
know that the answer will be nxn−1, but we want to derive this result
usingthedefinitionofthederivativeasthelimitofthedifferencequotient.
Usingthedefinitionofthederivativein(5.4),weobtain
df f(x + h) f(x)
=lim − (5.5a)
dx h→0 h
(x + h)n xn
=lim − (5.5b)

h→0 h
(cid:80)n (cid:0)n(cid:1)xn−ihi xn

=lim i=0 i − . (5.5c)

h→0 h
Weseethat xn = (cid:0)n(cid:1)xn−0h0.Bystartingthesumat 1,the xn-termcancels,
0

df (cid:80)n (cid:0)n(cid:1)xn−ihi
=lim i=1 i (5.6a)

dx h→0 h
(cid:32) (cid:33)
(cid:88)n n

= lim xn−ihi−1 (5.6b)
h→0 i
i=1

(cid:32) (cid:33) (cid:32) (cid:33)
n (cid:88)nn

= lim xn−1 + xn−ihi−1 (5.6c)
h→0 1 i
i=2

(cid:124) (cid:123)(cid:122) (cid:125)

$$
\rightarrow_{0} as h\rightarrow_{0}
$$

= xn−1 = nxn−1 . (5.6d)

1!(n 1)!
−

5.1.1 Taylor Series

The Taylor series is a representation of a function f as an infinite sum of
terms.Thesetermsaredeterminedusingderivativesof f evaluatedat x .

$$
0
$$

Taylorpolynomial Definition 5.3 (Taylor Polynomial). The Taylorpolynomial ofdegree n of

Wedefine t0 :=1 f : R R at x0 isdefinedas

forall t ∈ R.

T (x) := (cid:88)n f(k)(x0)(x x )k , (5.7)
n k! −0

$$
k=0
$$

where f(k)(x ) is the kth derivative of f at x (which we assume exists)

$$
0 0 and f(k)(x_{0}) arethecoefficientsofthepolynomial. k!
$$

Definition5.4 (Taylor Series). Forasmoothfunction f ∞, f : R R,

∈C →
Taylorseries the Taylorseries of f at x0 isdefinedas

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

5.1Differentiationof Univariate Functions 143
T (x) = (cid:88)∞ f(k)(x0)(x x )k . (5.8)
∞ k! −0

$$
k=0
$$

For x0 = 0, we obtain the Maclaurin series as a special instance of the f ∈C∞ meansthat
Taylorseries.If f(x) = T (x),then f iscalled analytic. f iscontinuously

∞
differentiable

Remark. In general, a Taylor polynomial of degree n is an approximation infinitelymany

of a function, which does not need to be a polynomial. The Taylor poly-

Maclaurinseries

nomial is similar to f in a neighborhood around x0. However, a Taylor analytic
polynomial of degree n is an exact representation of a polynomial f of
degree k (cid:54) n sinceallderivatives f(i), i > k vanish.
♦

**Definition (Example 5):**
Example 5.3 (Taylor Polynomial)

Weconsiderthepolynomial
f(x) = x4 (5.9)
andseekthe Taylorpolynomial T ,evaluatedat x = 1.Westartbycom-

$$
6 0
$$

putingthecoefficients f(k)(1) for k = 0,..., 6:
f(1) = 1 (5.10)
f(cid:48)(1) = 4 (5.11)
f(cid:48)(cid:48)(1) = 12 (5.12)
f(3)(1) = 24 (5.13)
f(4)(1) = 24 (5.14)
f(5)(1) = 0 (5.15)
f(6)(1) = 0 (5.16)
Therefore,thedesired Taylorpolynomialis
T (x) = (cid:88)6 f(k)(x0)(x x )k (5.17a)
6 k! −0

$$
k=0
$$

= 1+4(x 1)+6(x 1)2 +4(x 1)3 +(x 1)4 +0 . (5.17b)
− − − −
Multiplyingoutandre-arrangingyields
T (x) = (1 4+6 4+1)+ x(4 12+12 4)

$$
6
$$

− − − −
+ x2(6 12+6)+ x3(4 4)+ x4 (5.18a)
− −
= x4 = f(x) , (5.18b)
i.e.,weobtainanexactrepresentationoftheoriginalfunction.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

144 Vector Calculus

Figure5.4 Taylor

polynomials.The f
originalfunction T

0

4
f(x)= T

sin(x)+cos(x) T

(black,solid)is
2 T

Taylorpolynomials
(dashed)around 0
x0 =0.
Higher-order Taylor
2
polynomials −
approximatethe
functionfbetter 4 2 0 2 4
andmoreglobally. − − x
T10 isalready
similarto f in
[−4,4].

**Definition (Example 5):**
Example 5.4 (Taylor Series)

Considerthefunctionin Figure5.4givenby
f(x) = sin(x)+cos(x) ∞ . (5.19)
∈ C
We seek a Taylor series expansion of f at x = 0, which is the Maclaurin

$$
0
$$

seriesexpansionof f.Weobtainthefollowingderivatives:
f(0) = sin(0)+cos(0) = 1 (5.20)
f(cid:48)(0) = cos(0) sin(0) = 1 (5.21)
−
f(cid:48)(cid:48)(0)= sin(0) cos(0)= 1 (5.22)
− − −
f(3)(0) = cos(0)+sin(0) = 1 (5.23)
− −
f(4)(0) = sin(0)+cos(0) = f(0) = 1 (5.24)
.
.
.
We can see a pattern here: The coefficients in our Taylor series are only
1 (since sin(0) = 0),eachofwhichoccurstwicebeforeswitchingtothe
±

$$
otherone.Furthermore, f(k+4) = f(k).
$$ ((0))

Therefore,thefull Taylorseriesexpansionof f at x = 0 isgivenby

$$
0
$$

T (x) = (cid:88)∞ f(k)(x0)(x x )k (5.25a)
∞ k! −0

$$
k=0
$$

1 1 1 1
= 1+ x x2 x3 + x4 + x5 (5.25b)
−2! −3! 4! 5! −···
1 1 1 1
= 1 x2 + x4 + x x3 + x5 (5.25c)
−2! 4! ∓··· −3! 5! ∓···

∞ ∞

(cid:88) 1 (cid:88) 1
= ( 1)k x2k+ ( 1)k x2k+1 (5.25d)
− (2k)! − (2k+1)!

$$
k=0 k=0
$$

= cos(x)+sin(x) , (5.25e)

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

5.1Differentiationof Univariate Functions 145

whereweusedthepowerseriesrepresentations powerseries

representation
∞

(cid:88) 1
cos(x) = ( 1)k x2k , (5.26)
− (2k)!

$$
k=0 \infty
$$

(cid:88) 1
sin(x) = ( 1)k x2k+1 . (5.27)
− (2k+1)!

$$
k=0
$$

Figure 5.4 shows the corresponding first Taylor polynomials T for n =

0, 1, 5, 10.

Remark. ATaylorseriesisaspecialcaseofapowerseries

(cid:88)
f(x) = a (x c)k (5.28)

$$
k=0
$$

where a are coefficients and c is a constant, which has the special form

in Definition5.4.
♦

5.1.2 Differentiation Rules

In the following, we briefly state basic differentiation rules, where we
denotethederivativeof f by f(cid:48).

Productrule: (f(x)g(x))(cid:48) = f(cid:48)(x)g(x)+ f(x)g(cid:48)(x) (5.29)
(cid:18)f(x)(cid:19)(cid:48) f(cid:48)(x)g(x) f(x)g(cid:48)(x)
Quotientrule: = − (5.30)
g(x) (g(x))2
Sumrule: (f(x)+ g(x))(cid:48) = f(cid:48)(x)+ g(cid:48)(x) (5.31)
Chainrule: (cid:0)g(f(x))(cid:1)(cid:48) = (g f)(cid:48)(x) = g(cid:48)(f(x))f(cid:48)(x) (5.32)
◦
Here, g f denotesfunctioncomposition x f(x) g(f(x)).
◦ (cid:55)→(cid:55)→

**Definition (Example 5):**
Example 5.5 (Chain rule)

Let us compute the derivative of the function h(x) = (2x +1)4 using the
chainrule.With
h(x) = (2x +1)4 = g(f(x)) , (5.33)
f(x) = 2x +1 , (5.34)
g(f) = f4 , (5.35)
weobtainthederivativesof f and g as
f(cid:48)(x) = 2 , (5.36)
g(cid:48)(f) = 4f3 , (5.37)

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

146 Vector Calculus

suchthatthederivativeof h isgivenas
h(cid:48)(x) = g(cid:48)(f)f(cid:48)(x) = (4f3) 2 (5.34)= 4(2x +1)3 2 = 8(2x +1)3 , (5.38)
· ·
where we used the chain rule (5.32) and substituted the definition of f
in(5.34)in g(cid:48)(f).

5.2 Partial Differentiation and Gradients

Differentiation as discussed in Section 5.1 applies to functions f of a
scalar variable x R. In the following, we consider the general case
∈
where the function f depends on one or more variables x Rn, e.g.,
∈
f(x) = f(x ,x ).Thegeneralizationofthederivativetofunctionsofsev-

$$
1 2
$$

eralvariablesisthe gradient.
We find the gradient of the function f with respect to x by varying one
variable at a time and keeping the others constant. The gradient is then
thecollectionofthese partialderivatives.

**Definition (Definition 5):**
Definition 5.5 (Partial Derivative). For a function f : Rn R, x

partialderivative f(x), x Rn of n variables x1,...,xn wedefinethe partialderivatives→ (cid:55)→as
∈
∂f f(x +h,x ,...,x ) f(x)

$$
1 2 n
$$

=lim −

$$
\partialx_{1} h\rightarrow_{0} h
$$

.
.. (5.39)
∂f f(x ,...,x ,x + h) f(x)

$$
1 n−1 n
$$

=lim −

∂xn h→0 h

andcollectthemintherowvector
df (cid:20)∂f(x) ∂f(x) ∂f(x)(cid:21)
f = gradf = = R1×n , (5.40)

∇ dx ∂x ∂x ··· ∂x ∈

$$
1 2 n
$$

where n is the number of variables and 1 is the dimension of the image/
range/codomainof f.Here,wedefinedthecolumnvector x = [x ,...,x ](cid:62)

$$
1 n
$$

gradient Rn. The row vector in (5.40) is called the gradient of f or the Jacobian
∈
Jacobian andisthegeneralizationofthederivativefrom Section5.1.
Remark. This definition of the Jacobian is a special case of the general
definition of the Jacobian for vector-valued functions as the collection of
partialderivatives.Wewillgetbacktothisin Section5.3.
Wecanuseresults ♦

fromscalar
differentiation:Each

**Definition (Example 5):**
Example 5.6 (Partial Derivatives Using the Chain Rule)

partialderivativeis

For f(x,y) = (x +2y3)2,weobtainthepartialderivatives

aderivativewith
respecttoascalar.

∂f(x,y) ∂
= 2(x +2y3) (x +2y3) = 2(x +2y3) , (5.41)
∂x ∂x

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

5.2Partial Differentiationand Gradients 147

∂f(x,y) ∂
= 2(x +2y3) (x +2y3) = 12(x +2y3)y2 . (5.42)
∂y ∂y
whereweusedthechainrule(5.32)tocomputethepartialderivatives.

Remark (Gradient as a Row Vector). It is not uncommon in the literature
to define the gradient vector as a column vector, following the conven-
tionthatvectorsaregenerallycolumnvectors.Thereasonwhywedefine
the gradient vector as a row vector is twofold: First, we can consistently
generalize the gradient to vector-valued functions f : Rn Rm (then
→
the gradient becomes a matrix). Second, we can immediately apply the
multi-variate chain rule without paying attention to the dimension of the
gradient.Wewilldiscussbothpointsin Section5.3.
♦

**Definition (Example 5):**
Example 5.7 (Gradient)

For f(x ,x ) = x2x + x x3 R, the partial derivatives (i.e., the deriva-

$$
1 2 1 2 1 2\in
$$

tivesof f withrespectto x and x )are

$$
1 2
$$

$$
\partialf(x ,x ) 1 2 =2x x +x_{3}
$$ ((5.43))

$$
\partialx 12 2 1
$$

$$
\partialf(x ,x ) 1 2 = x_{2} +3x x_{2}
$$ ((5.44))

$$
\partialx 1 12 2
$$

andthegradientisthen
df = (cid:20)∂f(x1,x2) ∂f(x1,x2)(cid:21) = (cid:2)2x x + x3 x2 +3x x2(cid:3) R1×2 .

$$
dx \partialx \partialx 12 2 1 12\in 1 2
$$

(5.45)

5.2.1 Basic Rules of Partial Differentiation

Productrule:
Inthemultivariatecase,where x Rn,thebasicdifferentiationrulesthat (fg)(cid:48) = f(cid:48)g + fg(cid:48),

∈
we know from school (e.g., sum rule, product rule, chain rule; see also Sumrule:

(f + g)(cid:48) = f(cid:48) + g(cid:48),

Section5.1.2)stillapply.However,whenwecomputederivativeswithre-

spect to vectors x Rn we need to pay attention: Our gradients now

(g(f))(cid:48) = g(cid:48)(f)f(cid:48)

∈
involve vectors and matrices, and matrix multiplication is not commuta-
tive(Section2.2.1),i.e.,theordermatters.
Herearethegeneralproductrule,sumrule,andchainrule:
∂ ∂f ∂g
(cid:0) (cid:1)
Productrule: f(x)g(x) = g(x)+ f(x) (5.46)
∂x ∂x ∂x
∂ ∂f∂g
(cid:0) (cid:1)
Sumrule: f(x)+ g(x) = + (5.47)
∂x ∂x ∂x

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

148 Vector Calculus
∂ ∂ ∂g∂f
(cid:0) (cid:1)
Chainrule: (g f)(x) = g(f(x)) = (5.48)
∂x ◦ ∂x ∂f ∂x
Thisisonlyan Let us have a closer look at the chain rule. The chain rule (5.48) resem-
intuition,butnot blestosomedegreetherulesformatrixmultiplicationwherewesaidthat

neighboringdimensionshavetomatchformatrixmultiplicationtobede-

correctsincethe

fined;see Section2.2.1.Ifwegofromlefttoright,thechainruleexhibits

partialderivativeis

notafraction. similar properties: ∂f shows up in the “denominator” of the first factor
andinthe“numerator”ofthesecondfactor.Ifwemultiplythefactorsto-
gether,multiplicationisdefined,i.e.,thedimensionsof ∂f match,and ∂f
“cancels”,suchthat ∂g/∂x remains.

5.2.2 Chain Rule

Consider a function f : R2 R of two variables x ,x . Furthermore,

$$
1 2
$$

→
x (t) and x (t) are themselves functions of t. To compute the gradient of

$$
1 2
$$

f withrespectto t,weneedtoapplythechainrule(5.48)formultivariate
functionsas
(cid:34) (cid:35)
df (cid:104) (cid:105) ∂x1(t) ∂f ∂x ∂f ∂x

= ∂f ∂f ∂t = 1+ 2, (5.49)

$$
dt \partialx_{1} \partialx_{2} \partialx_{2}(t) \partialx \partialt \partialx \partialt
$$

$$
\partialt 1 2
$$

where d denotesthegradientand ∂ partialderivatives.

**Definition (Example 5):**
Example 5.8

Consider f(x ,x ) = x2 +2x ,where x = sin t and x = cos t,then

$$
12 1 2 1 2
$$

df ∂f∂x ∂f∂x

$$
1 2
$$

=+ (5.50a)
dt ∂x ∂t ∂x ∂t

$$
1 2
$$

∂ sin t ∂ cos t
=2sint +2 (5.50b)
∂t ∂t
= 2sin t cos t 2sin t = 2sin t(cos t 1) (5.50c)
− −
isthecorrespondingderivativeof f withrespectto t.

If f(x ,x ) is a function of x and x , where x (s,t) and x (s,t) are

$$
12 1 2 1 2
$$

themselves functions of two variables s and t, the chain rule yields the
partialderivatives
∂f ∂f∂x ∂f∂x
= 1+ 2, (5.51)
∂s ∂x ∂s ∂x ∂s

$$
1 2
$$

∂f ∂f∂x ∂f∂x
= 1+ 2, (5.52)
∂t ∂x ∂t ∂x ∂t

$$
1 2
$$

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

5.3Gradientsof Vector-Valued Functions 149
andthegradientisobtainedbythematrixmultiplication
∂x ∂x 

$$
1 1
$$

df = ∂f ∂x = (cid:104) ∂f ∂f (cid:105) ∂s ∂t  . (5.53)
d(s,t) ∂x∂(s,t) ∂x1 ∂x2 ∂x2 ∂x2
(cid:124) (cid:123)(cid:122) (cid:125)
∂s ∂t
∂f
(cid:124) (cid:123)(cid:122) (cid:125)
= ∂x ∂x

$$
=
$$

∂(s,t)
Thiscompactwayofwritingthechainruleasamatrixmultiplicationonly Thechainrulecan
makes sense if the gradient is defined as a row vector. Otherwise, we will bewrittenasa

need to start transposing gradients for the matrix dimensions to match.

multiplication.

This may still be straightforward as long as the gradient is a vector or a
matrix;however,whenthegradientbecomesatensor(wewilldiscussthis
inthefollowing),thetransposeisnolongeratriviality.
Remark (Verifying the Correctness of a Gradient Implementation). The
definition of the partial derivatives as the limit of the corresponding dif-
ferencequotient(see(5.39))canbeexploitedwhennumericallychecking
the correctness of gradients in computer programs: When we compute Gradientchecking
gradients and implement them, we can use finite differences to numer-
ically test our computation and implementation: We choose the value h
tobesmall(e.g., h = 10−4)andcomparethefinite-differenceapproxima-
tionfrom(5.39)withour(analytic)implementationofthegradient.Ifthe
error is small, our gradient implementation is probably correct. “Small”
could mean that (cid:113)(cid:80)i(dhi−dfi)2 < 10−6, where dh is the finite-difference

(cid:80)i(dhi+dfi)2 i

approximationand df istheanalyticgradientof f withrespecttothe ith

variable x .

5.3 Gradients of Vector-Valued Functions

Thus far, we discussed partial derivatives and gradients of functions f :
Rn Rmappingtotherealnumbers.Inthefollowing,wewillgeneralize
→
the concept of the gradient to vector-valued functions (vector fields) f :
Rn Rm,where n (cid:62) 1 and m > 1.
→
For a function f : Rn Rm and a vector x = [x ,...,x ](cid:62) Rn, the

$$
1 n
$$

→ ∈
correspondingvectoroffunctionvaluesisgivenas
 
f (x)

$$
1
$$

f(x) =  ...  ∈ Rm . (5.54)
f (x)

Writing the vector-valued function in this way allows us to view a vector-
valued function f : Rn Rm as a vector of functions [f ,...,f ](cid:62),

$$
1 m
$$

f : Rn R that map onto→ R. The differentiation rules for every f are

→
exactlytheoneswediscussedin Section5.2.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

150 Vector Calculus
Therefore, the partial derivative of a vector-valued function f : Rn
→
Rm withrespectto x R, i = 1,...n,isgivenasthevector

$$
 \partialf_{1}   lim f_{1}(x_{1},...,xi−1,xi+h,xi+1,...xn)−f_{1}(x) 
$$

∂x∂f =  ∂x... i  =  h→0 ... h  ∈ Rm .

i ∂fm lim fm(x1,...,xi−1,xi+h,xi+1,...xn)−fm(x)
∂xi h→0 h

(5.55)
From (5.40), we know that the gradient of f with respect to a vector is
therowvectorofthepartialderivatives.In(5.55),everypartialderivative
∂f/∂x isacolumnvector.Therefore,weobtainthegradientof f : Rn

i Rm withrespectto x Rn bycollectingthesepartialderivatives: →

(cid:20) (cid:21)

df(x)
= ∂f(x) ∂f(x) (5.56a)
dx ∂x1 ··· ∂xn

 

∂f (x) ∂f (x)

$$
1 1
$$

 ∂x1 ··· ∂xn 

=  ... ...  ∈ Rm×n . (5.56b)
 

 ∂f (x) ∂f (x) 

∂x1 ··· ∂xn

**Definition (Definition 5):**
Definition 5.6 (Jacobian). The collection of all first-order partial deriva-

Jacobian tivesofavector-valuedfunction f : Rn Rm iscalledthe Jacobian.The
→
Thegradientofa Jacobian J isan m n matrix,whichwedefineandarrangeasfollows:
×
function (cid:20)(cid:21)
f : Rn → Rm isa J = f = df(x) = ∂f(x) ∂f(x) (5.57)

matrixofsize ∇ dx ∂x ···∂x

1 n
m×n.  

∂f (x) ∂f (x)

$$
1 1
$$

 ∂x ··· ∂x 
 1 n
. .
= .. .. , (5.58)
 
∂fm(x) ∂fm(x)
∂x ··· ∂x

$$
1 n
$$

 
x

$$
1
$$

x =  ...  , J(i,j) = ∂x∂fi . (5.59)

As a special case of (5.58), a function f : Rn R1, which maps a
vector x Rn onto a scalar (e.g., f(x) = (cid:80)n x ),→possesses a Jacobian

∈ i=1i

thatisarowvector(matrixofdimension 1 n);see(5.40).
×
numeratorlayout Remark. In this book, we use the numerator layout of the derivative, i.e.,
the derivative df/dx of f Rm with respect to x Rn is an m
∈ ∈ ×
n matrix, where the elements of f define the rows and the elements of
x define the columns of the corresponding Jacobian; see (5.58). There

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

5.3Gradientsof Vector-Valued Functions 151

Figure5.5 The

determinantofthe
f( ) Jacobianof f can
·
b c c beusedtocompute

$$
2 1 2
$$

themagnifier
betweentheblue
b

$$
1
$$

existsalsothe denominatorlayout,whichisthetransposeofthenumerator denominatorlayout
layout.Inthisbook,wewillusethenumeratorlayout.
♦
We will see how the Jacobian is used in the change-of-variable method
for probability distributions in Section 6.7. The amount of scaling due to
thetransformationofavariableisprovidedbythedeterminant.
In Section 4.1, we saw that the determinant can be used to compute
the area of a parallelogram. If we are given two vectors b = [1,0](cid:62),

$$
1
$$

b = [0, 1](cid:62) asthesidesoftheunitsquare(blue;see Figure5.5),thearea

$$
2
$$

ofthissquareis
(cid:12) (cid:18)(cid:20) (cid:21)(cid:19)(cid:12)
(cid:12) 1 0 (cid:12)
(cid:12)det (cid:12) = 1 . (5.60)
(cid:12) 0 1 (cid:12)
If we take a parallelogram with the sides c = [ 2,1](cid:62), c = [1,1](cid:62)

$$
1 2
$$

−
(orangein Figure5.5),itsareaisgivenastheabsolutevalueofthedeter-
minant(see Section4.1)
(cid:12) (cid:18)(cid:20) (cid:21)(cid:19)(cid:12)
(cid:12) 2 1 (cid:12)
(cid:12)det − (cid:12) = 3 = 3, (5.61)
(cid:12) 1 1 (cid:12) |− |
i.e., the area of this is exactly three times the area of the unit square.
We can find this scaling factor by finding a mapping that transforms the
unit square into the other square. In linear algebra terms, we effectively
perform a variable transformation from (b ,b ) to (c ,c ). In our case,

$$
1 2 1 2
$$

the mapping is linear and the absolute value of the determinant of this
mappinggivesusexactlythescalingfactorwearelookingfor.
We will describe two approaches to identify this mapping. First, we ex-
ploitthatthemappingislinearsothatwecanusethetoolsfrom Chapter2
to identify this mapping. Second, we will find the mapping using partial
derivativesusingthetoolswehavebeendiscussinginthischapter.

Approach 1 To get started with the linear algebra approach, we

identify both b , b and c , c as bases of R2 (see Section 2.6.1 for a

$$
1 2 1 2
$$

{ } { }
recap). What we effectively perform is a change of basis from (b , b ) to

$$
1 2
$$

(c ,c ),andwearelookingforthetransformationmatrixthatimplements

$$
1 2
$$

thebasischange.Usingresultsfrom Section2.7.2,weidentifythedesired
basischangematrixas
(cid:20) (cid:21)
2 1
J=− , (5.62)
1 1
such that Jb = c and Jb = c . The absolute value of the determi-

$$
1 1 2 2
$$

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

152 Vector Calculus
nant of J, which yields the scaling factor we are looking for, is given as
det(J) = 3,i.e.,theareaofthesquarespannedby (c , c ) isthreetimes

$$
1 2
$$

| |
greaterthantheareaspannedby (b , b ).

$$
1 2
$$

Approach 2 The linear algebra approach works for linear trans-

formations;fornonlineartransformations(whichbecomerelevantin Sec-
tion6.7),wefollowamoregeneralapproachusingpartialderivatives.
Forthisapproach,weconsiderafunction f : R2 R2 thatperformsa
→
variabletransformation.Inourexample, f mapsthecoordinaterepresen-
tation of any vector x R2 with respect to (b , b ) onto the coordinate

$$
1 2
$$

∈
representation y R2 with respect to (c ,c ). We want to identify the

$$
1 2
$$

∈
mappingsothatwecancomputehowanarea(orvolume)changeswhen
it is being transformed by f. For this, we need to find out how f(x)
changes if we modify x a bit. This question is exactly answered by the

$$
Jacobianmatrix df R_{2}\times_{2}.Sincewecanwrite dx \in
$$

y = 2x +x (5.63)

$$
1 1 2
$$

−
y =x +x (5.64)

$$
2 1 2
$$

we obtain the functional relationship between x and y, which allows us
togetthepartialderivatives
∂y ∂y ∂y ∂y
1 = 2, 1 = 1, 2 = 1, 2 = 1 (5.65)
∂x− ∂x ∂x ∂x

$$
1 2 1 2
$$

andcomposethe Jacobianas
∂y ∂y 

$$
1 1
$$

(cid:20) (cid:21)
∂x ∂x 2 1
J= 1 2= − . (5.66)
∂y2 ∂y2 1 1
∂x ∂x

$$
1 2
$$

Geometrically,the The Jacobian represents the coordinate transformation we are looking
Jacobian for. It is exact if the coordinate transformation is linear (as in our case),

determinantgives

and (5.66) recovers exactly the basis change matrix in (5.62). If the co-

themagnification/

ordinatetransformationisnonlinear,the Jacobianapproximatesthisnon-

scalingfactorwhen

wetransforman linear transformation locally with a linear one. The absolute value of the
areaorvolume. Jacobiandeterminant det(J) isthefactorbywhichareasorvolumesare
| |
Jacobian scaledwhencoordinatesaretransformed.Ourcaseyields det(J) = 3.
determinant ||
The Jacobian determinant and variable transformations will become
relevant in Section 6.7 when we transform random variables and prob-

Figure5.6 ability distributions. These transformations are extremely relevant in ma-

Dimensionalityof chine learning in the context of training deep neural networks using the

(partial)derivatives.

reparametrizationtrick,alsocalled infiniteperturbationanalysis.
x Inthischapter,weencounteredderivativesoffunctions.Figure5.6sum-
f(x) marizes the dimensions of those derivatives. If f : R R the gradient is
→
simply a scalar (top-left entry). For f : RD R the gradient is a 1 D
∂f
∂x row vector (top-right entry). For f : R R→E, the gradient is an E× 1
→ ×
columnvector,andfor f : RD RE thegradientisan E D matrix.
→ ×

| col_0 |
| --- |
|  |


| col_0 |
| --- |
|  |
|  |


| col_0 |
| --- |
|  |
|  |


| col_0 | col_1 |
| --- | --- |
|  |  |
|  |  |


Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

5.3Gradientsof Vector-Valued Functions 153

**Definition (Example 5):**
Example 5.9 (Gradient of a Vector-Valued Function)

Wearegiven
f(x) = Ax , f(x) RM, A RM×N, x RN .
∈ ∈ ∈
To compute the gradient df/dx we first determine the dimension of
df/dx: Since f : RN RM, it follows that df/dx RM×N. Second,
→ ∈
to compute the gradient we determine the partial derivatives of f with
respecttoevery x :

f (x) = (cid:88)N A x = ∂fi = A (5.67)

$$
i ij j \Rightarrow \partialx ij j=1 j
$$

Wecollectthepartialderivativesinthe Jacobianandobtainthegradient
∂f1 ∂f1 A A 
ddfx =  ∂x...1 ··· ∂x...N  =  ...11 ··· 1...N  = A ∈ RM×N . (5.68)
∂f M ∂f M A A

∂x1 ··· ∂x N M1 ··· MN

**Definition (Example 5):**
Example 5.10 (Chain Rule)

Considerthefunction h : R R, h(t) = (f g)(t) with
→ ◦
f:R2 R (5.69)
→
g:R R2 (5.70)
→
f(x) = exp(x x2) , (5.71)

$$
1 2
$$

$$
(cid:20)(cid:21) (cid:20) (cid:21) x t cos t x = 1 = g(t) = x t sin t
$$ ((5.72))

$$
2
$$

and compute the gradient of h with respect to t. Since f : R2 R and
g : R R2 wenotethat →
→
∂f ∂g

$$
R_{1}\times_{2} , R_{2}\times_{1} .
$$ ((5.73))

∂x ∈ ∂t ∈
Thedesiredgradientiscomputedbyapplyingthechainrule:
∂x 
dh ∂f∂x (cid:20)∂f ∂f(cid:21) 1
= = ∂t (5.74a)
dt ∂x ∂t ∂x1 ∂x2 ∂x2
∂t
(cid:20) (cid:21)
(cid:2) (cid:3) cost tsint
= exp(x1x22)x22 2exp(x1x22)x1x2 sin t +−t cos t (5.74b)
= exp(x x2)(cid:0)x2(cos t t sin t)+2x x (sin t + t cos t)(cid:1) , (5.74c)

$$
12 2 − 12
$$

where x = t cos t and x = t sin t;see(5.72).

$$
1 2
$$

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

154 Vector Calculus

**Definition (Example 5):**
Example 5.11 (Gradient of a Least-Squares Loss in a Linear Model)

Wewilldiscussthis Letusconsiderthelinearmodel

moredetailin y = Φθ , (5.75)

contextoflinear where θ RD is a parameter vector, Φ RN×D are input features and
regression,where y RNarethecorrespondingobservations.Wedefinethefunctions∈ ∈
weneedderivatives ∈
oftheleast-squares L(e) := e 2, (5.76)

loss Lwithrespect (cid:107) (cid:107)

totheparameters θ. e(θ) := y Φθ . (5.77)
−
We seek ∂L, and we will use the chain rule for this purpose. L is called a

least-squaresloss least-squareslossfunction.
Beforewestartourcalculation,wedeterminethedimensionalityofthe
gradientas
∂L

R1×D . (5.78)

∂θ ∈
Thechainruleallowsustocomputethegradientas
∂L ∂L ∂e
=, (5.79)
∂θ ∂e ∂θ
d Ldtheta = wherethe dthelementisgivenby
np.einsum(
’n,nd’, ∂L (cid:88)N ∂L ∂e
d Lde,dedtheta) [1,d]= [n] [n,d]. (5.80)
∂θ ∂e ∂θ

$$
n=1
$$

Weknowthat e 2 = e(cid:62)e (see Section3.2)anddetermine
(cid:107) (cid:107)
∂L
= 2e(cid:62) R1×N . (5.81)
∂e ∈
Furthermore,weobtain
∂e
= Φ RN×D, (5.82)
∂θ − ∈
suchthatourdesiredderivativeis
∂L
= 2e(cid:62)Φ (5.77)= 2(y(cid:62) θ(cid:62)Φ(cid:62)) Φ R1×D . (5.83)
∂θ − −(cid:124) −(cid:123)(cid:122) (cid:125)(cid:124)(cid:123)(cid:122)(cid:125)∈

1×N N×D

Remark. Wewouldhaveobtainedthesameresultwithoutusingthechain
rulebyimmediatelylookingatthefunction
L (θ) := y Φθ 2 = (y Φθ)(cid:62)(y Φθ) . (5.84)

$$
2
$$

(cid:107)− (cid:107) − −
This approach is still practical for simple functions like L but becomes

$$
2
$$

impracticalfordeepfunctioncompositions.
♦

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

5.4Gradientsof Matrices 155

$$
A R_{4}\times_{2} x R_{3} Figure_{5}.7
$$

∈ ∈
x Visualizationof

| col_0 | ∈ |
| --- | --- |
|  |  |
|  |  |
|  |  |


| ∈
x
1 |
| --- |
| x
2 |
| x
3 |


x gradient

x computationofa

matrixwithrespect
toavector.Weare
interestedin
computingthe
Partialderivatives:
gradientof
∂A
R4×2 A ∈ R4×2 with

$$
\partialx_{3}\in d A R_{4}\times_{2}\times_{3} respecttoavector
$$

| col_0 | col_1 |
| --- | --- |
|  |  |
|  |  |


∂A R4×2 dx ∈ x ∈ R3.Weknow
∂x2∈ collate thatgradient
∂A R4×2 d A ∈ R4×2×3.We
∂x1 ∈ followtwodx
equivalent
approachestoarrive
4
there:(a)collating
3 partialderivatives
intoa Jacobian
2 tensor;
(a) Approach 1: We compute the partial derivative (b)flatteningofthe
∂A , ∂A , ∂A ,eachofwhichisa 4 × 2 matrix,andcol- matrixintoavector,
latethemina∂x1 ∂x2 ∂x34 × 2 × 3 tensor. computingthe
Jacobianmatrix,
re-shapingintoa
Jacobiantensor.

| col_0 |
| --- |
|  |
|  |
|  |


| col_0 | col_1 |
| --- | --- |
|  |  |
|  |  |


| col_0 | col_1 |
| --- | --- |
|  |  |
|  |  |
|  |  |


$$
A R_{4}\times_{2} x R_{3}
$$

∈ ∈
x

| ∈ | col_1 |
| --- | --- |
|  |  |
|  |  |
|  |  |


| ∈
x
1 |
| --- |
| x
2 |
| x
3 |


d˜A d A

$$
R_{8}\times_{3} R_{4}\times_{2}\times_{3}
$$

A R4×2 A˜ R8 dx∈ dx∈
∈ ∈

re-shapegradient re-shape

| col_0 |
| --- |
|  |
|  |


| col_0 | col_1 | col_2 |
| --- | --- | --- |
|  |  |  |
|  |  |  |


(b)Approach2:Were-shape(flatten) A ∈ R4×2 intoavec-
tor A˜ ∈ R8.Then,wecomputethegradient d A˜ ∈ R8×3.
dx
Weobtainthegradienttensorbyre-shapingthisgradientas
illustratedabove.

5.4 Gradients of Matrices

Wewillencountersituationswhereweneedtotakegradientsofmatrices tensorasa

multidimensional

withrespecttovectors(orothermatrices),whichresultsinamultidimen-

sionaltensor.Wecanthinkofthistensorasamultidimensionalarraythat

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

156 Vector Calculus
collectspartialderivatives.Forexample,ifwecomputethegradientofan
m n matrix A with respect to a p q matrix B, the resulting Jacobian
× ×
wouldbe (m n) (p q),i.e.,afour-dimensionaltensor J,whoseentries
× × ×
aregivenas J =∂A /∂B .

ijkl ij kl

Since matrices represent linear mappings, we can exploit the fact that
there is a vector-space isomorphism (linear, invertible mapping) between
the space Rm×n of m n matrices and the space Rmn of mn vectors.
×
Therefore, we can re-shape our matrices into vectors of lengths mn and
pq,respectively.Thegradientusingthese mn vectorsresultsina Jacobian
Matricescanbe of size mn pq. Figure 5.7 visualizes both approaches. In practical ap-
×
transformedinto plications, it is often desirable to re-shape the matrix into a vector and

vectorsbystacking

continue working with this Jacobian matrix: The chain rule (5.48) boils

thecolumnsofthe

down to simple matrix multiplication, whereas in the case of a Jacobian

(“flattening”). tensor, we will need to pay more attention to what dimensions we need
tosumout.

**Definition (Example 5):**
Example 5.12 (Gradient of Vectors with Respect to Matrices)

Letusconsiderthefollowingexample,where
f = Ax, f RM, A RM×N, x RN (5.85)
∈ ∈ ∈
andwhereweseekthegradient df/d A.Letusstartagainbydetermining
thedimensionofthegradientas
df

RM×(M×N) . (5.86)

d A ∈
Bydefinition,thegradientisthecollectionofthepartialderivatives:
 ∂f1 
dd Af =  ∂...A  , ∂∂f Ai ∈ R1×(M×N) . (5.87)

∂f M
∂A

Tocomputethepartialderivatives,itwillbehelpfultoexplicitlywriteout
thematrixvectormultiplication:

(cid:88)
f = A x , i=1,...,M, (5.88)

i ijj
j=1

andthepartialderivativesarethengivenas
∂f
i =x . (5.89)
∂A q

This allows us to compute the partial derivatives of f with respect to a

rowof A,whichisgivenas
∂f

i = x(cid:62) R1×1×N , (5.90)

∂A ∈

$$
i,:
$$

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

5.4Gradientsof Matrices 157

i = 0(cid:62) R1×1×N (5.91)

∂A ∈

$$
k(cid:54)=i,:
$$

where we have to pay attention to the correct dimensionality. Since f

mapsonto R andeachrowof A isofsize 1 N,weobtaina 1 1 N-
× ××
sizedtensorasthepartialderivativeof f withrespecttoarowof A.

We stack the partial derivatives (5.91) and get the desired gradient
in(5.87)via
0(cid:62)
.
 . 
 . 
0(cid:62)
∂f

i = x(cid:62) R1×(M×N) . (5.92)

∂A  ∈
0(cid:62)
 
 .. 
 . 
0(cid:62)

**Definition (Example 5):**
Example 5.13 (Gradient of Matrices with Respect to Matrices)

Consideramatrix R RM×N and f : RM×N RN×N with

∈ →
f(R) = R(cid:62)R =: K RN×N , (5.93)
∈
whereweseekthegradient d K/d R.
To solve this hard problem, let us first write down what we already
know:Thegradienthasthedimensions
d K

R(N×N)×(M×N) , (5.94)

dR ∈ whichisatensor.Moreover, dK

pq R1×M×N (5.95)

d R ∈
for p,q = 1,...,N, where K is the (p,q)th entry of K = f(R). De-

noting the ith column of R by r , every entry of K is given by the dot

productoftwocolumnsof R,i.e.,

(cid:88)
K =r(cid:62)r = R R . (5.96)

pq pq mpmq
m=1

Whenwenowcomputethepartialderivative ∂Kpq weobtain

∂Kpq=(cid:88)M ∂ R R =∂ , (5.97)

$$
\partialR \partialR mpmq pqij ij m=1 ij
$$

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

158 Vector Calculus


R if j = p, p = q
iq (cid:54)
 R if j = q, p = q
∂ = ip (cid:54) . (5.98)
pqij 2R if j = p, p = q
 iq

0 otherwise
From (5.94), we know that the desired gradient has the dimension (N
×
N) (M N), and every single entry of this tensor is given by ∂

× ×
in(5.98),where p,q,j = 1,...,N and i = 1,...,M.

5.5 Useful Identities for Computing Gradients

Inthefollowing,welistsomeusefulgradientsthatarefrequentlyrequired
in a machine learning context (Petersen and Pedersen, 2012). Here, we
use tr( ) as the trace (see Definition 4.4), det( ) as the determinant (see
· ·
Section4.1)and f(X)−1 astheinverseof f(X),assumingitexists.
∂ (cid:18)∂f(X)(cid:19)(cid:62)
f(X)(cid:62) = (5.99)
∂X ∂X
∂ (cid:18)∂f(X)(cid:19)
tr(f(X)) = tr (5.100)
∂X ∂X
∂ (cid:18) ∂f(X)(cid:19)
det(f(X)) = det(f(X))tr f(X)−1 (5.101)
∂X ∂X
∂ ∂f(X)
f(X)−1 = f(X)−1 f(X)−1 (5.102)
∂X − ∂X
∂a(cid:62)X−1b
= (X−1)(cid:62)ab(cid:62)(X−1)(cid:62) (5.103)
∂X −
∂x(cid:62)a
=a(cid:62) (5.104)
∂x
∂a(cid:62)x
=a(cid:62) (5.105)
∂x
∂a(cid:62)Xb
= ab(cid:62) (5.106)
∂X
∂x(cid:62)Bx
= x(cid:62)(B + B(cid:62)) (5.107)
∂x
∂
(x As)(cid:62)W (x As) = 2(x As)(cid:62)WA forsymmetric W
∂s − − − −
(5.108)
Remark. In this book, we only cover traces and transposes of matrices.
However, we have seen that derivatives can be higher-dimensional ten-
sors,inwhichcasetheusualtraceandtransposearenotdefined.Inthese
cases,thetraceofa D D E Ftensorwouldbean E F-dimensional
× × × ×
matrix. This is a special case of a tensor contraction. Similarly, when we

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

5.6Backpropagationand Automatic Differentiation 159
“transpose” a tensor, we mean swapping the first two dimensions. Specif-
ically, in (5.99) through (5.102), we require tensor-related computations
when we work with multivariate functions f( ) and compute derivatives
·
withrespecttomatrices(andchoosenottovectorizethemasdiscussedin
Section5.4).
♦

5.6 Backpropagation and Automatic Differentiation

Agooddiscussion

In many machine learning applications, we find good model parameters about
by performing gradient descent (Section 7.1), which relies on the fact backpropagation

andthechainruleis

that we can compute the gradient of a learning objective with respect

availableatablog

to the parameters of the model. For a given objective function, we can

by Tim Vieraat

obtain the gradient with respect to the model parameters using calculus https://tinyurl.
and applying the chain rule; see Section 5.2.2. We already had a taste in com/ycfm2yrw.
Section5.3whenwelookedatthegradientofasquaredlosswithrespect
totheparametersofalinearregressionmodel.
Considerthefunction
(cid:113)
f(x) = x2 +exp(x2)+cos (cid:0)x2 +exp(x2)(cid:1) . (5.109)
By application of the chain rule, and noting that differentiation is linear,
wecomputethegradient
df = 2x +2x exp(x2) sin (cid:0)x2 +exp(x2)(cid:1)(cid:0)2x +2x exp(x2)(cid:1)
(cid:112)
dx 2 x2 +exp(x2) −
(cid:32) (cid:33)
= 2x 1 sin (cid:0)x2 +exp(x2)(cid:1) (cid:0)1+exp(x2)(cid:1) .
(cid:112)
2 x2 +exp(x2) −
(5.110)
Writing out the gradient in this explicit way is often impractical since it
often results in a very lengthy expression for a derivative. In practice,
it means that, if we are not careful, the implementation of the gradient
couldbesignificantlymoreexpensivethancomputingthefunction,which
imposes unnecessary overhead. For training deep neural network mod-
els, the backpropagation algorithm (Kelley, 1960; Bryson, 1961; Dreyfus, backpropagation
1962;Rumelhartetal.,1986)isanefficientwaytocomputethegradient
ofanerrorfunctionwithrespecttotheparametersofthemodel.

5.6.1 Gradients in a Deep Network

Anareawherethechainruleisusedtoanextremeisdeeplearning,where
thefunctionvalue y iscomputedasamany-levelfunctioncomposition
y = (f f f )(x) = f (f ( (f (x)) )), (5.111)

$$
K K−1 1 K K−1 1
$$

◦ ◦···◦ ··· ···
where x are the inputs (e.g., images), y are the observations (e.g., class
labels),andeveryfunction f , i = 1,...,K,possessesitsownparameters.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

160 Vector Calculus

Figure5.8 Forward

passinamulti-layer
neuralnetworkto x f1 f K−1 f K L
computetheloss L
asafunctionofthe
inputs x andthe

parameters Ai, bi. A0,b0 A1,b1 AK−2,b K−2 AK−1,b K−1

Wediscussthecase, In neural networks with multiple layers, we have functions fi(xi−1) =
wheretheactivation σ(A x +b )intheithlayer.Herex istheoutputoflayeri 1

$$
i−1 i−1 i−1 i−1
$$

functionsare and σ anactivationfunction,suchasthelogisticsigmoid 1 , tanh ora−

identicalineach 1+e−x

rectifiedlinearunit(Re LU).Inordertotrainthesemodels,werequirethe

layertounclutter

notation. gradient of a loss function L with respect to all model parameters Aj, bj
for j = 1,...,K. This also requires us to compute the gradient of L with
respect to the inputs of each layer. For example, if we have inputs x and
observations y andanetworkstructuredefinedby
f :=x (5.112)

$$
0
$$

f := σ (A f + b ) , i = 1,...,K, (5.113)

i i i−1 i−1 i−1

see also Figure 5.8 for a visualization, we may be interested in finding
A ,b for j = 0,...,K 1,suchthatthesquaredloss

−
L(θ) = y f (θ, x) 2 (5.114)
(cid:107) − K (cid:107)
isminimized,where θ = A ,b ,...,A ,b .

$$
0 0 K−1 K−1
$$

{ }
Toobtainthegradientswithrespecttotheparameterset θ,werequire
the partial derivatives of L with respect to the parameters θ = A , b

j jj

{ }
ofeachlayer j = 0,...,K 1.Thechainruleallowsustodeterminethe
−
Amorein-depth partialderivativesas

discussionabout

∂L ∂L ∂f
gradientsofneural =K (5.115)
networkscanbe ∂θ ∂f ∂θ

K−1 K K−1
foundin Justin

Domke’slecture ∂L ∂L ∂f ∂f

= K K−1 (5.116)

notes ∂θ ∂f ∂f ∂θ

https://tinyurl. K−2 K K−1 K−2
com/yalcxgtv.

∂L ∂L ∂f ∂f ∂f

= K K−1 K−2 (5.117)

∂θ ∂f ∂f ∂f ∂θ

$$
K−3 K K−1 K−2 K−3
$$

∂L ∂L ∂f ∂f ∂f

= K i+2i+1 (5.118)

∂θ ∂f ∂f ··· ∂f ∂θ

$$
iK K−1 i+1 i
$$

The orange terms are partial derivatives of the output of a layer with
respect to its inputs, whereas the blue terms are partial derivatives of

the output of a layer with respect to its parameters. Assuming, we have
alreadycomputedthepartialderivatives ∂L/∂θ ,thenmostofthecom-

$$
i+1
$$

putationcanbereusedtocompute ∂L/∂θ .Theadditionaltermsthatwe

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

5.6Backpropagationand Automatic Differentiation 161

Backwardpassina

x f1 f K−1 fKL multi-layerneural

networktocompute
thegradientsofthe
lossfunction.

A0,b0 A1,b1 AK−2,b K−2 AK−1,b K−1

xaby Figure5.10Simple

graphillustrating
theflowofdata
from x to y via

needtocomputeareindicatedbytheboxes.Figure5.9visualizesthatthe someintermediate

gradientsarepassedbackwardthroughthenetwork. variables a,b.

5.6.2 Automatic Differentiation

It turns out that backpropagation is a special case of a general technique
innumericalanalysiscalled automaticdifferentiation.Wecanthinkofau- automatic
tomaticdifferentationasasetoftechniquestonumerically(incontrastto differentiation
symbolically) evaluate the exact (up to machine precision) gradient of a
function by working with intermediate variables and applying the chain
rule. Automatic differentiation applies a series of elementary arithmetic Automatic
operations, e.g., addition and multiplication and elementary functions, differentiationis
e.g., sin, cos, exp, log. By applying the chain rule to these operations, the differentfrom

gradient of quite complicated functions can be computed automatically.

differentiationand

Automatic differentiation applies to general computer programs and has numerical
forwardandreversemodes.Baydinetal.(2018)giveagreatoverviewof approximationsof
automaticdifferentiationinmachinelearning. thegradient,e.g.,by

Figure 5.10 shows a simple graph representing the data flow from in-

puts x to outputs y via some intermediate variables a,b. If we were to
computethederivative dy/dx,wewouldapplythechainruleandobtain
dy dy db da
= . (5.119)
dx db da dx
Intuitively, the forward and reverse mode differ in the order of multipli- Inthegeneralcase,
cation. Due to the associativity of matrix multiplication, we can choose weworkwith

Jacobians,which

dy (cid:18)dy db (cid:19) da matrices,ortensors.
= , (5.120)
dx dbda dx
dy dy (cid:18) db da(cid:19)
= . (5.121)
dx db dadx
Equation (5.120) would be the reverse mode because gradients are prop- reversemode
agated backward through the graph, i.e., reverse to the data flow. Equa-
tion (5.121) would be the forward mode, where the gradients flow with forwardmode
thedatafromlefttorightthroughthegraph.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

162 Vector Calculus
In the following, we will focus on reverse mode automatic differentia-
tion, which is backpropagation. In the context of neural networks, where
the input dimensionality is often much higher than the dimensionality of
thelabels,thereversemodeiscomputationallysignificantlycheaperthan
theforwardmode.Letusstartwithaninstructiveexample.

**Definition (Example 5):**
Example 5.14

Considerthefunction
(cid:113)
f(x) = x2 +exp(x2)+cos (cid:0)x2 +exp(x2)(cid:1) (5.122)
from (5.109). If we were to implement a function f on a computer, we
intermediate wouldbeabletosavesomecomputationbyusingintermediatevariables:

a = x2 , (5.123)
b = exp(a) , (5.124)
c = a + b, (5.125)
d = √c, (5.126)
e = cos(c) , (5.127)
f = d + e. (5.128)

Figure5.11 exp() b √ d

Computationgraph

withinputsx, x ()2 a + c + f

functionvalues f, ·
andintermediate

variablesa,b,c,d,e. cos() e
·
This is the same kind of thinking process that occurs when applying
the chain rule. Note that the preceding set of equations requires fewer
operations than a direct implementation of the function f(x) as defined
in (5.109). The corresponding computation graph in Figure 5.11 shows
the flow of data and computations required to obtain the function value
f.
Thesetofequationsthatincludeintermediatevariablescanbethought
of as a computation graph, a representation that is widely used in imple-
mentationsofneuralnetworksoftwarelibraries.Wecandirectlycompute
the derivatives of the intermediate variables with respect to their corre-
spondinginputsbyrecallingthedefinitionofthederivativeofelementary
functions.Weobtainthefollowing:
∂a
=2x (5.129)
∂x
∂b
=exp(a) (5.130)
∂a

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

5.6Backpropagationand Automatic Differentiation 163

∂c ∂c
= 1 = (5.131)
∂a ∂b
∂d 1
= (5.132)
∂c 2√c
∂e
=sin(c) (5.133)
∂c −
∂f ∂f
=1= . (5.134)
∂d ∂e
By looking at the computation graph in Figure 5.11, we can compute
∂f/∂x byworkingbackwardfromtheoutputandobtain
∂f ∂f∂d ∂f∂e
=+ (5.135)
∂c ∂d∂c ∂e∂c
∂f ∂f∂c
= (5.136)
∂b ∂c∂b
∂f ∂f∂b ∂f∂c
=+ (5.137)
∂a ∂b∂a ∂c∂a
∂f ∂f∂a
=. (5.138)
∂x ∂a∂x
Notethatweimplicitlyappliedthechainruletoobtain ∂f/∂x.Bysubsti-
tutingtheresultsofthederivativesoftheelementaryfunctions,weget
∂f 1
=1 +1 ( sin(c)) (5.139)
∂c · 2√c · −
∂f ∂f
=1 (5.140)
∂b ∂c·
∂f∂f ∂f
= exp(a)+ 1 (5.141)
∂a ∂b ∂c·
∂f ∂f
= 2x. (5.142)
∂x ∂a·
By thinking of each of the derivatives above as a variable, we observe
that the computation required for calculating the derivative is of similar
complexityasthecomputationofthefunctionitself.Thisisquitecounter-
intuitive since the mathematical expression for the derivative ∂f (5.110)

issignificantlymorecomplicatedthanthemathematicalexpressionofthe
function f(x) in(5.109).

Automaticdifferentiationisaformalizationof Example5.14.Letx ,...,x

$$
1 d
$$

betheinputvariablestothefunction,x ,...,x betheintermediate

$$
d+1 D−1
$$

variables,andx theoutputvariable.Thenthecomputationgraphcanbe

expressedasfollows:
For i = d +1,...,D : x = g (x ) , (5.143)

$$
i i Pa(xi)
$$

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

164 Vector Calculus
wherethe g ( ) areelementaryfunctionsand x aretheparentnodes

$$
i · Pa(xi)
$$

of the variable x in the graph. Given a function defined in this way, we

canusethechainruletocomputethederivativeofthefunctioninastep-
by-stepfashion.Recallthatbydefinition f = x andhence

∂f
= 1 . (5.144)
∂x

Forothervariables x ,weapplythechainrule

∂f= (cid:88) ∂f∂xj= (cid:88) ∂f∂gj, (5.145)
∂x ∂x∂x ∂x∂x

$$
i ji ji xj:xi\inPa(xj) xj:xi\inPa(xj)
$$

where Pa(x ) is the set of parent nodes of x in the computation graph.

Auto-differentiation Equation(5.143)istheforwardpropagationofafunction,whereas(5.145)
inreversemode is the backpropagation of the gradient through the computation graph.

Forneuralnetworktraining,webackpropagatetheerroroftheprediction

withrespecttothelabel.
Theautomaticdifferentiationapproachaboveworkswheneverwehave
a function that can be expressed as a computation graph, where the ele-
mentaryfunctionsaredifferentiable.Infact,thefunctionmaynotevenbe
a mathematical function but a computer program. However, not all com-
puterprogramscanbeautomaticallydifferentiated,e.g.,ifwecannotfind
differential elementary functions. Programming structures, such as for
loopsand if statements,requiremorecareaswell.

5.7 Higher-Order Derivatives

So far, we have discussed gradients, i.e., first-order derivatives. Some-
times,weareinterestedinderivativesofhigherorder,e.g.,whenwewant
to use Newton’s Method for optimization, which requires second-order
derivatives (Nocedal and Wright, 2006). In Section 5.1.1, we discussed
the Taylor series to approximate functions using polynomials. In the mul-
tivariate case, we can do exactly the same. In the following, we will do
exactlythis.Butletusstartwithsomenotation.
Consider a function f : R2 R of two variables x,y. We use the
→
followingnotationforhigher-orderpartialderivatives(andforgradients):
∂2f isthesecondpartialderivativeof f withrespectto x.

∂nf isthe nthpartialderivativeof f withrespectto x.

∂2f = ∂ (cid:0)∂f (cid:1) is the partial derivative obtained by first partial differ-

∂y∂x ∂y ∂x

entiatingwithrespectto x andthenwithrespectto y.
∂2f is the partial derivative obtained by first partial differentiating by

y andthen x.
Hessian The Hessian isthecollectionofallsecond-orderpartialderivatives.

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

5.8Linearizationand Multivariate Taylor Series 165

Figure5.12 Linear

approximationofa
function.The
1 f(x) originalfunction f
islinearizedat
0 x0 = −2 usinga

)x first-order Taylor
(
f seriesexpansion.

−1 f(x0) f(x0)+ f0(x0)(x − x0)
2
−
4 2 0 2 4
− −
x

If f(x,y) isatwice(continuously)differentiablefunction,then
∂2f ∂2f
=, (5.146)
∂x∂y ∂y∂x
i.e., the order of differentiation does not matter, and the corresponding
Hessianmatrix Hessianmatrix
 ∂2f ∂2f 
 ∂x2 ∂x∂y
H=  (5.147)
 ∂2f ∂2f 
∂x∂y ∂y2
issymmetric.The Hessianisdenotedas 2 f(x,y).Generally,for x Rn
∇x,y ∈
and f : Rn R, the Hessian is an n n matrix. The Hessian measures
→ ×
thecurvatureofthefunctionlocallyaround (x,y).
Remark (Hessian of a Vector Field). If f : Rn Rm is a vector field, the
→
Hessianisan (m n n)-tensor.
×× ♦

5.8 Linearization and Multivariate Taylor Series

Thegradient f ofafunction f isoftenusedforalocallylinearapproxi-
∇
mationof f around x :

$$
0
$$

f(x) f(x )+( f)(x )(x x ). (5.148)

$$
0 x 0 0
$$

≈ ∇ −
Here ( f)(x ) is the gradient of f with respect to x, evaluated at x .

$$
x_{0} 0
$$

∇
Figure5.12illustratesthelinearapproximationofafunction f ataninput
x . The original function is approximated by a straight line. This approx-

$$
0
$$

imation is locally accurate, but the farther we move away from x the

$$
0
$$

worsetheapproximationgets.Equation(5.148)isaspecialcaseofamul-
tivariate Taylor series expansion of f at x , where we consider only the

$$
0
$$

first two terms. We discuss the more general case in the following, which
willallowforbetterapproximations.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

166 Vector Calculus

| col_0 | col_1 |
| --- | --- |
|  |  |
|  |  |
|  |  |
|  |  |
|  |  |


| col_0 | col_1 | col_2 | col_3 | col_4 |
| --- | --- | --- | --- | --- |
|  |  |  |  |  |


| col_0 | col_1 | col_2 | col_3 |
| --- | --- | --- | --- |
|  |  |  |  |
|  |  |  |  |
|  |  |  |  |
|  |  |  |  |
|  |  |  |  |
|  |  |  |  |


| col_0 | col_1 |
| --- | --- |
|  |  |
|  |  |
|  |  |
|  |  |


| col_0 | col_1 |
| --- | --- |
|  |  |
|  |  |
|  |  |
|  |  |


Visualizingouter
products.Outer
productsofvectors
increasethe
dimensionalityof
thearrayby1per
term.(a)Theouter (a)Givenavector δ ∈ R4,weobtaintheouterproduct δ2 := δ ⊗ δ = δδ(cid:62) ∈
productoftwo R4×4 asamatrix.
vectorsresultsina
matrix;(b)the
outerproductof
threevectorsyields
athird-ordertensor.

| col_0 | col_1 | col_2 | col_3 | col_4 | col_5 | col_6 | col_7 | col_8 | col_9 | col_10 | col_11 | col_12 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
|  |  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |  |


| col_0 | col_1 | col_2 | col_3 | col_4 | col_5 | col_6 |
| --- | --- | --- | --- | --- | --- | --- |
|  |  |  |  |  |  |  |


| col_0 | col_1 |
| --- | --- |
|  |  |
|  |  |
|  |  |
|  |  |


| col_0 | col_1 |
| --- | --- |
|  |  |
|  |  |
|  |  |
|  |  |


| col_0 | col_1 |
| --- | --- |
|  |  |
|  |  |
|  |  |
|  |  |


| col_0 | col_1 |
| --- | --- |
|  |  |
|  |  |
|  |  |
|  |  |


(b) An outer product δ3 := δ ⊗ δ ⊗ δ ∈ R4×4×4 results in a third-order tensor (“three-
dimensionalmatrix”),i.e.,anarraywiththreeindexes.

**Definition (Definition 5):**
Definition 5.7 (Multivariate Taylor Series). Weconsiderafunction

f:RD R (5.149)
→
x f(x), x RD, (5.150)
(cid:55)→ ∈
that is smooth at x . When we define the difference vector δ := x x ,

$$
0 0
$$

−
multivariate Taylor the multivariate Taylorseries of f at (x0) isdefinedas

f(x) = (cid:88)∞ Dxkf(x0)δk , (5.151)
k!

$$
k=0
$$

where Dkf(x ) is the k-th (total) derivative of f with respect to x, eval-

$$
x 0
$$

uatedat x .

$$
0
$$

Taylorpolynomial Definition 5.8 (Taylor Polynomial). The Taylorpolynomial ofdegree n of

f at x containsthefirst n +1 componentsoftheseriesin(5.151)andis

$$
0
$$

definedas
T (x) = (cid:88)n Dxkf(x0)δk . (5.152)
n k!

$$
k=0
$$

In (5.151) and (5.152), we used the slightly sloppy notation of δk,
which is not defined for vectors x RD, D > 1, and k > 1. Note that
Avectorcanbe both Dkf and δk are k-th order tensors,∈ i.e., k-dimensional arrays. The

x
implementedasa ktimes

one-dimensional kth-order tensor δk R (cid:122)D×D(cid:125)(cid:124)×...×D(cid:123) is obtained as a k-fold outer product,
array,amatrixasa ∈
two-dimensional denotedby ,ofthevectorδ RD.Forexample,
⊗ ∈

δ2 := δ δ = δδ(cid:62) , δ2[i,j] = δ[i]δ[j] (5.153)
⊗

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

5.8Linearizationand Multivariate Taylor Series 167
δ3 := δ δ δ , δ3[i,j,k] = δ[i]δ[j]δ[k] . (5.154)
⊗ ⊗
Figure 5.13 visualizes two such outer products. In general, we obtain the
terms

(cid:88) (cid:88)
Dkf(x )δk = Dkf(x )[i ,...,i ]δ[i ] δ[i ] (5.155)

$$
x 0 ··· x 0 1 k 1··· k i_{1}=1 ik=1
$$

inthe Taylorseries,where Dkf(x )δk contains k-thorderpolynomials.

$$
x 0
$$

Now that we defined the Taylor series for vector fields, let us explicitly
write down the first terms Dkf(x )δk of the Taylor series expansion for

$$
x 0
$$

k = 0,..., 3 and δ := x x :

0
− np.einsum(
k = 0 : D0f(x )δ0 = f(x ) R (5.156) ’i,i’,Df1,d)

x 0 0∈
np.einsum(
D
(cid:88) ’ij,i,j’,
k = 1 : D1f(x )δ1 = f(x ) δ = f(x )[i]δ[i] R (5.157)

x 0 (cid:124)∇x(cid:123)(cid:122)0(cid:125)(cid:124)(cid:123)(cid:122)(cid:125) ∇x 0 ∈ Df2,d,d)
1×D D×1 i=1 np.einsum(

k = 2 : D2f(x )δ2 = tr(cid:0) H(x ) δ δ(cid:62) (cid:1) = δ(cid:62)H(x )δ (5.158) ’ijk,i,j,k’,

$$
x_{0} 0 0 Df_{3},d,d,d)
$$

(cid:124) (cid:123)(cid:122) (cid:125)(cid:124)(cid:123)(cid:122)(cid:125)(cid:124)(cid:123)(cid:122)(cid:125)

D×D D×1 1×D
D D

(cid:88) (cid:88)
= H[i,j]δ[i]δ[j] R (5.159)
∈

i=1 j=1 DDD

(cid:88) (cid:88) (cid:88)
k = 3 : D3f(x )δ3 = D3f(x )[i,j,k]δ[i]δ[j]δ[k] R

$$
x_{0} x_{0} \in i=1 j=1 k=1
$$

(5.160)
Here, H(x ) isthe Hessianof f evaluatedat x .

$$
0 0
$$

**Definition (Example 5):**
Example 5.15 (Taylor Series Expansion of a Function with Two Vari-
ables)

Considerthefunction
f(x,y) = x2 +2xy + y3 . (5.161)
We want to compute the Taylor series expansion of f at (x ,y ) = (1, 2).

$$
0 0
$$

Before we start, let us discuss what to expect: The function in (5.161) is
a polynomial of degree 3. We are looking for a Taylor series expansion,
which itself is a linear combination of polynomials. Therefore, we do not
expect the Taylor series expansion to contain terms of fourth or higher
order to express a third-order polynomial. This means that it should be
sufficienttodeterminethefirstfourtermsof(5.151)foranexactalterna-
tiverepresentationof(5.161).
To determine the Taylor series expansion, we start with the constant
termandthefirst-orderderivatives,whicharegivenby
f(1, 2) = 13 (5.162)

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

168 Vector Calculus

∂f ∂f
= 2x +2y = (1, 2) = 6 (5.163)
∂x ⇒∂x
∂f ∂f
= 2x +3y2 = (1, 2) = 14 . (5.164)
∂y ⇒∂y
Therefore,weobtain
(cid:104) (cid:105)
D1 f(1, 2) = f(1, 2) = ∂f (1, 2) ∂f (1, 2) = (cid:2)6 14(cid:3) R1×2

x,y ∇x,y ∂x ∂y ∈

(5.165)
suchthat
Dx,y1 f(1, 2)δ = (cid:2)6 14(cid:3) (cid:20)x − 1(cid:21) = 6(x 1)+14(y 2) . (5.166)
1! y2 − −
−
Note that D1 f(1, 2)δ contains only linear terms, i.e., first-order polyno-

mials.
Thesecond-orderpartialderivativesaregivenby
∂2f ∂2f
= 2 = (1, 2) = 2 (5.167)
∂x2 ⇒∂x2
∂2f ∂2f
= 6y = (1, 2) = 12 (5.168)
∂y2 ⇒ ∂y2
∂2f ∂2f
= 2 = (1, 2) = 2 (5.169)
∂y∂x ⇒∂y∂x
∂2f ∂2f
= 2 = (1, 2) = 2 . (5.170)
∂x∂y ⇒∂x∂y
When we collect the second-order partial derivatives, we obtain the Hes-
sian
(cid:34) ∂2f ∂2f (cid:35) (cid:20) (cid:21)
2 2
H= ∂x2 ∂x∂y = , (5.171)

∂2f ∂2f 2 6y
∂y∂x ∂y2

suchthat
(cid:20) (cid:21)
2 2
H(1, 2) = R2×2 . (5.172)
2 12 ∈
Therefore,thenexttermofthe Taylor-seriesexpansionisgivenby
D2 f(1, 2) 1
x,y δ2 = δ(cid:62)H(1, 2)δ (5.173a)
2! 2
(cid:20) (cid:21)(cid:20) (cid:21)
1(cid:2) (cid:3) 2 2 x 1
= x 1 y 2 − (5.173b)
2 − − 2 12 y 2
−
=(x 1)2+2(x 1)(y 2)+6(y 2)2. (5.173c)
− − − −
Here, D2 f(1, 2)δ2 containsonlyquadraticterms,i.e.,second-orderpoly-

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

5.8Linearizationand Multivariate Taylor Series 169

Thethird-orderderivativesareobtainedas
(cid:104) (cid:105)

$$
D_{3} f = \partialH \partialH R_{2}\times_{2}\times_{2} , x,y \partialx \partialy \in \partialH (cid:34) \partial_{3}f \partial_{3}f (cid:35)
$$ ((5.174))

D3 f[:, :, 1] = = ∂x3 ∂x2∂y , (5.175)

x,y ∂x ∂3f ∂3f
∂x∂y∂x ∂x∂y2
∂H (cid:34) ∂3f ∂3f (cid:35)

D3 f[:,:,2]= = ∂y∂x2 ∂y∂x∂y . (5.176)

x,y ∂y ∂3f ∂3f
∂y2∂x ∂y3

Since most second-order partial derivatives in the Hessian in (5.171) are
constant,theonlynonzerothird-orderpartialderivativeis
∂3f ∂3f
= 6 = (1, 2) = 6 . (5.177)
∂y3 ⇒ ∂y3
Higher-order derivatives and the mixed derivatives of degree 3 (e.g.,
∂f3 )vanish,suchthat

(cid:20) (cid:21) (cid:20) (cid:21)
0 0 0 0
D3 f[:, :, 1] = , D3 f[:, :, 2] = (5.178)
x,y 00 x,y 06
and
D3 f(1, 2)
x,y δ3 = (y 2)3 , (5.179)
3! −
which collects all cubic terms of the Taylor series. Overall, the (exact)
Taylorseriesexpansionof f at (x ,y ) = (1, 2) is

$$
0 0
$$

D2 f(1, 2) D3 f(1, 2)
f(x) = f(1, 2)+ D1 f(1, 2)δ + x,y δ2 + x,y δ3
x,y 2! 3!
(5.180a)
∂f(1, 2) ∂f(1, 2)
=f(1,2)+ (x 1)+ (y 2)
∂x − ∂y −
1 (cid:18)∂2f(1, 2) ∂2f(1, 2)
+ (x 1)2+ (y 2)2
2! ∂x2 − ∂y2 −
∂2f(1, 2) (cid:19) 1 ∂3f(1, 2)
+2 (x 1)(y 2) + (y 2)3 (5.180b)
∂x∂y − − 6 ∂y3 −
=13+6(x 1)+14(y 2)
− −
+(x 1)2+6(y 2)2+2(x 1)(y 2)+(y 2)3. (5.180c)
− − − − −
In this case, we obtained an exact Taylor series expansion of the polyno-
mialin(5.161),i.e.,thepolynomialin(5.180c)isidenticaltotheoriginal
polynomial in (5.161). In this particular example, this result is not sur-
prising since the original function was a third-order polynomial, which
we expressed through a linear combination of constant terms, first-order,
second-order,andthird-orderpolynomialsin(5.180c).

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

170 Vector Calculus

5.9 Further Reading

Further details of matrix differentials, along with a short review of the
required linear algebra, can be found in Magnus and Neudecker (2007).
Automaticdifferentiationhashadalonghistory,andwereferto Griewank
and Walther (2003), Griewank and Walther (2008), and Elliott (2009)
andthereferencestherein.
In machine learning (and other disciplines), we often need to compute
expectations,i.e.,weneedtosolveintegralsoftheform
(cid:90)
E [f(x)] = f(x)p(x)dx . (5.181)

Even if p(x) is in a convenient form (e.g., Gaussian), this integral gen-
erally cannot be solved analytically. The Taylor series expansion of f is
(cid:0) (cid:1)
one way of finding an approximate solution: Assuming p(x) = µ, Σ
N
is Gaussian, then the first-order Taylor series expansion around µ locally
linearizes the nonlinear function f. For linear functions, we can compute
themean(andthecovariance)exactlyif p(x) is Gaussiandistributed(see
extended Kalman Section 6.5). This property is heavily exploited by the extended Kalman
filter filter (Maybeck, 1979) for online state estimation in nonlinear dynami-
cal systems (also called “state-space models”). Other deterministic ways
unscentedtransform toapproximatetheintegralin(5.181)arethe unscentedtransform (Julier
Laplace and Uhlmann,1997),whichdoesnotrequireanygradients,orthe Laplace
approximation approximation(Mac Kay,2003;Bishop,2006;Murphy,2012),whichuses
asecond-order Taylorseriesexpansion(requiringthe Hessian)foralocal
Gaussianapproximationof p(x) arounditsmode.

5.1 Computethederivative f(cid:48)(x) for
f(x)=log(x4)sin(x3) .
5.2 Computethederivative f(cid:48)(x) ofthelogisticsigmoid
1
f(x)= .
1+exp(−x)
5.3 Computethederivative f(cid:48)(x) ofthefunction
f(x)=exp(− 1 (x − µ)2) ,
2σ2
where µ, σ ∈ R areconstants.
5.4 Compute the Taylor polynomials Tn, n = 0,...,5 of f(x) = sin(x)+cos(x)
at x =0.
0

5.5 Considerthefollowingfunctions:
f (x)=sin(x )cos(x ) , x ∈ R2
1 1 2
f (x, y)= x(cid:62)y , x, y ∈ Rn
2
f (x)= xx(cid:62) , x ∈ Rn
3

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

Exercises 171
a. Whatarethedimensionsof ∂fi ?

b. Computethe Jacobians.
5.6 Differentiate f withrespectto t and g withrespectto X,where
f(t)=sin(log(t(cid:62)t)) , t ∈ RD
g(X)= tr(AXB) , A ∈ RD×E, X ∈ RE×F , B ∈ RF×D ,
wheretrdenotesthetrace.
5.7 Computethederivatives df/dx ofthefollowingfunctionsbyusingthechain
rule.Providethedimensionsofeverysinglepartialderivative.Describeyour
stepsindetail.
a.
f(z)=log(1+ z) , z = x(cid:62)x , x ∈ RD
b.
f(z)=sin(z) , z = Ax + b , A ∈ RE×D, x ∈ RD, b ∈ RE
where sin(·) isappliedtoeveryelementof z.
5.8 Compute the derivatives df/dx of the following functions. Describe your
stepsindetail.
a. Usethechainrule.Providethedimensionsofeverysinglepartialderiva-
tive.
f(z)=exp(−1z)
2
z = g(y)= y(cid:62)S−1y
y = h(x)= x − µ
where x, µ ∈ RD, S ∈ RD×D.
b.
f(x)= tr(xx(cid:62) + σ2I) , x ∈ RD
Heretr(A) isthetraceof A,i.e.,thesumofthediagonalelements A .
ii

Hint:Explicitlywriteouttheouterproduct.
c. Usethechainrule.Providethedimensionsofeverysinglepartialderiva-
tive.Youdonotneedtocomputetheproductofthepartialderivatives
explicitly.
f =tanh(z) ∈ RM
z = Ax + b, x ∈ RN, A ∈ RM×N, b ∈ RM.
Here, tanh isappliedtoeverycomponentof z.
5.9 Wedefine
g(z, ν):=log p(x, z) − log q(z, ν)
z := t((cid:15), ν)
fordifferentiablefunctions p,q,t.Byusingthechainrule,computethegra-
dient
d
g(z, ν) .
dν

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

## 6 Probability and Distributions

### Content

Probability, loosely speaking, concerns the study of uncertainty. Probabil-
itycanbethoughtofasthefractionoftimesaneventoccurs,orasadegree
ofbeliefaboutanevent.Wethenwouldliketousethisprobabilitytomea-
sure the chance of something occurring in an experiment. As mentioned
in Chapter1,weoftenquantifyuncertaintyinthedata,uncertaintyinthe
machine learning model, and uncertainty in the predictions produced by
randomvariable themodel.Quantifyinguncertaintyrequirestheideaofarandomvariable,
whichisafunctionthatmapsoutcomesofrandomexperimentstoasetof
properties that we are interested in. Associated with the random variable
is a function that measures the probability that a particular outcome (or
probability setofoutcomes)willoccur;thisiscalledthe probabilitydistribution.
distribution Probability distributions are used as a building block for other con-
cepts,suchasprobabilisticmodeling(Section8.4),graphicalmodels(Sec-
tion8.5),andmodelselection(Section8.6).Inthenextsection,wepresent
the three concepts that define a probability space (the sample space, the
events, and the probability of an event) and how they are related to a
fourth concept called the random variable. The presentation is deliber-
ately slightly hand wavy since a rigorous presentation may occlude the
intuitionbehindtheconcepts.Anoutlineoftheconceptspresentedinthis
chapterareshownin Figure6.1.

6.1 Construction of a Probability Space

The theory of probability aims at defining a mathematical structure to
describe random outcomes of experiments. For example, when tossing a
singlecoin,wecannotdeterminetheoutcome,butbydoingalargenum-
ber of coin tosses, we can observe a regularity in the average outcome.
Using this mathematical structure of probability, the goal is to perform
automated reasoning, and in this sense, probability generalizes logical
reasoning(Jaynes,2003).

6.1.1 Philosophical Issues

When constructing automated reasoning systems, classical Boolean logic
doesnotallowustoexpresscertainformsofplausiblereasoning.Consider
172
Thismaterialwillbepublishedby Cambridge University Pressas Mathematicsfor Machine Learn-
ing by Marc Peter Deisenroth,A.Aldo Faisal,and Cheng Soon Ong.Thispre-publicationversionis
freetoviewanddownloadforpersonaluseonly.Notforre-distribution,re-saleoruseinderiva-
tiveworks. (cid:13)c by M.P.Deisenroth,A.A.Faisal,and C.S.Ong,2019. https://mml-book.com.

6.1Constructionofa Probability Space 173

Figure6.1 Amind

Mean Variance Bayes’Theorem
mapoftheconcepts
relatedtorandom
variablesand
probability
distributions,as
Chapter9 describedinthis
Summarystatistics Productrule Sumrule Regression
chapter.
Property
Example
Randomvariable
Transformations Gaussian
&distribution
Pro Example Dimensionality Chapter10reduction

Independencearity rty Bernoulli

mil
Si Sufficientstatistics

ju Chapter11
Finite gate Densityestimation

Innerproduct Beta
Exponentialfamily

the following scenario: We observe that A is false. We find B becomes
less plausible, although no conclusion can be drawn from classical logic.
We observe that B is true. It seems A becomes more plausible. We use
this form of reasoning daily. We are waiting for a friend, and consider
threepossibilities:H1,sheisontime;H2,shehasbeendelayedbytraffic;
and H3, she has been abducted by aliens. When we observe our friend
is late, we must logically rule out H1. We also tend to consider H2 to be
morelikely,thoughwearenotlogicallyrequiredtodoso.Finally,wemay
consider H3 to be possible, but we continue to consider it quite unlikely.
How do we conclude H2 is the most plausible answer? Seen in this way, “Forplausible
probabilitytheorycanbeconsideredageneralizationof Booleanlogic.In reasoningitis

necessarytoextend

thecontextofmachinelearning,itisoftenappliedinthiswaytoformalize

thediscretetrueand

thedesignofautomatedreasoningsystems.Furtherargumentsabouthow

falsevaluesoftruth

probability theory is the foundation of reasoning systems can be found tocontinuous
in Pearl(1988). plausibilities”
The philosophical basis of probability and how it should be somehow (Jaynes,2003).
relatedtowhatwethinkshouldbetrue(inthelogicalsense)wasstudied
by Cox (Jaynes, 2003). Another way to think about it is that if we are
precise about our common sense we end up constructing probabilities.
E. T. Jaynes (1922–1998) identified three mathematical criteria, which
mustapplytoallplausibilities:
1. Thedegreesofplausibilityarerepresentedbyrealnumbers.
2. Thesenumbersmustbebasedontherulesofcommonsense.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

174 Probability and Distributions
3. The resulting reasoning must be consistent, with the three following
meanings of the word “consistent”:
(a) Consistency or non-contradiction: When the same result can be
reached through different means, the same plausibility value must
be found in all cases.
(b) Honesty: All available data must be taken into account.
(c) Reproducibility: If our state of knowledge about two problems are
the same, then we must assign the same degree of plausibility to
both of them.
The Cox–Jaynes theorem proves these plausibilities to be sufficient to
define the universal mathematical rules that apply to plausibility p, up to
transformation by an arbitrary monotonic function. Crucially, these rules
are the rules of probability.
Remark. In machine learning and statistics, there are two major interpre￾
tations of probability: the Bayesian and frequentist interpretations (Bishop,
2006; Efron and Hastie, 2016). The Bayesian interpretation uses probabil￾
ity to specify the degree of uncertainty that the user has about an event. It
is sometimes referred to as “subjective probability” or “degree of belief”.
The frequentist interpretation considers the relative frequencies of events
of interest to the total number of events that occurred. The probability of
an event is defined as the relative frequency of the event in the limit when
one has infinite data. ♦
Some machine learning texts on probabilistic models use lazy notation
and jargon, which is confusing. This text is no exception. Multiple distinct
concepts are all referred to as “probability distribution”, and the reader
has to often disentangle the meaning from the context. One trick to help
make sense of probability distributions is to check whether we are trying
to model something categorical (a discrete random variable) or some￾
thing continuous (a continuous random variable). The kinds of questions
we tackle in machine learning are closely related to whether we are con￾
sidering categorical or continuous models.

6.1.2 Probability and Random Variables

There are three distinct ideas that are often confused when discussing
probabilities. First is the idea of a probability space, which allows us to
quantify the idea of a probability. However, we mostly do not work directly
with this basic probability space. Instead, we work with random variables
(the second idea), which transfers the probability to a more convenient
(often numerical) space. The third idea is the idea of a distribution or law
associated with a random variable. We will introduce the first two ideas
in this section and expand on the third idea in Section 6.2.
Modern probability is based on a set of axioms proposed by Kolmogorov

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

6.1Constructionofa Probability Space 175
(Grinstead and Snell, 1997; Jaynes, 2003) that introduce the three con-
cepts of sample space, event space, and probability measure. The prob-
ability space models a real-world process (referred to as an experiment)
withrandomoutcomes.

The sample space Ω

The sample space is the set of all possible outcomes of the experiment, samplespace
usually denoted by Ω. For example, two successive coin tosses have
a sample space of hh, tt, ht, th , where “h” denotes “heads” and “t”
{ }
denotes“tails”.

The event space

A
The event space is the space of potential results of the experiment. A eventspace
subset A of the sample space Ω is in the event space if at the end
A
oftheexperimentwecanobservewhetheraparticularoutcomeω Ω
∈
is in A. The event space is obtained by considering the collection of
A
subsets of Ω, and for discrete probability distributions (Section 6.2.1)
isoftenthepowersetof Ω.
A

The probability P

Witheachevent A ,weassociateanumber P (A) thatmeasuresthe
∈ A
probability or degree of belief that the event will occur. P(A) is called
the probability of A. probability
The probability of a single event must lie in the interval [0, 1], and the
total probability over all outcomes in the sample space Ω must be 1, i.e.,
P (Ω) = 1.Givenaprobabilityspace (Ω, ,P ),wewanttouseittomodel
A
somereal-worldphenomenon.Inmachinelearning,weoftenavoidexplic-
itlyreferringtotheprobabilityspace,butinsteadrefertoprobabilitieson
quantities of interest, which we denote by . In this book, we refer to
T T
as the target space and refer to elements of as states. We introduce a targetspace
T
function X : Ω thattakesanelementof Ω (anoutcome)andreturns
→ T
aparticularquantityofinterest x,avaluein .Thisassociation/mapping
T
from Ω to iscalleda randomvariable.Forexample,inthecaseoftossing randomvariable
T
two coins and counting the number of heads, a random variable X maps
to the three possible outcomes: X(hh) = 2, X(ht) = 1, X(th) = 1, and
X(tt) = 0.Inthisparticularcase, = 0, 1, 2 ,anditistheprobabilities
T { }
onelementsof thatweareinterestedin.Forafinitesamplespace Ωand Thename“random
T
finite , the function corresponding to a random variable is essentially a variable”isagreat
lookup T table. For any subset S , we associate P (S) [0,1] (the sourceof

⊆T ∈ misunderstanding
probability) to a particular event occurring corresponding to the random

variable X. Example 6.1 provides a concrete illustration of the terminol- randomnorisita
ogy. variable.Itisa

Remark. The aforementioned sample space Ω unfortunately is referred
to by different names in different books. Another common name for Ω
is “state space” (Jacod and Protter, 2004), but state space is sometimes
reserved for referring to states in a dynamical system (Hasselblatt and

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

176 Probability and Distributions
Katok, 2003). Other names sometimes used to describe Ω are: “sample
description space”, “possibility space,” and “event space”. ♦

**Definition (Example 6):**
Example 6.1

This toy example is We assume that the reader is already familiar with computing probabil￾
essentially a biased ities of intersections and unions of sets of events. A gentler introduction

coin flip example.

to probability with many examples can be found in chapter 2 of Walpole
et al. (2011).
Consider a statistical experiment where we model a funfair game con￾
sisting of drawing two coins from a bag (with replacement). There are
coins from USA (denoted as $) and UK (denoted as £) in the bag, and
since we draw two coins from the bag, there are four outcomes in total.
The state space or sample space Ω of this experiment is then ($, $), ($,
£), (£, $), (£, £). Let us assume that the composition of the bag of coins is
such that a draw returns at random a $ with probability 0.3.
The event we are interested in is the total number of times the repeated
draw returns $. Let us define a random variable X that maps the sample
space Ω to T which denotes the number of times we draw $ out of the
,
bag. We can see from the preceding sample space we can get zero $, one $,
or two $s, and therefore T = {0, 1, 2}. The random variable X (a function
or lookup table) can be represented as a table like the following:
X(($,$)) 2 (6.1)
=
X(($,£)) 1 (6.2)
=
X((£,$)) 1 (6.3)
=
X((£,£)) 0 (6.4)
= .
Since we return the first coin we draw before drawing the second, this
implies that the two draws are independent of each other, which we will
discuss in Section 6.4.5. Note that there are two experimental outcomes,
which map to the same event, where only one of the draws returns $.
Therefore, the probability mass function (Section 6.2.1) of X is given by
P(X 2) P(($,$))
= =
P($) P($)
= ·
0.3 0.3 0.09 (6.5)
= · =
P(X = 1) = P(($, £) ∪ (£, $))
= P(($, £)) + P((£, $))
= 0.3 · (1 − 0.3) + (1 − 0.3) · 0.3 = 0.42 (6.6)
P(X 0) P((£,£))
= =
P(£) P(£)
= ·
(1 0.3) (1 0.3) 0.49 (6.7)
= − · − = .

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

6.1Constructionofa Probability Space 177
In the calculation, we equated two different concepts, the probability
of the output of X and the probability of the samples in Ω. For example,
in (6.7) we say P(X = 0) = P((£,£)). Consider the random variable
X : Ω and a subset S (for example, a single element of ,
→T ⊆T T
such as the outcome that one head is obtained when tossing two coins).
Let X−1(S) bethepre-imageof S by X,i.e.,thesetofelementsof Ω that
map to S under X; ω Ω : X(ω) S . One way to understand the
{ ∈ ∈ }
transformation of probability from events in Ω via the random variable
X is to associate it with the probability of the pre-image of S (Jacod and
Protter,2004).For S ,wehavethenotation
⊆ T
P (S) = P (X S) = P (X−1(S)) = P ( ω Ω : X(ω) S ) . (6.8)

∈ {∈ ∈}
Theleft-handsideof(6.8)istheprobabilityofthesetofpossibleoutcomes
(e.g.,numberof $ =1)thatweareinterestedin.Viatherandomvariable
X, which maps states to outcomes, we see in the right-hand side of (6.8)
thatthisistheprobabilityofthesetofstates(in Ω)thathavetheproperty
(e.g., $£, £$). We say that a random variable X is distributed according
to a particular probability distribution P , which defines the probability

mapping between the event and the probability of the outcome of the
randomvariable.Inotherwords,thefunction P orequivalently P X−1

◦
isthe law or distribution ofrandomvariable X. law

Remark. Thetargetspace,thatis,therange oftherandomvariable X,
T
isusedtoindicatethekindofprobabilityspace,i.e.,a randomvariable.
T
When is finite or countably infinite, this is called a discrete random
T
variable(Section6.2.1).Forcontinuousrandomvariables(Section6.2.2),
weonlyconsider = R or = RD.
TT ♦

6.1.3 Statistics

Probabilitytheoryandstatisticsareoftenpresentedtogether,buttheycon-
cerndifferentaspectsofuncertainty.Onewayofcontrastingthemisbythe
kinds of problemsthat are considered. Using probability,we can consider
a model of some process, where the underlying uncertainty is captured
by random variables, and we use the rules of probability to derive what
happens. In statistics, we observe that something has happened and try
tofigureouttheunderlyingprocessthatexplainstheobservations.Inthis
sense, machine learning is close to statistics in its goals to construct a
modelthatadequatelyrepresentstheprocessthatgeneratedthedata.We
can use the rules of probability to obtain a “best-fitting” model for some
data.
Another aspect of machine learning systems is that we are interested
in generalization error (see Chapter 8). This means that we are actually
interested in the performance of our system on instances that we will
observe in future, which are not identical to the instances that we have

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

178 Probabilityand Distributions
seen so far. This analysis of future performance relies on probability and
statistics, most of which is beyond what will be presented in this chapter.
The interested reader is encouraged to look at the books by Boucheron
etal.(2013)and Shalev-Shwartzand Ben-David(2014).Wewillseemore
aboutstatisticsin Chapter8.

6.2 Discrete and Continuous Probabilities

Let us focus our attention on ways to describe the probability of an event
asintroducedin Section6.1.Dependingonwhetherthetargetspaceisdis-
crete or continuous, the natural way to refer to distributions is different.
When the target space is discrete, we can specify the probability that a
T
randomvariable X takesaparticularvalue x ,denotedas P (X = x).
∈ T
The expression P(X = x) for a discrete random variable X is known as
probabilitymass theprobabilitymassfunction.Whenthetargetspace iscontinuous,e.g.,
T
function therealline R,itismorenaturaltospecifytheprobabilitythatarandom
variable X is in an interval, denoted by P(a (cid:54) X (cid:54) b) for a < b. By con-
vention, we specify the probability that a random variable X is less than
aparticularvalue x,denotedby P (X (cid:54) x).Theexpression P (X (cid:54) x) for
cumulative a continuous random variable X is known as the cumulative distribution
distributionfunction function. We will discuss continuous random variables in Section 6.2.2.
We will revisit the nomenclature and contrast discrete and continuous
randomvariablesin Section6.2.3.
univariate Remark. Wewillusethephrase univariate distributiontorefertodistribu-
tions of a single random variable (whose states are denoted by non-bold
x). We will refer to distributions of more than one random variable as
multivariate multivariate distributions, and will usually consider a vector of random
variables(whosestatesaredenotedbybold x).
♦

6.2.1 Discrete Probabilities

When the target space is discrete, we can imagine the probability distri-
bution of multiple random variables as filling out a (multidimensional)
array of numbers. Figure 6.2 shows an example. The target space of the
joint probability is the Cartesian product of the target spaces of each of
jointprobability the random variables. We define the joint probability as the entry of both
valuesjointly
n
P(X = x ,Y = y ) = ij , (6.9)

where n is the number of events with state x and y and N the total

ij ij

number of events. The joint probability is the probability of the intersec-
tion of both events, that is, P(X = x ,Y = y ) = P(X = x Y = y ).

∩
probabilitymass Figure6.2illustratesthe probabilitymassfunction (pmf)ofadiscreteprob-
function ability distribution. For two random variables X and Y , the probability

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

6.2Discreteand Continuous Probabilities 179

c Figure6.2

(cid:122)(cid:125)(cid:124)(cid:123) Visualizationofa
y1 discretebivariate
(cid:111) probabilitymass
Yy2 nij rj function,with

| col_0 | col_1 | col_2 | col_3 | col_4 |
| --- | --- | --- | --- | --- |
|  |  |  | n
ij |  |
|  |  |  |  |  |


randomvariables X

3 and Y .This

xxxxx diagramisadapted

1 2 3 4 5
from Bishop(2006).

that X = x and Y = y is (lazily) written as p(x,y) and is called the joint
probability. One can think of a probability as a function that takes state
x and y and returns a real number, which is the reason we write p(x,y).
The marginalprobability that X takesthevalue x irrespectiveofthevalue marginalprobability
of random variable Y is (lazily) written as p(x). We write X p(x) to
∼
denotethattherandomvariable X isdistributedaccordingto p(x).Ifwe
consider only the instances where X = x, then the fraction of instances
(the conditionalprobability)forwhich Y = y iswritten(lazily)as p(y x). conditional
|

**Definition (Example 6):**
Example 6.2

Considertworandomvariables X and Y ,where X hasfivepossiblestates
and Y hasthreepossiblestates,asshownin Figure6.2.Wedenoteby n

the number of events with state X = x and Y = y , and denote by

N the total number of events. The value c is the sum of the individual

frequenciesforthe ithcolumn,thatis, c = (cid:80)3 n .Similarly,thevalue

$$
i j=1 ij
$$

r is the row sum, that is, r = (cid:80)5 n . Using these definitions, we can

j j i=1ij

compactlyexpressthedistributionof X and Y .
The probability distribution of each random variable, the marginal
probability,canbeseenasthesumoveraroworcolumn
c (cid:80)3 n
P(X = x ) = i = j=1 ij (6.10)
i N N
and
r (cid:80)5 n
P(Y = y ) = j = i=1 ij, (6.11)
j N N
where c and r are the ith column and jth row of the probability table,

respectively. By convention, for discrete random variables with a finite
numberofevents,weassumethatprobabiltiessumuptoone,thatis,

$$
5 3
$$

(cid:88) (cid:88)
P(X = x ) = 1 and P(Y = y ) = 1 . (6.12)

$$
i j i=1 j=1
$$

The conditional probability is the fraction of a row or column in a par-

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

180 Probability and Distributions

$$
ticular cell. For example, the conditional probability of Y given X is nij P(Y = yj | X = xi) = , ci and the conditional probability of X given Y is nij P(X = xi | Y = yj) = . rj
$$ ((6.13))

In machine learning, we use discrete probability distributions to model
categorical variable categorical variables, i.e., variables that take a finite set of unordered val￾
ues. They could be categorical features, such as the degree taken at uni￾
versity when used for predicting the salary of a person, or categorical la￾
bels, such as letters of the alphabet when doing handwriting recognition.
Discrete distributions are also often used to construct probabilistic models
that combine a finite number of continuous distributions (Chapter 11).

6.2.2 Continuous Probabilities

We consider real-valued random variables in this section, i.e., we consider
target spaces that are intervals of the real line R. In this book, we pretend
that we can perform operations on real random variables as if we have dis￾
crete probability spaces with finite states. However, this simplification is
not precise for two situations: when we repeat something infinitely often,
and when we want to draw a point from an interval. The first situation
arises when we discuss generalization errors in machine learning (Chap￾
ter 8). The second situation arises when we want to discuss continuous
distributions, such as the Gaussian (Section 6.5). For our purposes, the
lack of precision allows for a briefer introduction to probability.
Remark. In continuous spaces, there are two additional technicalities,
which are counterintuitive. First, the set of all subsets (used to define
the event space A in Section 6.1) is not well behaved enough. A needs
to be restricted to behave well under set complements, set intersections,
and set unions. Second, the size of a set (which in discrete spaces can be
obtained by counting the elements) turns out to be tricky. The size of a
measure set is called its measure. For example, the cardinality of discrete sets, the
length of an interval in R, and the volume of a region in Rd are all mea￾
sures. Sets that behave well under set operations and additionally have
Borel σ-algebra a topology are called a Borel σ-algebra. Betancourt details a careful con￾
struction of probability spaces from set theory without being bogged down
in technicalities; see https://tinyurl.com/yb3t6mfd. For a more pre￾
cise construction, we refer to Billingsley (1995) and Jacod and Protter
(2004).
In this book, we consider real-valued random variables with their cor￾

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

6.2Discreteand Continuous Probabilities 181
responding Borel σ-algebra.Weconsiderrandomvariableswithvaluesin
RD tobeavectorofreal-valuedrandomvariables.
♦

**Definition (Definition 6):**
Definition 6.1 (Probability Density Function). A function f : RD R is

→
calleda probabilitydensityfunction (pdf)if probabilitydensity

1. x RD : f(x) (cid:62) 0

∀ ∈
2. Itsintegralexistsand
(cid:90)
f(x)dx = 1 . (6.15)

For probability mass functions (pmf) of discrete random variables, the
integralin(6.15)isreplacedwithasum(6.12).
Observe that the probability density function is any function f that is
non-negative and integrates to one. We associate a random variable X
withthisfunction f by
(cid:90) b
P (a (cid:54) X (cid:54) b) = f(x)dx, (6.16)

where a,b R and x R are outcomes of the continuous random vari-
able X. States∈ x RD∈are defined analogously by considering a vector
∈
of x R. This association (6.16) is called the law or distribution of the law
∈
randomvariable X.

P(X = x) isasetof

Remark.Incontrasttodiscreterandomvariables,theprobabilityofacon- measurezero.
tinuous random variable X taking a particular value P(X = x) is zero.
Thisisliketryingtospecifyanintervalin(6.16)where a = b.
♦

Definition6.2 (Cumulative Distribution Function). A cumulativedistribu- cumulative

tion function (cdf) of a multivariate real-valued random variable X with distributionfunction
states x RD isgivenby
∈
F (x) = P(X (cid:54) x ,...,X (cid:54) x ) , (6.17)

$$
X 1 1 DD
$$

where X = [X ,...,X ](cid:62), x = [x ,...,x ](cid:62), and the right-hand side

$$
1 D 1 D
$$

representstheprobabilitythatrandomvariable X takesthevaluesmaller

thanorequalto x .

i
Therearecdfs,

The cdf can be expressed also as the integral of the probability density whichdonothave
function f(x) sothat correspondingpdfs.
(cid:90) x1 (cid:90) x D
F (x)= f(z ,...,z )dz dz . (6.18)

$$
X 1 D 1 D
$$

−∞ −∞

Remark. We reiterate that there are in fact two distinct concepts when
talking about distributions. First is the idea of a pdf (denoted by f(x)),
which is a nonnegative function that sums to one. Second is the law of a
random variable X, that is, the association of a random variable X with
thepdf f(x).
♦

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

182 Probabilityand Distributions

Figure6.3 2.0 2.0

Examplesof
(a)discreteand 1.5 1.5

)
(b)continuous z
= )

uniform Z 1.0 x(p 1.0

distributions.See (

P 0.5 0.5
Example6.3for
detailsofthe
0.0 0.0
distributions. 1 0 1 2 1 0 1 2
− −
z x
(a)Discretedistribution (b)Continuousdistribution

For most of this book, we will not use the notation f(x) and F (x) as

we mostly do not need to distinguish between the pdf and cdf. However,
wewillneedtobecarefulaboutpdfsandcdfsin Section6.7.

6.2.3 Contrasting Discrete and Continuous Distributions

Recallfrom Section6.1.2thatprobabilitiesarepositiveandthetotalprob-
ability sums up to one. For discrete random variables (see (6.12)), this
implies that the probability of each state must lie in the interval [0,1].
However,forcontinuousrandomvariablesthenormalization(see(6.15))
does not imply that the value of the density is less than or equal to 1 for
uniformdistribution all values. We illustrate this in Figure 6.3 using the uniform distribution
forbothdiscreteandcontinuousrandomvariables.

**Definition (Example 6):**
Example 6.3

Weconsidertwoexamplesoftheuniformdistribution,whereeachstateis
equally likely to occur. This example illustrates some differences between
discreteandcontinuousprobabilitydistributions.
Let Z be a discrete uniform random variable with three states z =
{
Theactualvaluesof 1.1,z = 0.3,z = 1.5 . Theprobabilitymassfunctioncanberepresented
− }
thesestatesarenot asatableofprobabilityvalues:

meaningfulhere,

andwedeliberately z 1.10.3 1.5
−

drivehomethe P(Z=z) 1 1 1

3 3 3
pointthatwedonot
wanttouse(and

Alternatively, we can think of this as a graph (Figure 6.3(a)), where we

shouldignore)the

orderingofthe use the fact that the states can be located on the x-axis, and the y-axis
states. representstheprobabilityofaparticularstate.The y-axisin Figure6.3(a)
isdeliberatelyextendedsothatisitthesameasin Figure6.3(b).
Let X beacontinuousrandomvariabletakingvaluesintherange 0.9 (cid:54)
X (cid:54) 1.6, as represented by Figure 6.3(b). Observe that the height of the

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

6.3Sum Rule,Product Rule,and Bayes’Theorem 183

Type “Pointprobability” “Intervalprobability” Table6.1

Nomenclaturefor
Discrete P(X = x) Notapplicable probability
Probabilitymassfunction distributions.
Continuous p(x) P(X (cid:54) x)
Probabilitydensityfunction Cumulativedistributionfunction

densitycanbegreaterthan 1.However,itneedstoholdthat

$$
(cid:90) 1.6
$$

p(x)dx = 1 . (6.19)

$$
0.9
$$

Remark. There is an additional subtlety with regards to discrete prob-
ability distributions. The states z ,...,z do not in principle have any

$$
1 d
$$

structure, i.e., there is usually no way to compare them, for example
z = red,z = green,z = blue. However, in many machine learning

$$
1 2 3
$$

applications discrete states take numerical values, e.g., z = 1.1,z =

$$
1 2
$$

−
0.3,z = 1.5, where we could say z < z < z . Discrete states that as-

$$
3 1 2 3
$$

sume numerical values are particularly useful because we often consider
expectedvalues(Section6.4.1)ofrandomvariables.
♦
Unfortunately, machine learning literature uses notation and nomen-
clature that hides the distinction between the sample space Ω, the target
space , and the random variable X. For a value x of the set of possible
T
outcomes of the random variable X, i.e., x , p(x) denotes the prob- Wethinkofthe
∈ T
ability that random variable X has the outcome x. For discrete random outcome x asthe
variables, this is written as P(X = x), which is known as the probabil- argumentthat

ity mass function. The pmf is often referred to as the “distribution”. For

probability p(x).

continuousvariables, p(x) iscalledtheprobabilitydensityfunction(often
referred to as a density). To muddy things even further, the cumulative
distribution function P(X (cid:54) x) is often also referred to as the “distribu-
tion”.Inthischapter,wewillusethenotation X torefertobothunivariate
and multivariate random variables, and denote the states by x and x re-
spectively.Wesummarizethenomenclaturein Table6.1.
Remark. We will be using the expression “probability distribution” not
onlyfordiscreteprobabilitymassfunctionsbutalsoforcontinuousproba-
bility density functions, although this is technically incorrect. In line with
most machine learning literature, we also rely on context to distinguish
thedifferentusesofthephraseprobabilitydistribution.
♦

6.3 Sum Rule, Product Rule, and Bayes’ Theorem

Wethinkofprobabilitytheoryasanextensiontologicalreasoning.Aswe
discussed in Section 6.1.1, the rules of probability presented here follow

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

184 Probabilityand Distributions
naturally from fulfilling the desiderata (Jaynes, 2003, chapter 2). Prob-
abilistic modeling (Section 8.4) provides a principled foundation for de-
signingmachinelearningmethods.Oncewehavedefinedprobabilitydis-
tributions(Section6.2)correspondingtotheuncertaintiesofthedataand
our problem, it turns out that there are only two fundamental rules, the
sumruleandtheproductrule.
Recall from (6.9) that p(x,y) is the joint distribution of the two ran-
dom variables x, y. The distributions p(x) and p(y) are the correspond-
ingmarginaldistributions,and p(y x) istheconditionaldistributionof y
|
given x.Giventhedefinitionsofthemarginalandconditionalprobability
for discrete and continuous random variables in Section 6.2, we can now
Thesetworules presentthetwofundamentalrulesinprobabilitytheory.
arise Thefirstrule,thesumrule,statesthat

naturally(Jaynes,

 (cid:88)
2003)fromthe  p(x, y) if y isdiscrete

requirementswe 
discussedin p(x)= y(cid:90)∈Y , (6.20)
Section6.1.1.  p(x, y)dy if y iscontinuous


sumrule Y

where are the states of the target space of random variable Y . This
Y
meansthatwesumout(orintegrateout)thesetofstates y oftherandom
marginalization variable Y . The sum rule is also known as the marginalization property.
property The sum rule relates the joint distribution to a marginal distribution. In
general,whenthejointdistributioncontainsmorethantworandomvari-
ables, the sum rule can be applied to any subset of the random variables,
resulting in a marginal distribution of potentially more than one random
variable.Moreconcretely,if x = [x ,...,x ](cid:62),weobtainthemarginal

$$
1 D
$$

(cid:90)
p(x ) = p(x ,...,x )dx (6.21)

$$
i 1 D \i
$$

by repeated application of the sum rule where we integrate/sum out all
random variables except x , which is indicated by i, which reads “all

\
except i.”
Remark. Many of the computational challenges of probabilistic modeling
areduetotheapplicationofthesumrule.Whentherearemanyvariables
or discrete variables with many states, the sum rule boils down to per-
formingahigh-dimensionalsumorintegral.Performinghigh-dimensional
sumsorintegralsisgenerallycomputationallyhard,inthesensethatthere
isnoknownpolynomial-timealgorithmtocalculatethemexactly.
♦
productrule Thesecondrule,knownasthe productrule,relatesthejointdistribution
totheconditionaldistributionvia
p(x, y) = p(y x)p(x) . (6.22)
|
The product rule can be interpreted as the fact that every joint distribu-
tion of two random variables can be factorized (written as a product)

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

6.3Sum Rule,Product Rule,and Bayes’Theorem 185
of two other distributions. The two factors are the marginal distribu-
tion of the first random variable p(x), and the conditional distribution
of the second random variable given the first p(y x). Since the ordering
|
of random variables is arbitrary in p(x, y), the product rule also implies
p(x, y) = p(x y)p(y). To be precise, (6.22) is expressed in terms of the
|
probability mass functions for discrete random variables. For continuous
randomvariables,theproductruleisexpressedintermsoftheprobability
densityfunctions(Section6.2.3).
In machine learning and Bayesian statistics, we are often interested in
makinginferencesofunobserved(latent)randomvariablesgiventhatwe
haveobservedotherrandomvariables.Letusassumewehavesomeprior
knowledge p(x) about an unobserved random variable x and some rela-
tionship p(y x) between x and a second random variable y, which we
|
can observe. If we observe y, we can use Bayes’ theorem to draw some
conclusions about x given the observed values of y. Bayes’ theorem (also Bayes’theorem
Bayes’rule or Bayes’law) Bayes’rule

Bayes’law
likelihood prior

(cid:122) (cid:125)(cid:124) (cid:123)(cid:122)(cid:125)(cid:124)(cid:123)
p(y x) p(x)
p(x y)= | (6.23)
| p(y)
(cid:124) (cid:123)(cid:122) (cid:125)
posterior (cid:124)(cid:123)(cid:122)(cid:125)

isadirectconsequenceoftheproductrulein(6.22)since
p(x, y) = p(x y)p(y) (6.24)
|
and
p(x, y) = p(y x)p(x) (6.25)
|
sothat
p(y x)p(x)
p(x y)p(y) = p(y x)p(x) p(x y) = | . (6.26)
| | ⇐⇒ | p(y)
In (6.23), p(x) is the prior, which encapsulates our subjective prior prior
knowledge of the unobserved (latent) variable x before observing any
data. We can choose any prior that makes sense to us, but it is critical to
ensure that the prior has a nonzero pdf (or pmf) on all plausible x, even
iftheyareveryrare.
The likelihood p(y x) describes how x and y are related, and in the likelihood
|
caseofdiscreteprobabilitydistributions,itistheprobabilityofthedatay Thelikelihoodis
ifweweretoknowthelatentvariablex.Notethatthelikelihoodisnota sometimesalso

distribution in x, but only in y. We call p(y x) either the “likelihood of
| “measurement
x (given y)” or the “probability of y given x” but never the likelihood of model”.
y (Mac Kay,2003).
The posterior p(x y) is the quantity of interest in Bayesian statistics posterior
|
becauseitexpressesexactlywhatweareinterestedin,i.e.,whatweknow
about x afterhavingobserved y.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

186 Probabilityand Distributions
Thequantity
(cid:90)
p(y) := p(y x)p(x)dx = E [p(y x)] (6.27)

| |
marginallikelihood isthe marginallikelihood/evidence.Theright-handsideof(6.27)usesthe
evidence expectation operator which we define in Section 6.4.1. By definition, the
marginallikelihoodintegratesthenumeratorof(6.23)withrespecttothe
latent variable x. Therefore, the marginal likelihood is independent of
x, and it ensures that the posterior p(x y) is normalized. The marginal
|
likelihood can also be interpreted as the expected likelihood where we
taketheexpectationwithrespecttotheprior p(x).Beyondnormalization
of the posterior, the marginal likelihood also plays an important role in
Bayesian model selection, as we will discuss in Section 8.6. Due to the
Bayes’theoremis integrationin(8.44),theevidenceisoftenhardtocompute.
alsocalledthe Bayes’ theorem (6.23) allows us to invert the relationship between x

and y given by the likelihood. Therefore, Bayes’ theorem is sometimes

called the probabilistic inverse. We will discuss Bayes’ theorem further in

probabilisticinverse

Section8.4.
Remark. In Bayesian statistics, the posterior distribution is the quantity
of interest as it encapsulates all available information from the prior and
the data. Instead of carrying the posterior around, it is possible to focus
on some statistic of the posterior, such as the maximum of the posterior,
which we will discuss in Section 8.3. However, focusing on some statistic
of the posterior leads to loss of information. If we think in a bigger con-
text,thentheposteriorcanbeusedwithinadecision-makingsystem,and
havingthefullposteriorcanbeextremelyusefulandleadtodecisionsthat
arerobusttodisturbances.Forexample,inthecontextofmodel-basedre-
inforcement learning, Deisenroth et al. (2015) show that using the full
posterior distribution of plausible transition functions leads to very fast
(data/sample efficient) learning, whereas focusing on the maximum of
the posterior leads to consistent failures. Therefore, having the full pos-
terior can be very useful for a downstream task. In Chapter 9, we will
continuethisdiscussioninthecontextoflinearregression.
♦

6.4 Summary Statistics and Independence

Weareofteninterestedinsummarizingsetsofrandomvariablesandcom-
paring pairs of random variables. A statistic of a random variable is a de-
terministic function of that random variable. The summary statistics of a
distribution provide one useful view of how a random variable behaves,
and as the name suggests, provide numbers that summarize and charac-
terize the distribution. We describe the mean and the variance, two well-
known summary statistics. Then we discuss two ways to compare a pair
ofrandomvariables:first,howtosaythattworandomvariablesareinde-
pendent;andsecond,howtocomputeaninnerproductbetweenthem.

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

6.4Summary Statisticsand Independence 187

6.4.1 Means and Covariances

Meanand(co)varianceareoftenusefultodescribepropertiesofprobabil-
ity distributions (expected values and spread). We will see in Section 6.6
that there is a useful family of distributions (called the exponential fam-
ily),wherethestatisticsoftherandomvariablecaptureallpossibleinfor-
mation.
The concept of the expected value is central to machine learning, and
the foundational concepts of probability itself can be derived from the
expectedvalue(Whittle,2000).

Definition6.3 (Expected Value). The expectedvalue ofafunction g : R expectedvalue

R ofaunivariatecontinuousrandomvariable X p(x) isgivenby →
∼
(cid:90)
E [g(x)] = g(x)p(x)dx. (6.28)

Correspondingly, the expected value of a function g of a discrete random
variable X p(x) isgivenby
∼
(cid:88)
E [g(x)] = g(x)p(x) , (6.29)

where is the set of possible outcomes (the target space) of the random
X
variable X.
Inthissection,weconsiderdiscreterandomvariablestohavenumerical
outcomes. This can be seen by observing that the function g takes real
numbersasinputs. Theexpectedvalue

Remark. We consider multivariate random variables X as a finite vector

randomvariableis

of univariate random variables [X1,...,XD](cid:62). For multivariate random sometimesreferred
variables,wedefinetheexpectedvalueelementwise toasthelawofthe

 E [g(x )]  statistician(Casella
EX[g(x)] =  X1 ... 1  ∈ RD , (6.30) and Berger,2002,Section2.2).
E [g(x )]

XD D

where the subscript E indicates that we are taking the expected value

withrespecttothe dthelementofthevector x.
♦
Definition 6.3 defines the meaning of the notation E as the operator

indicating that we should take the integral with respect to the probabil-
ity density (for continuous distributions) or the sum over all states (for
discrete distributions). The definition of the mean (Definition 6.4), is a
specialcaseoftheexpectedvalue,obtainedbychoosing g tobetheiden-
tityfunction.

**Definition (Definition 6):**
Definition 6.4 (Mean). The mean of a random variable X with states mean

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

188 Probabilityand Distributions
x RDisanaverageandisdefinedas
∈
 E [x ] 

$$
X_{1} 1
$$

EX[x] =  ...  ∈ RD , (6.31)
E [x ]

XD D

where
 (cid:90)
 xdp(xd)dxd if X isacontinuousrandomvariable
Exd[xd] := (cid:88)X x p(x = x ) if X isadiscreterandomvariable

 i d i

(6.32)
for d = 1,...,D, where the subscript d indicates the corresponding di-
mension of x. The integral and sum are over the states of the target
X
spaceoftherandomvariable X.
In one dimension, there are two other intuitive notions of “average”,
median which are the median and the mode. The median is the “middle” value if
wesortthevalues,i.e., 50% ofthevaluesaregreaterthanthemedianand
50% aresmallerthanthemedian.Thisideacanbegeneralizedtocontin-
uousvaluesbyconsideringthevaluewherethecdf(Definition6.2)is 0.5.
For distributions, which are asymmetric or have long tails, the median
provides an estimate of a typical value that is closer to human intuition
than the mean value. Furthermore, the median is more robust to outliers
than the mean. The generalization of the median to higher dimensions is
non-trivial as there is no obvious way to “sort” in more than one dimen-
mode sion (Hallin et al., 2010; Kong and Mizera, 2012). The mode is the most
frequently occurring value. For a discrete random variable, the mode is
defined as the value of x having the highest frequency of occurrence. For
acontinuousrandomvariable,themodeisdefinedasapeakinthedensity
p(x). A particular density p(x) may have more than one mode, and fur-
thermoretheremaybeaverylargenumberofmodesinhigh-dimensional
distributions. Therefore, finding all the modes of a distribution can be
computationallychallenging.

**Definition (Example 6):**
Example 6.4

Considerthetwo-dimensionaldistributionillustratedin Figure6.4:
(cid:18) (cid:12)(cid:20) (cid:21) (cid:20) (cid:21)(cid:19) (cid:18) (cid:12)(cid:20) (cid:21) (cid:20) (cid:21)(cid:19)
(cid:12) 10 1 0 (cid:12) 0 8.4 2.0
p(x)=0.4 x(cid:12) , +0.6 x(cid:12) , .
N (cid:12) 2 0 1 N (cid:12) 0 2.0 1.7
(6.33)
(cid:0) (cid:1)
We will define the Gaussian distribution µ, σ2 in Section 6.5. Also
N
shown is its corresponding marginal distribution in each dimension. Ob-
serve that the distribution is bimodal (has two modes), but one of the

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

6.4Summary Statisticsand Independence 189

marginal distributions is unimodal (has one mode). The horizontal bi-
modal univariate distribution illustrates that the mean and median can
be different from each other. While it is tempting to define the two-
dimensional median to be the concatenation of the medians in each di-
mension, the fact that we cannot define an ordering of two-dimensional
points makes it difficult. When we say “cannot define an ordering”, we
mean that there is more than one way to define the relation < so that
(cid:20) (cid:21) (cid:20) (cid:21)
3 2
< .
0 3

Mean Illustrationofthe
Modes mean,mode,and
Median medianfora
two-dimensional
dataset,aswellas
itsmarginal
densities.

Remark. The expected value (Definition 6.3) is a linear operator. For ex-
ample,givenareal-valuedfunction f(x) = ag(x)+bh(x) where a,b R
and x RD,weobtain ∈
∈
(cid:90)
E [f(x)] = f(x)p(x)dx (6.34a)

(cid:90)
= [ag(x)+ bh(x)]p(x)dx (6.34b)
(cid:90) (cid:90)
= a g(x)p(x)dx + b h(x)p(x)dx (6.34c)
= a E [g(x)]+ b E [h(x)] . (6.34d)

♦
Fortworandomvariables,wemaywishtocharacterizetheircorrespon-

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

190 Probabilityand Distributions
dence to each other. The covariance intuitively represents the notion of
howdependentrandomvariablesaretooneanother.

covariance Definition 6.5 (Covariance (Univariate)). The covariance between two

univariate random variables X,Y R is given by the expected product
∈
oftheirdeviationsfromtheirrespectivemeans,i.e.,
Cov [x,y] := E (cid:2)(x E [x])(y E [y])(cid:3) . (6.35)

X,Y X,Y X Y

Terminology:The

Remark. When the random variable associated with the expectation or

multivariaterandom covarianceisclearbyitsarguments,thesubscriptisoftensuppressed(for
variables Cov[x,y] example, E [x] isoftenwrittenas E[x]).

issometimes ♦
referredtoas By using the linearity of expectations, the expression in Definition 6.5
cross-covariance, can be rewritten as the expected value of the product minus the product
withcovariance oftheexpectedvalues,i.e.,

Cov[x,x]. Cov[x,y] = E[xy] E[x]E[y] . (6.36)
−
variance Thecovarianceofavariablewithitself Cov[x,x] iscalledthe variance and
standarddeviation isdenotedby VX[x].Thesquarerootofthevarianceiscalledthe standard
deviation and is often denoted by σ(x). The notion of covariance can be
generalizedtomultivariaterandomvariables.

Definition6.6 (Covariance(Multivariate)). Ifweconsidertwomultivari-

ate random variables X and Y with states x RD and y RE respec-
∈ ∈
covariance tively,the covariance between X and Y isdefinedas
Cov[x, y] = E[xy(cid:62)] E[x]E[y](cid:62) = Cov[y, x](cid:62) RD×E . (6.37)
− ∈
Definition 6.6 can be applied with the same multivariate random vari-
able in both arguments, which results in a useful concept that intuitively
captures the “spread” of a random variable. For a multivariate random
variable, the variance describes the relation between individual dimen-
sionsoftherandomvariable.

variance Definition 6.7 (Variance). The variance of a random variable X with

states x RD andameanvector µ RD isdefinedas
∈ ∈
V [x] = Cov [x, x] (6.38a)

= E [(x µ)(x µ)(cid:62)] = E [xx(cid:62)] E [x]E [x](cid:62) (6.38b)

X X XX

−− −
 
Cov[x ,x ] Cov[x ,x ] ... Cov[x ,x ]

$$
1 1 1 2 1 D
$$

Cov[x2,x1] Cov[x2,x2] ... Cov[x2,x D]
= .. .. ... .. . (6.38c)
. . .
Cov[x ,x ] ... ... Cov[x ,x ]

$$
D 1 D D
$$

covariancematrix The D D matrixin(6.38c)iscalledthe covariancematrix ofthemul-
×
tivariaterandomvariable X.Thecovariancematrixissymmetricandpos-
itivesemidefiniteandtellsussomethingaboutthespreadofthedata.On
marginal itsdiagonal,thecovariancematrixcontainsthevariancesofthemarginals

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

6.4Summary Statisticsand Independence 191

6 6 Two-dimensional
datasetswith
4 4
identicalmeansand
variancesalong

eachaxis(colored
0 0 lines)butwith
different
−2 −2 covariances.
5 0 5 5 0 5
− x − x
(a) x and y arenegativelycorrelated. (b) x and y arepositivelycorrelated.

(cid:90)
p(x ) = p(x ,...,x )dx , (6.39)

$$
i 1 D \i
$$

where “ i” denotes “all variables but i”. The off-diagonal entries are the
\
cross-covariance terms Cov[xi,xj] for i,j = 1,...,D, i = j. cross-covariance
(cid:54)
Remark. In this book, we generally assume that covariance matrices are
positive definite to enable better intuition. We therefore do not discuss
cornercasesthatresultinpositivesemidefinite(low-rank)covariancema-
trices.
♦
When we want to compare the covariances between different pairs of
random variables, it turns out that the variance of each random variable
affects the value of the covariance. The normalized version of covariance
iscalledthecorrelation.

**Definition (Definition 6):**
Definition 6.8 (Correlation). The correlation between two random vari- correlation

ables X,Y isgivenby
Cov[x,y]
corr[x,y] = [ 1, 1] . (6.40)
(cid:112)V[x]V[y] ∈ −
Thecorrelationmatrixisthecovariancematrixofstandardizedrandom
variables, x/σ(x). In other words, each random variable is divided by its
standard deviation (the square root of the variance) in the correlation
matrix.
The covariance (and correlation) indicate how two random variables
arerelated;see Figure6.5.Positivecorrelationcorr[x,y] meansthatwhen
x grows,then y isalsoexpectedtogrow.Negativecorrelationmeansthat
as x increases,then y decreases.

6.4.2 Empirical Means and Covariances

The definitions in Section 6.4.1 are often also called the population mean populationmean
and covariance, as itrefers to the truestatistics for the population.In ma- andcovariance
chinelearning,weneedtolearnfromempiricalobservationsofdata.Con-
sider a random variable X. There are two conceptual steps to go from

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

192 Probabilityand Distributions
populationstatisticstotherealizationofempiricalstatistics.First,weuse
thefactthatwehaveafinitedataset(ofsize N)toconstructanempirical
statisticthatisafunctionofafinitenumberofidenticalrandomvariables,
X ,...,X . Second, we observe the data, that is, we look at the realiza-

$$
1 N
$$

tion x ,...,x of each of the random variables and apply the empirical

$$
1 N
$$

statistic.
Specifically,forthemean(Definition6.4),givenaparticulardatasetwe
empiricalmean canobtainanestimateofthemean,whichiscalledthe empiricalmean or
samplemean samplemean.Thesameholdsfortheempiricalcovariance.

empiricalmean Definition6.9 (Empirical Meanand Covariance). The empiricalmean vec-

tor is the arithmetic average of the observations for each variable, and it
isdefinedas

1 (cid:88)
x¯:= x, (6.41)
N n

$$
n=1
$$

where x RD.

∈
empiricalcovariance Similartotheempiricalmean,the empiricalcovariance matrixisa D D
×
matrix

1 (cid:88)
Σ := (x x¯)(x x¯)(cid:62). (6.42)
N n− n−

$$
n=1 Throughoutthe
$$

To compute the statistics for a particular dataset, we would use the

empirical realizations (observations) x ,...,x and use (6.41) and (6.42). Em-

$$
1 N
$$

covariance,whichis pirical covariance matrices are symmetric, positive semidefinite (see Sec-

abiasedestimate.

tion3.2.3).

Theunbiased
(sometimescalled
corrected)

covariancehasthe 6.4.3 Three Expressions for the Variance

factor N − 1 inthe

We now focus on a single random variable X and use the preceding em-

insteadof N. pirical formulas toderive three possible expressions forthe variance. The
Thederivationsare following derivation is the same for the population variance, except that
exercisesattheend weneedtotakecareofintegrals.Thestandarddefinitionofvariance,cor-

responding to the definition of covariance (Definition 6.5), is the expec-
tation of the squared deviation of a random variable X from its expected
value µ,i.e.,
V [x] := E [(x µ)2] . (6.43)

−
The expectation in (6.43) and the mean µ = E (x) are computed us-

ing (6.32), depending on whether X is a discrete or continuous random
variable.Thevarianceasexpressedin(6.43)isthemeanofanewrandom
variable Z := (X µ)2.
−
When estimating the variance in (6.43) empirically, we need to resort
to a two-pass algorithm: one pass through the data to calculate the mean
µ using(6.41),andthenasecondpassusingthisestimate µˆ calculatethe

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

6.4Summary Statisticsand Independence 193
variance. It turns out that we can avoid two passes by rearranging the
terms. The formula in (6.43) can be converted to the so-called raw-score raw-scoreformula
formulaforvariance: forvariance
V [x] = E [x2] (E [x])2 . (6.44)

−
The expression in (6.44) can be remembered as “the mean of the square
minusthesquareofthemean”.Itcanbecalculatedempiricallyinonepass
through data since we can accumulate x (to calculate the mean) and x2

simultaneously, where xi is the ith observation. Unfortunately, if imple- Ifthetwoterms
mentedinthisway,itcanbenumericallyunstable.Theraw-scoreversion in(6.44)arehuge

andapproximately

ofthevariancecanbeusefulinmachinelearning,e.g.,whenderivingthe

bias–variancedecomposition(Bishop,2006).

Athirdwaytounderstandthevarianceisthatitisasumofpairwisedif- unnecessarylossof
ferences between all pairs of observations. Consider a sample x ,...,x numericalprecision

$$
1 N
$$

ofrealizationsofrandomvariable X,andwecomputethesquareddiffer- infloating-point

ence between pairs of x and x . By expanding the square, we can show

that the sum of N2 pairwise differences is the empirical variance of the
observations:
 
(cid:32) (cid:33)2

1 (cid:88) 1 (cid:88) 1 (cid:88)
N2 (xi − xj)2 = 2 N x2i − N xi  . (6.45)

$$
i,j=1 i=1 i=1
$$

We see that (6.45) is twice the raw-score expression (6.44). This means
thatwecanexpressthesumofpairwisedistances(ofwhichthereare N2
ofthem)asasumofdeviationsfromthemean(ofwhichthereare N).Ge-
ometrically, this means that there is an equivalence between the pairwise
distances and the distances from the center of the set of points. From a
computational perspective, this means that by computing the mean (N
terms in the summation), and then computing the variance (again N
terms in the summation), we can obtain an expression (left-hand side
of(6.45))thathas N2 terms.

6.4.4 Sums and Transformations of Random Variables

We may want to model a phenomenon that cannot be well explained by
textbook distributions (we introduce some in Sections 6.5 and 6.6), and
hence may perform simple manipulations of random variables (such as
addingtworandomvariables).
Considertworandomvariables X,Y withstates x, y RD.Then:
∈
E[x + y] = E[x]+ E[y] (6.46)
E[x y] = E[x] E[y] (6.47)
− −
V[x + y] = V[x]+ V[y]+Cov[x, y]+Cov[y, x] (6.48)
V[x y] = V[x]+ V[y] Cov[x, y] Cov[y, x] . (6.49)
− − −

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

194 Probabilityand Distributions
Mean and (co)variance exhibit some useful properties when it comes
toaffinetransformationofrandomvariables.Considerarandomvariable
X with mean µ and covariance matrix Σ and a (deterministic) affine
transformation y = Ax + b of x. Then y is itself a random variable
whosemeanvectorandcovariancematrixaregivenby
E [y] = E [Ax + b] = AE [x]+ b = Aµ + b , (6.50)

V [y] = V [Ax + b] = V [Ax] = AV [x]A(cid:62) = AΣA(cid:62) , (6.51)

Thiscanbeshown respectively.Furthermore,

directlybyusingthe

Cov[x, y] = E[x(Ax + b)(cid:62)] E[x]E[Ax + b](cid:62) (6.52a)

definitionofthe

−
meanand = E[x]b(cid:62) + E[xx(cid:62)]A(cid:62) µb(cid:62) µµ(cid:62)A(cid:62) (6.52b)
covariance. −−
= µb(cid:62) µb(cid:62) + (cid:0)E[xx(cid:62)] µµ(cid:62)(cid:1)A(cid:62) (6.52c)
− −
(6.38b)= ΣA(cid:62), (6.52d)
where Σ = E[xx(cid:62)] µµ(cid:62) isthecovarianceof X.
−

6.4.5 Statistical Independence
statistical Definition 6.10 (Independence). Two random variables X,Y are statis-

independence ticallyindependentifandonlyif
p(x, y) = p(x)p(y) . (6.53)
Intuitively,tworandomvariables X and Y areindependentifthevalue
of y (onceknown)doesnotaddanyadditionalinformationabout x (and
viceversa).If X,Y are(statistically)independent,then
p(y x) = p(y)
|
p(x y) = p(x)
V | [x + y] = V [x]+ V [y]

X,Y X Y

Cov [x, y] = 0

The last point may not hold in converse, i.e., two random variables can
havecovariancezerobutarenotstatisticallyindependent.Tounderstand
why, recall that covariance measures only linear dependence. Therefore,
random variables that are nonlinearly dependent could have covariance
zero.

**Definition (Example 6):**
Example 6.5

Consider a random variable X with zero mean (E [x] = 0) and also

E [x3] = 0. Let y = x2 (hence, Y is dependent on X) and consider the

covariance(6.36)between X and Y .Butthisgives
Cov[x,y] = E[xy] E[x]E[y] = E[x3] = 0 . (6.54)
−

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

6.4Summary Statisticsand Independence 195
In machine learning, we often consider problems that can be mod-
eled as independent and identically distributed (i.i.d.) random variables, independentand
X ,...,X . For more than two random variables, the word “indepen- identically

$$
1 N distributed
$$

dent” (Definition 6.10) usually refers to mutually independent random

variables, where all subsets are independent (see Pollard (2002, chap-
ter 4) and Jacod and Protter (2004, chapter 3)). The phrase “identically
distributed”meansthatalltherandomvariablesarefromthesamedistri-
bution.
Another concept that is important in machine learning is conditional
independence.

**Definition (Definition 6):**
Definition 6.11 (Conditional Independence). Two random variables X

and Y are conditionallyindependent given Z ifandonlyif conditionally

p(x, y z) = p(x z)p(y z) forall z , (6.55)
| | | ∈Z
where isthesetofstatesofrandomvariable Z.Wewrite X Y Z to
Z ⊥⊥|
denotethat X isconditionallyindependentof Y given Z.
Definition 6.11 requires that the relation in (6.55) must hold true for
everyvalueof z.Theinterpretationof(6.55)canbeunderstoodas“given
knowledgeabout z,thedistributionof x and y factorizes”.Independence
canbecastasaspecialcaseofconditionalindependenceifwewrite X
⊥⊥
Y . By using the product rule of probability (6.22), we can expand the
|∅
left-handsideof(6.55)toobtain
p(x, y z) = p(x y, z)p(y z) . (6.56)
| | |
Bycomparingtheright-handsideof(6.55)with(6.56),weseethat p(y z)
|
appearsinbothofthemsothat
p(x y, z) = p(x z) . (6.57)
| |
Equation(6.57)providesanalternativedefinitionofconditionalindepen-
dence, i.e., X Y Z. This alternative presentation provides the inter-
⊥⊥ |
pretation“giventhatweknow z,knowledgeabout y doesnotchangeour
knowledgeof x”.

6.4.6 Inner Products of Random Variables

Recallthedefinitionofinnerproductsfrom Section3.2.Wecandefinean Innerproducts
innerproductbetweenrandomvariables,whichwebrieflydescribeinthis between
section.Ifwehavetwouncorrelatedrandomvariables X,Y ,then multivariaterandom

V[x + y] = V[x]+ V[y] . (6.58) treatedinasimilar

Since variances are measured in squared units, this looks very much like
the Pythagoreantheoremforrighttriangles c2 = a2 + b2.
In the following, we see whether we can find a geometric interpreta-
tion of the variance relation of uncorrelated random variables in (6.58).

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

196 Probabilityand Distributions

Geometryof
randomvariables.If
randomvariables X
and Y are
uncorrelated,they
areorthogonal
vectorsina
corresponding
vectorspace,and +var[y]
the Pythagorean (cid:112)var[x]
theoremapplies. +y]= c a (cid:112)var[x]
(cid:112)var[x
b
(cid:112)
var[y]

| col_0 | (cid:112)
var[x] |
| --- | --- |
| (cid:112)
var[y] |  |


Random variables can be considered vectors in a vector space, and we
can define inner products to obtain geometric properties of random vari-
ables(Eaton,2007).Ifwedefine
X,Y :=Cov[x,y] (6.59)
(cid:104) (cid:105)
forzeromeanrandomvariables X and Y ,weobtainaninnerproduct.We

Cov[x,x]=0 ⇐⇒ seethatthecovarianceissymmetric,positivedefinite,andlinearineither
x=0 argument.Thelengthofarandomvariableis
Cov[αx + z,y]=

(cid:113) (cid:113)
α Cov[x,y]+ X = Cov[x,x] = V[x] = σ[x] , (6.60)

Cov[z,y] for α ∈ R. (cid:107) (cid:107)

i.e., its standard deviation. The “longer” the random variable, the more
uncertainitis;andarandomvariablewithlength 0 isdeterministic.
Ifwelookattheangle θ betweentworandomvariables X,Y ,weget
X,Y Cov[x,y]
cosθ= (cid:104) (cid:105) = , (6.61)
X Y (cid:112)V[x]V[y]
(cid:107) (cid:107)(cid:107) (cid:107)
which is the correlation (Definition 6.8) between the two random vari-
ables. This means that we can think of correlation as the cosine of the
angle between two random variables when we consider them geometri-
cally. We know from Definition 3.7 that X Y X,Y = 0. In our
⊥ ⇐⇒(cid:104) (cid:105)
case,thismeansthat X and Y areorthogonalifandonlyif Cov[x,y] = 0,
i.e.,theyareuncorrelated.Figure6.6illustratesthisrelationship.
Remark. While it is tempting to use the Euclidean distance (constructed

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

6.5Gaussian Distribution 197

Gaussian
distributionoftwo
randomvariables x1
0.20 and x2.
0.15)2

x
(

0.05p
0.00
7.5
5.0
2.5
−1 0 2.05.0 x2
x1 1 5−.0
−

from the preceding definition of inner products) to compare probability
distributions, it is unfortunately not the best way to obtain distances be-
tween distributions. Recall that the probability mass (or density) is posi-
tive and needs to add up to 1. These constraints mean that distributions
live on something called a statistical manifold. The study of this space of
probability distributions is called information geometry. Computing dis-
tances between distributions are often done using Kullback-Leibler diver-
gence,whichisageneralizationofdistancesthataccountforpropertiesof
thestatisticalmanifold.Justlikethe Euclideandistanceisaspecialcaseof
ametric(Section3.3),the Kullback-Leiblerdivergenceisaspecialcaseof
two more general classes of divergences called Bregman divergences and
f-divergences.Thestudyofdivergencesisbeyondthescopeofthisbook,
and we refer for more details to the recent book by Amari (2016), one of
thefoundersofthefieldofinformationgeometry.
♦

6.5 Gaussian Distribution

The Gaussiandistributionisthemostwell-studiedprobabilitydistribution
forcontinuous-valuedrandomvariables.Itisalsoreferredtoasthenormal normaldistribution
distribution.Itsimportanceoriginatesfromthefactthatithasmanycom- The Gaussian
putationallyconvenientproperties,whichwewillbediscussinginthefol- distributionarises

naturallywhenwe

lowing. In particular, we will use it to define the likelihood and prior for

linear regression (Chapter 9), and consider a mixture of Gaussians for

densityestimation(Chapter11). identically
There are many other areas of machine learning that also benefit from distributedrandom
usinga Gaussiandistribution,forexample Gaussianprocesses,variational variables.Thisis

inference, and reinforcement learning. It is also widely used in other ap-

plicationareassuchassignalprocessing(e.g.,Kalmanfilter),control(e.g., theorem(Grinstead
linearquadraticregulator),andstatistics(e.g.,hypothesistesting). and Snell,1997).

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

198 Probabilityand Distributions

8
Gaussian p(x) Mean
distributions 0.20 Mean 6 Sample
overlaidwith100 0.15 Sample 4
samples.(a)One- 2σ
dimensionalcase; 0.10 x2 2
(b)two-dimensional 0
0.05
case.
2
−
0.00
4
−
5.0 2.5 0.0 2.5 5.0 7.5 1 0 1
− − x − x1
(a) Univariate (one-dimensional) Gaussian; (b) Multivariate (two-dimensional) Gaus-
The red cross shows the mean and the red sian, viewed from top. The red cross shows
lineshowstheextentofthevariance. themeanandthecoloredlinesshowthecon-
tourlinesofthedensity.

For a univariate random variable, the Gaussian distribution has a den-
sitythatisgivenby
1 (cid:18) (x µ)2(cid:19)
p(x µ,σ2)= exp − . (6.62)
| √2πσ2 − 2σ2
multivariate The multivariate Gaussian distribution is fully characterized by a mean
Gaussian vector µ anda covariancematrix Σ anddefinedas

meanvector p(x µ, Σ) = (2π)−D2 Σ −12 exp (cid:0) 1(x µ)(cid:62)Σ−1(x µ)(cid:1) , (6.63)
covariancematrix | || −2− −
Alsoknownasa where x RD. We write p(x) = (cid:0)x µ, Σ(cid:1) or X (cid:0)µ, Σ(cid:1). Fig-
∈ N| ∼N
multivariatenormal ure 6.7 shows a bivariate Gaussian (mesh), with the corresponding con-

tourplot.Figure6.8showsaunivariate Gaussianandabivariate Gaussian
with corresponding samples. The special case of the Gaussian with zero
meanandidentitycovariance,thatis, µ = 0 and Σ = I,isreferredtoas
standardnormal thestandardnormaldistribution.
distribution Gaussians are widely used in statistical estimation and machine learn-
ingastheyhaveclosed-formexpressionsformarginalandconditionaldis-
tributions.In Chapter9,weusetheseclosed-formexpressionsextensively
for linear regression. A major advantage of modeling with Gaussian ran-
domvariablesisthatvariabletransformations(Section6.7)areoftennot
needed. Since the Gaussian distribution is fully specified by its mean and
covariance, we often can obtain the transformed distribution by applying
thetransformationtothemeanandcovarianceoftherandomvariable.

6.5.1 Marginals and Conditionals of Gaussians are Gaussians

Inthefollowing,wepresentmarginalizationandconditioninginthegen-
eralcaseofmultivariaterandomvariables.Ifthisisconfusingatfirstread-
ing,thereaderisadvisedtoconsidertwounivariaterandomvariablesin-
stead. Let X and Y be two multivariate random variables, that may have

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

6.5Gaussian Distribution 199
different dimensions. To consider the effect of applying the sum rule of
probability and the effect of conditioning, we explicitly write the Gaus-
siandistributionintermsoftheconcatenatedstates [x, y](cid:62),
(cid:18)(cid:20) (cid:21) (cid:20) (cid:21)(cid:19)
µ Σ Σ
p(x,y)= x, xx xy . (6.64)
N µy Σyx Σyy
where Σ = Cov[x,x] and Σ = Cov[y,y] are the marginal covari-

xx yy

ance matrices of x and y, respectively, and Σ = Cov[x, y] is the cross-

covariancematrixbetween x and y.
Theconditionaldistribution p(x y) isalso Gaussian(illustratedin Fig-
|
ure6.9(c))andgivenby(derivedin Section2.3of Bishop,2006)
(cid:0) (cid:1)
p(x y)= µ , Σ (6.65)

| N x|y x|y

$$
µ =µ +\Sigma \Sigma−1(y µ )
$$ ((6.66))

x|y x xy yy − y

$$
\Sigma =\Sigma \Sigma \Sigma−1\Sigma .
$$ ((6.67))

x|y xx− xy yy yx

Note that in the computation of the mean in (6.66), the y-value is an
observationandnolongerrandom.
Remark. The conditional Gaussian distribution shows up in many places,
whereweareinterestedinposteriordistributions:
The Kalman filter (Kalman, 1960), one of the most central algorithms
for state estimation in signal processing, does nothing but computing
Gaussian conditionals of joint distributions (Deisenroth and Ohlsson,
2011;Sa¨rkka¨,2013).
Gaussianprocesses(Rasmussenand Williams,2006),whichareaprac-
ticalimplementationofadistributionoverfunctions.Ina Gaussianpro-
cess,wemakeassumptionsofjoint Gaussianityofrandomvariables.By
(Gaussian) conditioning on observed data, we can determine a poste-
riordistributionoverfunctions.
Latent linear Gaussian models (Roweis and Ghahramani, 1999; Mur-
phy, 2012), which include probabilistic principal component analysis
(PPCA) (Tipping and Bishop, 1999). We will look at PPCA in more de-
tailin Section10.7.

♦
The marginal distribution p(x) of a joint Gaussian distribution p(x, y)
(see (6.64)) is itself Gaussian and computed by applying the sum rule
(6.20)andgivenby
(cid:90)
(cid:0) (cid:1)
p(x) = p(x, y)dy = x µ , Σ . (6.68)
N | x xx
Thecorrespondingresultholdsfor p(y),whichisobtainedbymarginaliz-
ingwithrespectto x.Intuitively,lookingatthejointdistributionin(6.64),
we ignore (i.e., integrate out) everything we are not interested in. This is
illustratedin Figure6.9(b).

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

200 Probabilityand Distributions

**Definition (Example 6):**
Example 6.6

(a)Bivariate 8
Gaussian;
6
(b)marginalofa
joint Gaussian 4
distributionis

x2 2

Gaussian;(c)the
conditional 0 x2 = −1
distributionofa
2
Gaussianisalso −
Gaussian. 4
−
1 0 1
− x1
(a)Bivariate Gaussian.

p(x1) 1.2 p(x1|x2 = −1)
0.6 Mean 1.0 Mean
2σ 2σ
0.8
0.4
0.6
0.4
0.2
0.2
0.0 0.0
1.5 1.0 0.5 0.0 0.5 1.0 1.5 1.5 1.0 0.5 0.0 0.5 1.0 1.5
− − − x1 − − − x1
(b)Marginaldistribution. (c)Conditionaldistribution.

Considerthebivariate Gaussiandistribution(illustratedin Figure6.9):
(cid:18)(cid:20) (cid:21) (cid:20) (cid:21)(cid:19)
0 0.3 1
p(x,x)= , − . (6.69)
1 2 N 2 1 5
−
We can compute the parameters of the univariate Gaussian, conditioned
on x = 1, by applying (6.66) and (6.67) to obtain the mean and vari-

$$
2
$$

−
ancerespectively.Numerically,thisis
µ =0+( 1) 0.2 ( 1 2)=0.6 (6.70)

$$
x_{1}|x_{2}=−1 − · · − −
$$

and
σ2 =0.3 ( 1) 0.2 ( 1)=0.1. (6.71)

$$
x_{1} |x_{2}=−1 − − · · −
$$

Therefore,theconditional Gaussianisgivenby
(cid:0) (cid:1)
p(x x = 1)= 0.6, 0.1 . (6.72)

$$
1 2
$$

| − N
The marginal distribution p(x ), in contrast, can be obtained by apply-

$$
1
$$

ing(6.68),whichisessentiallyusingthemeanandvarianceoftherandom
variable x ,givingus

$$
1
$$

(cid:0) (cid:1)
p(x ) = 0, 0.3 . (6.73)

$$
1
$$

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

6.5Gaussian Distribution 201

6.5.2 Product of Gaussian Densities

For linear regression (Chapter 9), we need to compute a Gaussian likeli-
hood.Furthermore,wemaywishtoassumea Gaussianprior(Section9.3).
Weapply Bayes’Theoremtocomputetheposterior,whichresultsinamul-
tiplicationofthelikelihoodandtheprior,thatis,themultiplicationoftwo
(cid:0) (cid:1)(cid:0) (cid:1)
Gaussiandensities.Theproductoftwo Gaussians x a, A x b, B Thederivationisan
isa Gaussiandistributionscaledbya c R,givenby N c| (cid:0)x Nc, C(cid:1)| with exerciseattheend
∈ N| ofthischapter.
C = (A−1 + B−1)−1 (6.74)
c = C(A−1a + B−1b) (6.75)
c = (2π)−D2 A + B −12 exp (cid:0) 1(a b)(cid:62)(A + B)−1(a b)(cid:1) . (6.76)
| | −2− −
The scaling constant c itself can be written in the form of a Gaussian
density either in a or in b with an “inflated” covariance matrix A + B,
(cid:0) (cid:1)(cid:0) (cid:1)
i.e., c = a b, A + B = b a, A + B .
N | N |
(cid:0) (cid:1)
Remark. For notation convenience, we will sometimes use x m, S
N |
to describe the functional form of a Gaussian density even if x is not a
random variable. We have just done this in the preceding demonstration
whenwewrote
(cid:0) (cid:1)(cid:0) (cid:1)
c= a b, A+B = b a, A+B . (6.77)
N | N |
Here,neither a nor b arerandomvariables.However,writing c inthisway
ismorecompactthan(6.76).
♦

6.5.3 Sums and Linear Transformations

If X,Y are independent Gaussian random variables (i.e., the joint distri-
(cid:0) (cid:1)
bution is given as p(x, y) = p(x)p(y)) with p(x) = x µ , Σ and
(cid:0) (cid:1) N | x x
p(y) = y µ , Σ ,then x + y isalso Gaussiandistributedandgiven
N | y y
by
(cid:0) (cid:1)
p(x + y) = µ + µ , Σ + Σ . (6.78)

Knowing that p(x + y) is Gaussian, the mean and covariance matrix can
bedeterminedimmediatelyusingtheresultsfrom(6.46)through(6.49).
This property will be important when we consider i.i.d. Gaussian noise
acting on random variables, as is the case for linear regression (Chap-
ter9).

**Definition (Example 6):**
Example 6.7

Sinceexpectationsarelinearoperations,wecanobtaintheweightedsum
ofindependent Gaussianrandomvariables
p(ax + by) = (cid:0)aµ + bµ , a2Σ + b2Σ (cid:1) . (6.79)

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

202 Probabilityand Distributions
Remark. A case that will be useful in Chapter 11 is the weighted sum of
Gaussian densities. This is different from the weighted sum of Gaussian
randomvariables.
♦
In Theorem 6.12, the random variable x is from a density that is a
mixtureoftwodensities p (x) and p (x),weightedby α.Thetheoremcan

$$
1 2
$$

begeneralizedtothemultivariaterandomvariablecase,sincelinearityof
expectations holds also for multivariate random variables. However, the
ideaofasquaredrandomvariableneedstobereplacedby xx(cid:62).

**Theorem (Theorem 6):**
Theorem 6.12. Consideramixtureoftwounivariate Gaussiandensities

p(x) = αp (x)+(1 α)p (x) , (6.80)

$$
1 2
$$

−
where the scalar 0 < α < 1 is the mixture weight, and p (x) and p (x) are

$$
1 2
$$

univariate Gaussian densities (Equation (6.62)) with different parameters,
i.e., (µ ,σ2) = (µ ,σ2).

$$
1 1 (cid:54) 2 2
$$

Then the mean of the mixture density p(x) is given by the weighted sum
ofthemeansofeachrandomvariable:
E[x]=αµ +(1 α)µ . (6.81)

$$
1 2
$$

−
Thevarianceofthemixturedensity p(x) isgivenby
(cid:16) (cid:17)
V[x] = (cid:2)ασ2 +(1 α)σ2(cid:3)+ (cid:2)αµ2 +(1 α)µ2(cid:3) [αµ +(1 α)µ ]2 .

$$
1 − 2 1 − 2− 1 − 2
$$

(6.82)
Proof The mean of the mixture density p(x) is given by the weighted
sumofthemeansofeachrandomvariable.Weapplythedefinitionofthe
mean(Definition6.4),andpluginourmixture(6.80),whichyields
(cid:90) ∞
E[x] = xp(x)dx (6.83a)

(cid:90) ∞
= αxp (x)+(1 α)xp (x)dx (6.83b)

$$
1 2
$$

(cid:90) ∞ (cid:90) ∞
= α xp (x)dx +(1 α) xp (x)dx (6.83c)

$$
1 2
$$

−∞ −∞

=αµ +(1 α)µ . (6.83d)

$$
1 2
$$

−
To compute the variance, we can use the raw-score version of the vari-
ance from (6.44), which requires an expression of the expectation of the
squaredrandomvariable.Hereweusethedefinitionofanexpectationof
afunction(thesquare)ofarandomvariable(Definition6.3),
(cid:90) ∞
E[x2] = x2p(x)dx (6.84a)

(cid:90) ∞
= αx2p (x)+(1 α)x2p (x)dx (6.84b)

$$
1 2
$$

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

6.5Gaussian Distribution 203
(cid:90) ∞ (cid:90) ∞
= α x2p (x)dx +(1 α) x2p (x)dx (6.84c)

$$
1 2
$$

−∞ −∞

= α(µ2 + σ2)+(1 α)(µ2 + σ2) , (6.84d)

$$
1 1 − 2 2
$$

where in the last equality, we again used the raw-score version of the
variance (6.44) giving σ2 = E[x2] µ2. This is rearranged such that the
−
expectationofasquaredrandomvariableisthesumofthesquaredmean
andthevariance.
Therefore,thevarianceisgivenbysubtracting(6.83d)from(6.84d),
V[x] = E[x2] (E[x])2 (6.85a)
−
= α(µ2 + σ2)+(1 α)(µ2 + σ2) (αµ +(1 α)µ )2 (6.85b)

$$
1 1 − 2 2− 1 − 2
$$

= (cid:2)ασ2 +(1 α)σ2(cid:3)

$$
1 − 2
$$

(cid:16) (cid:17)
+ (cid:2)αµ2 +(1 α)µ2(cid:3) [αµ +(1 α)µ ]2 . (6.85c)

$$
1 − 2− 1 − 2
$$

Remark. The preceding derivation holds for any density, but since the
Gaussian is fully determined by the mean and variance, the mixture den-
sitycanbedeterminedinclosedform.
♦
For a mixture density, the individual components can be considered
to be conditional distributions (conditioned on the component identity).
Equation (6.85c) is an example of the conditional variance formula, also
knownasthe lawoftotalvariance,whichgenerallystatesthatfortworan- lawoftotalvariance
domvariables X and Y itholdsthat V [x] = E [V [x y]]+V [E [x y]],

X YX YX

| |
i.e.,the(total)varianceof X istheexpectedconditionalvarianceplusthe
varianceofaconditionalmean.
We consider in Example 6.17 a bivariate standard Gaussian random
variable X andperformedalineartransformation Ax onit.Theoutcome
isa Gaussianrandomvariablewithmeanzeroandcovariance AA(cid:62).Ob-
serve that adding a constant vector will change the mean of the distribu-
tion, without affecting its variance, that is, the random variable x + µ is
Gaussian with mean µ and identity covariance. Hence, any linear/affine
transformationofa Gaussianrandomvariableis Gaussiandistributed. Anylinear/affine
(cid:0) (cid:1)
Consider a Gaussian distributed random variable X µ, Σ . For transformationofa
a given matrix A of appropriate shape, let Y be a random∼ Nvariable such Gaussianrandom

that y = Ax is a transformed version of x. We can compute the mean of

ybyexploitingthattheexpectationisalinearoperator(6.50)asfollows: distributed.
E[y] = E[Ax] = AE[x] = Aµ . (6.86)
Similarlythevarianceof y canbefoundbyusing(6.51):
V[y] = V[Ax] = AV[x]A(cid:62) = AΣA(cid:62) . (6.87)
Thismeansthattherandomvariable y isdistributedaccordingto
p(y) = (cid:0)y Aµ, AΣA(cid:62)(cid:1). (6.88)
N |

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

204 Probabilityand Distributions
Let us now consider the reverse transformation: when we know that a
random variable has a mean that is a linear transformation of another
randomvariable.Foragivenfullrankmatrix A RM×N,where M (cid:62) N,
∈
let y RM bea Gaussianrandomvariablewithmean Ax,i.e.,
∈
(cid:0) (cid:1)
p(y) = y Ax, Σ . (6.89)
N |
What is the corresponding probability distribution p(x)? If A is invert-
ible, then we can write x = A−1y and apply the transformation in the
previous paragraph. However, in general A is not invertible, and we use
an approach similar to that of the pseudo-inverse (3.57). That is, we pre-
multiply both sides with A(cid:62) and then invert A(cid:62)A, which is symmetric
andpositivedefinite,givingustherelation
y = Ax (A(cid:62)A)−1A(cid:62)y = x . (6.90)
⇐⇒
Hence, x isalineartransformationof y,andweobtain
p(x) = (cid:0)x (A(cid:62)A)−1A(cid:62)y, (A(cid:62)A)−1A(cid:62)ΣA(A(cid:62)A)−1(cid:1) . (6.91)
N |

6.5.4 Sampling from Multivariate Gaussian Distributions

Wewillnotexplainthesubtletiesofrandomsamplingonacomputer,and
the interested reader is referred to Gentle (2004). In the case of a mul-
tivariate Gaussian, this process consists of three stages: first, we need a
source of pseudo-random numbers that provide a uniform sample in the
interval [0,1]; second, we use a non-linear transformation such as the
Box-Mu¨llertransform(Devroye,1986)toobtainasamplefromaunivari-
ate Gaussian; and third, we collate a vector of these samples to obtain a
(cid:0) (cid:1)
samplefromamultivariatestandardnormal 0, I .
N
For a general multivariate Gaussian, that is, where the mean is non
zero and the covariance is not the identity matrix, we use the proper-
ties of linear transformations of a Gaussian random variable. Assume we
are interested in generating samples x ,i = 1,...,n, from a multivariate

Tocomputethe Gaussian distribution with mean µ and covariance matrix Σ. We would
Cholesky like to construct the sample from a sampler that provides samples from
factorizationofa themultivariatestandardnormal (cid:0)0, I(cid:1).
matrix,itisrequired N (cid:0)(cid:1)
To obtain samples from a multivariate normal µ, Σ , we can use

thatthematrixis

N
symmetricand the properties of a linear transformation of a Gaussian random variable:
positivedefinite If x (cid:0)0, I(cid:1), then y = Ax + µ, where AA(cid:62) = Σ is Gaussian dis-
(Section3.2.3). ∼N
tributedwithmean µ andcovariancematrix Σ.Oneconvenientchoiceof

Covariancematrices

A is to use the Cholesky decomposition (Section 4.3) of the covariance

property. matrix Σ = AA(cid:62). The Cholesky decomposition has the benefit that A is
triangular,leadingtoefficientcomputation.

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

6.6Conjugacyandthe Exponential Family 205

6.6 Conjugacy and the Exponential Family

Many of the probability distributions “with names” that we find in statis-
tics textbooks were discovered to model particular types of phenomena.
For example, we have seen the Gaussian distribution in Section 6.5. The
distributions are also related to each other in complex ways (Leemis and
Mc Queston,2008).Forabeginnerinthefield,itcanbeoverwhelmingto
figure out which distribution to use. In addition, many of these distribu-
tionswerediscoveredatatimethatstatisticsandcomputationweredone “Computers”usedto
by pencil and paper. It is natural to ask what are meaningful concepts beajobdescription.
in the computing age (Efron and Hastie, 2016). In the previous section,
we saw that many of the operations required for inference can be conve-
niently calculated when the distribution is Gaussian. It is worth recalling
at this point the desiderata for manipulating probability distributions in
themachinelearningcontext:
1. Thereissome“closureproperty”whenapplyingtherulesofprobability,
e.g., Bayes’ theorem. By closure, we mean that applying a particular
operationreturnsanobjectofthesametype.
2. As we collect more data, we do not need more parameters to describe
thedistribution.
3. Since we are interested in learning from data, we want parameter es-
timationtobehavenicely.
It turns out that the class of distributions called the exponential family exponentialfamily
provides the right balance of generality while retaining favorable compu-
tationandinferenceproperties.Beforeweintroducetheexponentialfam-
ily, let us see three more members of “named” probability distributions,
the Bernoulli (Example 6.8), Binomial (Example 6.9), and Beta (Exam-
ple6.10)distributions.

**Definition (Example 6):**
Example 6.8

The Bernoulli distribution is a distribution for a single binary random Bernoulli
variable X withstate x 0,1 .Itisgovernedbyasinglecontinuouspa- distribution
∈{ }
rameter µ [0, 1] thatrepresentstheprobabilityof X = 1.The Bernoulli
∈
distribution Ber(µ) isdefinedas
p(x µ) = µx(1 µ)1−x , x 0, 1 , (6.92)
| − ∈{}
E[x] = µ, (6.93)
V[x] = µ(1 µ) , (6.94)
−
where E[x] and V[x] are the mean and variance of the binary random
variable X.

An example where the Bernoulli distribution can be used is when we
areinterestedinmodelingtheprobabilityof“heads”whenflippingacoin.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

206 Probabilityand Distributions

| col_0 | col_1 | col_2 | col_3 | col_4 | col_5 | col_6 | col_7 | col_8 | col_9 | col_10 | col_11 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
|  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |


(
p

| col_0 | col_1 |
| --- | --- |
|  |  |


0.0
0.0 2.5 5.0 7.5 10.0 12.5 15.0
Number m ofobservations x =1in N =15experiments

Remark. The rewriting above of the Bernoulli distribution, where we use
Booleanvariablesasnumerical 0 or 1 andexpressthemintheexponents,
is a trick that is often used in machine learning textbooks. Another oc-
curenceofthisiswhenexpressingthe Multinomialdistribution.
♦

**Definition (Example 6):**
Example 6.9 (Binomial Distribution)

Binomial The Binomialdistribution isageneralizationofthe Bernoullidistribution
distribution to a distribution over integers (illustrated in Figure 6.10). In particular,
the Binomial can be used to describe the probability of observing m oc-
currences of X = 1 in a set of N samples from a Bernoulli distribution
where p(X = 1) = µ [0,1]. The Binomial distribution Bin(N,µ) is
∈
definedas
(cid:32) (cid:33)
N
p(m N,µ) = µm(1 µ)N−m , (6.95)
| m −
E[m] = Nµ, (6.96)
V[m] = Nµ(1 µ) , (6.97)
−
where E[m] and V[m] arethemeanandvarianceof m,respectively.

Anexamplewherethe Binomialcouldbeusedisifwewanttodescribe
the probability of observing m “heads” in N coin-flip experiments if the
probabilityforobservingheadinasingleexperimentis µ.

**Definition (Example 6):**
Example 6.10 (Beta Distribution)

We may wish to model a continuous random variable on a finite interval.
Betadistribution The Beta distribution is a distribution over a continuous random variable
µ [0,1],whichisoftenusedtorepresenttheprobabilityforsomebinary
∈
event(e.g.,theparametergoverningthe Bernoullidistribution).The Beta

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

6.6Conjugacyandthe Exponential Family 207

distribution Beta(α,β) (illustrated in Figure 6.11) itself is governed by
twoparameters α > 0, β > 0 andisdefinedas
Γ(α + β)
p(µ α,β) = µα−1(1 µ)β−1 (6.98)
| Γ(α)Γ(β) −
α αβ
E[µ] = , V[µ] = (6.99)
α + β (α + β)2(α + β +1)
where Γ( ) isthe Gammafunctiondefinedas
·
(cid:90) ∞
Γ(t) := xt−1 exp( x)dx, t > 0 . (6.100)
−

$$
0
$$

Γ(t +1) = t Γ(t) . (6.101)
Note that the fraction of Gamma functions in (6.98) normalizes the Beta
distribution.

| α=0.5=β
α=1=β
α=2,β=0.3
α=4,β=10
α=5,β=1 |
| --- |
|  |


µ|

( 4

0
0.0 0.2 0.4 0.6 0.8 1.0
µ

Intuitively, α movesprobabilitymasstoward 1,whereas β movesprob-
abilitymasstoward 0.Therearesomespecialcases(Murphy,2012):
For α = 1 = β,weobtaintheuniformdistribution [0, 1].
U
For α,β < 1,wegetabimodaldistributionwithspikesat 0 and 1.
For α,β > 1,thedistributionisunimodal.
For α,β > 1 and α = β, the distribution is unimodal, symmetric, and
centeredintheinterval [0, 1],i.e.,themode/meanisat 1.

$$
2
$$

Remark. There is a whole zoo of distributions with names, and they are
related in different ways to each other (Leemis and Mc Queston, 2008).
It is worth keeping in mind that each named distribution is created for a
particular reason, but may have other applications. Knowing the reason
behind the creation of a particular distribution often allows insight into
howtobestuseit.Weintroducedprecedingthreedistributionstobeable

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

208 Probabilityand Distributions
to illustrate the concepts of conjugacy (Section 6.6.1) and exponential
families(Section6.6.3).
♦

6.6.1 Conjugacy

According to Bayes’ theorem (6.23), the posterior is proportional to the
product of the prior and the likelihood. The specification of the prior can
be tricky for two reasons: First, the prior should encapsulate our knowl-
edge about the problem before we see any data. This is often difficult to
describe.Second,itisoftennotpossibletocomputetheposteriordistribu-
tionanalytically.However,therearesomepriorsthatarecomputationally
conjugateprior convenient: conjugatepriors.

conjugate Definition 6.13 (Conjugate Prior). A prior is conjugate for the likelihood

functioniftheposteriorisofthesameform/typeastheprior.
Conjugacy is particularly convenient because we can algebraically cal-
culate our posterior distribution by updating the parameters of the prior
distribution.
Remark. Whenconsideringthegeometryofprobabilitydistributions,con-
jugatepriorsretainthesamedistancestructureasthelikelihood(Agarwal
and Daum´e III,2010).
♦
Tointroduceaconcreteexampleofconjugatepriors,wedescribein Ex-
ample 6.11 the Binomial distribution (defined on discrete random vari-
ables) and the Beta distribution (defined on continuous random vari-
ables).

**Definition (Example 6):**
Example 6.11 (Beta-Binomial Conjugacy)

Considera Binomialrandomvariable x Bin(N,µ) where
∼
(cid:32) (cid:33)
N
p(x N,µ) = µx(1 µ)N−x , x = 0, 1,...,N , (6.102)
| x −
is the probability of finding x times the outcome “heads” in N coin flips,
where µ is the probability of a “head”. We place a Beta prior on the pa-
rameter µ,thatis, µ Beta(α,β),where
∼
Γ(α + β)
p(µ α,β) = µα−1(1 µ)β−1 . (6.103)
| Γ(α)Γ(β) −
Ifwenowobservesomeoutcome x = h,thatis,wesee h headsin N coin
flips,wecomputetheposteriordistributionon µ as
p(µ x = h,N,α,β) p(x N,µ)p(µ α,β) (6.104a)
| ∝| |

µh(1 µ)(N−h)µα−1(1 µ)β−1 (6.104b)

∝− −

= µh+α−1(1 µ)(N−h)+β−1 (6.104c)

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

6.6Conjugacyandthe Exponential Family 209

Likelihood Conjugateprior Posterior Table6.2Examples

Bernoulli Beta Beta ofconjugatepriors
Binomial Beta Beta forcommon
Gaussian Gaussian/inverse Gamma Gaussian/inverse Gamma likelihoodfunctions.
Gaussian Gaussian/inverse Wishart Gaussian/inverse Wishart
Multinomial Dirichlet Dirichlet

Beta(h + α,N h + β) , (6.104d)
∝ −
i.e., the posterior distribution is a Beta distribution as the prior, i.e., the
Beta prior is conjugate for the parameter µ in the Binomial likelihood
function.

In the following example, we will derive a result that is similar to the
Beta-Binomialconjugacyresult.Herewewillshowthatthe Betadistribu-
tionisaconjugatepriorforthe Bernoullidistribution.

**Definition (Example 6):**
Example 6.12 (Beta-Bernoulli Conjugacy)

Let x 0, 1 be distributed according to the Bernoulli distribution with
∈{ }
parameter θ [0, 1], that is, p(x = 1 θ) = θ. This can also be expressed
∈ |
as p(x θ) = θx(1 θ)1−x. Let θ be distributed according to a Beta distri-
| −
butionwithparameters α,β,thatis, p(θ α,β) θα−1(1 θ)β−1.
| ∝ −
Multiplyingthe Betaandthe Bernoullidistributions,weget
p(θ x,α,β) = p(x θ)p(θ α,β) (6.105a)
| ||

θx(1 θ)1−xθα−1(1 θ)β−1 (6.105b)

∝− −

= θα+x−1(1 θ)β+(1−x)−1 (6.105c)

−
p(θ α + x,β +(1 x)) . (6.105d)
∝| −
Thelastlineisthe Betadistributionwithparameters (α + x,β +(1 x)).
−

Table6.2listsexamplesforconjugatepriorsfortheparametersofsome
standard likelihoods used in probabilistic modeling. Distributions such as The Gammaprioris
Multinomial,inverse Gamma,inverse Wishart,and Dirichletcanbefound conjugateforthe

precision(inverse

inanystatisticaltext,andaredescribedin Bishop(2006),forexample.

variance)inthe

The Betadistributionistheconjugatepriorfortheparameter µ inboth

univariate Gaussian

the Binomialandthe Bernoullilikelihood.Fora Gaussianlikelihoodfunc- likelihood,andthe
tion, we can place a conjugate Gaussian prior on the mean. The reason Wishartprioris
why the Gaussian likelihood appears twice in the table is that we need conjugateforthe

precisionmatrix

to distinguish the univariate from the multivariate case. In the univariate

(inversecovariance

(scalar) case, the inverse Gamma is the conjugate prior for the variance. matrix)inthe
In the multivariate case, we use a conjugate inverse Wishart distribution multivariate
asaprioronthecovariancematrix.The Dirichletdistributionistheconju- Gaussianlikelihood.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

210 Probabilityand Distributions
gate prior for the multinomial likelihood function. For further details, we
referto Bishop(2006).

6.6.2 Sufficient Statistics

Recall that a statistic of a random variable is a deterministic function of
that random variable. For example, if x = [x ,...,x ](cid:62) is a vector of

$$
1 N
$$

(cid:0) (cid:1)
univariate Gaussian random variables, that is, x µ, σ2 , then the

∼ N
sample mean µˆ = 1 (x + + x ) is a statistic. Sir Ronald Fisher dis-

$$
N 1 ··· N
$$

sufficientstatistics covered the notion of sufficient statistics: the idea that there are statistics
that will contain all available information that can be inferred from data
correspondingtothedistributionunderconsideration.Inotherwords,suf-
ficientstatisticscarryalltheinformationneededtomakeinferenceabout
the population, that is, they are the statistics that are sufficient to repre-
sentthedistribution.
Forasetofdistributionsparametrizedby θ,let X bearandomvariable
withdistribution p(x θ ) givenanunknown θ .Avector φ(x) ofstatistics

$$
0 0
$$

|
is called sufficient statistics for θ if they contain all possible informa-

$$
0
$$

tionabout θ .Tobemoreformalabout“containallpossibleinformation”,

$$
0
$$

this means that the probability of x given θ can be factored into a part
that does not depend on θ, and a part that depends on θ only via φ(x).
The Fisher-Neyman factorization theorem formalizes this notion, which
westatein Theorem6.14withoutproof.

**Theorem (Theorem 6):**
Theorem 6.14 (Fisher-Neyman). [Theorem 6.5 in Lehmann and Casella

Fisher-Neyman (1998)] Let X have probability density function p(x θ). Then the statistics
|
theorem φ(x) aresufficientfor θ ifandonlyif p(x θ) canbewrittenintheform
|
p(x θ) = h(x)g (φ(x)) , (6.106)

|
where h(x) is a distribution independent of θ and g captures all the depen-

denceon θ viasufficientstatistics φ(x).
If p(x θ) doesnotdependon θ,then φ(x) istriviallyasufficientstatistic
|
for any function φ. The more interesting case is that p(x θ) is dependent
|
only on φ(x) and not x itself. In this case, φ(x) is a sufficient statistic for
θ.
In machine learning, we consider a finite number of samples from a
distribution. One could imagine that for simple distributions (such as the
Bernoulli in Example 6.8) we only need a small number of samples to
estimate the parameters of the distributions. We could also consider the
opposite problem: If we have a set of data (a sample from an unknown
distribution), which distribution gives the best fit? A natural question to
ask is, as we observe more data, do we need more parameters θ to de-
scribe the distribution? It turns out that the answer is yes in general, and
thisisstudiedinnon-parametricstatistics(Wasserman,2007).Aconverse
questionistoconsiderwhichclassofdistributionshavefinite-dimensional

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

6.6Conjugacyandthe Exponential Family 211
sufficient statistics, that is the number of parameters needed to describe
them does not increase arbitrarily. The answer is exponential family dis-
tributions,describedinthefollowingsection.

6.6.3 Exponential Family

There are three possible levels of abstraction we can have when con-
sidering distributions (of discrete or continuous random variables). At
level one (the most concrete end of the spectrum), we have a particu-
lar named distribution with fixed parameters, for example a univariate
(cid:0) (cid:1)
Gaussian 0,1 withzeromeanandunitvariance.Inmachinelearning,
N
we often use the second level of abstraction, that is, we fix the paramet-
ricform(theunivariate Gaussian)andinfertheparametersfromdata.For
(cid:0) (cid:1)
example,weassumeaunivariate Gaussian µ,σ2 withunknownmean
N
µ and unknown variance σ2, and use a maximum likelihood fit to deter-
mine the best parameters (µ,σ2). We will see an example of this when
considering linear regression in Chapter 9. A third level of abstraction is
toconsiderfamiliesofdistributions,andinthisbook,weconsidertheex-
ponential family. The univariate Gaussian is an example of a member of
theexponentialfamily.Manyofthewidelyusedstatisticalmodels,includ-
ing all the “named” models in Table 6.2, are members of the exponential
family.Theycanallbeunifiedintooneconcept(Brown,1986).
Remark. A brief historical anecdote: Like many concepts in mathemat-
ics and science, exponential families were independently discovered at
the same time by different researchers. In the years 1935–1936, Edwin
Pitman in Tasmania, Georges Darmois in Paris, and Bernard Koopman in
New Yorkindependentlyshowedthattheexponentialfamiliesaretheonly
families that enjoy finite-dimensional sufficient statistics under repeated
independentsampling(Lehmannand Casella,1998).
♦
An exponential family is a family of probability distributions, parame- exponentialfamily
terizedby θ RD,oftheform
∈
p(x θ) = h(x)exp( θ, φ(x) A(θ)) , (6.107)
| (cid:104)(cid:105)−
where φ(x) isthevectorofsufficientstatistics.Ingeneral,anyinnerprod-
uct(Section3.2)canbeusedin(6.107),andforconcretenesswewilluse
thestandarddotproducthere( θ, φ(x) = θ(cid:62)φ(x)).Notethattheform
(cid:104) (cid:105)
oftheexponentialfamilyisessentiallyaparticularexpressionof g (φ(x))

inthe Fisher-Neymantheorem(Theorem6.14).
The factor h(x) can be absorbed into the dot product term by adding
another entry (logh(x)) to the vector of sufficient statistics φ(x), and
constraining the corresponding parameter θ = 1. The term A(θ) is the

$$
0
$$

normalizationconstantthatensuresthatthedistributionsumsuporinte-
grates to one and is called the log-partition function. A good intuitive no- log-partition
tion of exponential families can be obtained by ignoring these two terms function

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

212 Probabilityand Distributions
andconsideringexponentialfamiliesasdistributionsoftheform
p(x θ) exp (cid:0)θ(cid:62)φ(x)(cid:1) . (6.108)
| ∝
naturalparameters For this form of parametrization, the parameters θ are called the natural
parameters. At first glance, it seems that exponential families are a mun-
danetransformationbyaddingtheexponentialfunctiontotheresultofa
dot product. However, there are many implications that allow for conve-
nient modeling and efficient computation based on the fact that we can
captureinformationaboutdatain φ(x).

**Definition (Example 6):**
Example 6.13 (Gaussian as Exponential Family)

(cid:20) (cid:21)
(cid:0)(cid:1) x
Considertheunivariate Gaussiandistribution µ, σ2 .Let φ(x) = .
N x2
Thenbyusingthedefinitionoftheexponentialfamily,
p(x θ) exp(θ x + θ x2) . (6.109)

$$
1 2
$$

| ∝
Setting
(cid:20) µ 1 (cid:21)(cid:62)
θ= , (6.110)
σ2 −2σ2
andsubstitutinginto(6.109),weobtain
(cid:18)µx x2(cid:19) (cid:18) 1 (cid:19)
p(x θ) exp exp (x µ)2 . (6.111)
| ∝ σ2 − 2σ2 ∝ −2σ2 −
Therefore, the univariate Gaussian distribution is a member of the expo-
(cid:20) (cid:21)
x
nential family with sufficient statistic φ(x) = , and natural parame-
x2
tersgivenby θ in(6.110).

**Definition (Example 6):**
Example 6.14 (Bernoulli as Exponential Family)

Recallthe Bernoullidistributionfrom Example6.8
p(x µ) = µx(1 µ)1−x , x 0, 1 . (6.112)
| − ∈{}
Thiscanbewritteninexponentialfamilyform
p(x µ) = exp (cid:2)log (cid:0)µx(1 µ)1−x(cid:1)(cid:3) (6.113a)
| −
= exp[x log µ +(1 x)log(1 µ)] (6.113b)
− −
= exp[x log µ x log(1 µ)+log(1 µ)] (6.113c)
− − −
(cid:104) (cid:105)
=exp xlog µ +log(1 µ) . (6.113d)

1−µ −

The last line (6.113d) can be identified as being in exponential family
form(6.107)byobservingthat
h(x) = 1 (6.114)

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

6.6Conjugacyandthe Exponential Family 213

θ=log µ (6.115)

$$
1−µ
$$

φ(x) = x (6.116)
A(θ) = log(1 µ) = log(1+exp(θ)). (6.117)
− −
Therelationshipbetween θ and µ isinvertiblesothat
1
µ= . (6.118)
1+exp( θ)
−
Therelation(6.118)isusedtoobtaintherightequalityof(6.117).

Remark. Therelationshipbetweentheoriginal Bernoulliparameter µ and
the natural parameter θ is known as the sigmoid or logistic function. Ob- sigmoid
serve that µ (0,1) but θ R, and therefore the sigmoid function
∈ ∈
squeezes a real value into the range (0, 1). This property is useful in ma-
chinelearning,forexampleitisusedinlogisticregression(Bishop,2006,
section4.3.2),aswellasasanonlinearactivationfunctionsinneuralnet-
works(Goodfellowetal.,2016,chapter6).
♦
Itisoftennotobvioushowtofindtheparametricformoftheconjugate
distribution of a particular distribution (for example, those in Table 6.2).
Exponential families provide a convenient way to find conjugate pairs of
distributions. Consider the random variable X is a member of the expo-
nentialfamily(6.107):
p(x θ) = h(x)exp( θ, φ(x) A(θ)) . (6.119)
| (cid:104)(cid:105)−
Every member of the exponential family has a conjugate prior (Brown,
1986)
(cid:18)(cid:28)(cid:20)(cid:21)(cid:20) (cid:21)(cid:29) (cid:19)
γ θ
p(θ γ) = h (θ)exp 1 , A (γ) , (6.120)
| c γ2 A(θ) − c
−
(cid:20) (cid:21)
γ
where γ = 1 has dimension dim(θ) + 1. The sufficient statistics of
γ

$$
2
$$

(cid:20) (cid:21)
θ
the conjugate prior are . By using the knowledge of the general
A(θ)
−
formofconjugatepriorsforexponentialfamilies,wecanderivefunctional
formsofconjugatepriorscorrespondingtoparticulardistributions.

**Definition (Example 6):**
Example 6.15

Recalltheexponentialfamilyformofthe Bernoullidistribution(6.113d)
(cid:20)µ (cid:21)
p(x µ)=exp xlog +log(1 µ) . (6.121)
| 1µ −
−

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

214 Probabilityand Distributions

Thecanonicalconjugatepriorhastheform
µ (cid:20) µ (cid:21)
p(µ α,β) = exp α log +(β + α)log(1 µ) A (γ) ,
| 1 µ 1 µ − − c
− −
(6.122)
where we defined γ := [α,β + α](cid:62) and h (µ) := µ/(1 µ). Equa-

−
tion(6.122)thensimplifiesto
p(µ α,β) = exp[(α 1)log µ +(β 1)log(1 µ) A (α,β)] .

| − − −−
(6.123)
Puttingthisinnon-exponentialfamilyformyields
p(µ α,β) µα−1(1 µ)β−1 , (6.124)
| ∝ −
which we identify as the Beta distribution (6.98). In example 6.12, we
assumed that the Beta distribution is the conjugate prior of the Bernoulli
distribution and showed that it was indeed the conjugate prior. In this
example, we derived the form of the Beta distribution by looking at the
canonicalconjugatepriorofthe Bernoullidistributioninexponentialfam-
ilyform.

As mentioned in the previous section, the main motivation for expo-
nential families is that they have finite-dimensional sufficient statistics.
Additionally,conjugatedistributionsareeasytowritedown,andthecon-
jugate distributions also come from an exponential family. From an infer-
ence perspective, maximum likelihood estimation behaves nicely because
empiricalestimatesofsufficientstatisticsareoptimalestimatesofthepop-
ulation values of sufficient statistics (recall the mean and covariance of a
Gaussian). From an optimization perspective, the log-likelihood function
is concave, allowing for efficient optimization approaches to be applied
(Chapter7).

6.7 Change of Variables/Inverse Transform

It may seem that there are very many known distributions, but in reality
the set of distributions for which we have names is quite limited. There-
fore, it is often useful to understand how transformed random variables
are distributed. For example, assuming that X is a random variable dis-
(cid:0) (cid:1)
tributed according to the univariate normal distribution 0, 1 , what is
N
the distribution of X2? Another example, which is quite common in ma-
chine learning, is, given that X and X are univariate standard normal,

$$
1 2
$$

whatisthedistributionof 1(X + X )?

$$
2 1 2
$$

One option to work out the distribution of 1(X + X ) is to calculate

$$
2 1 2
$$

the meanand varianceof X and X and thencombine them.As we saw

$$
1 2
$$

in Section6.4.4,wecancalculatethemeanandvarianceofresultingran-
dom variables when we consider affine transformations of random vari-

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

6.7Changeof Variables/Inverse Transform 215
ables. However, we may not be able to obtain the functional form of the
distribution under transformations. Furthermore, we may be interested
in nonlinear transformations of random variables for which closed-form
expressionsarenotreadilyavailable.
Remark (Notation). Inthissection,wewillbeexplicitaboutrandomvari-
ables and the values they take. Hence, recall that we use capital letters
X,Y to denote random variables and small letters x,y to denote the val-
uesinthetargetspace thattherandomvariablestake.Wewillexplicitly
T
write pmfs of discrete random variables X as P(X = x). For continuous
randomvariables X (Section6.2.2),thepdfiswrittenas f(x) andthecdf
iswrittenas F (x).

♦
We will look at two approaches for obtaining distributions of transfor-
mations of random variables: a direct approach using the definition of a
cumulative distribution function and a change-of-variable approach that
usesthechainruleofcalculus(Section5.2.2).Thechange-of-variableap- Momentgenerating
proach is widely used because it provides a “recipe” for attempting to functionscanalso

compute the resulting distribution due to a transformation. We will ex-

transformationsof

plainthetechniquesforunivariaterandomvariables,andwillonlybriefly

providetheresultsforthegeneralcaseofmultivariaterandomvariables. variables(Casella
Transformations of discrete random variables can be understood di- and Berger,2002,
rectly.Supposethatthereisadiscreterandomvariable X withpmf P (X = chapter2).
x) (Section 6.2.1), and an invertible function U(x). Consider the trans-
formedrandomvariable Y := U(X),withpmf P (Y = y).Then
P (Y = y) = P (U(X) = y) transformationof interest (6.125a)
= P (X = U−1(y)) inverse (6.125b)
where we can observe that x = U−1(y). Therefore, for discrete random
variables,transformationsdirectlychangetheindividualevents(withthe
probabilitiesappropriatelytransformed).

6.7.1 Distribution Function Technique

Thedistributionfunctiontechniquegoesbacktofirstprinciples,anduses
thedefinitionofacdf F (x) = P (X (cid:54) x) andthefactthatitsdifferential

is the pdf f(x) (Wasserman, 2004, chapter 2). For a random variable X
andafunction U,wefindthepdfoftherandomvariable Y := U(X) by
1. Findingthecdf:
F (y) = P (Y (cid:54) y) (6.126)

2. Differentiatingthecdf F (y) togetthepdf f(y).

d
f(y) = F (y) . (6.127)
dy Y

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

216 Probabilityand Distributions
Wealsoneedtokeepinmindthatthedomainoftherandomvariablemay
havechangedduetothetransformationby U.

**Definition (Example 6):**
Example 6.16

Let X be a continuous random variable with probability density function
on 0 (cid:54) x (cid:54) 1
f(x) = 3x2 . (6.128)
Weareinterestedinfindingthepdfof Y = X2.
Thefunction f isanincreasingfunctionof x,andthereforetheresulting
valueof y liesintheinterval [0, 1].Weobtain
F (y) = P(Y (cid:54) y) definitionof cdf (6.129a)

= P (X2 (cid:54) y) transformationof interest (6.129b)
= P (X (cid:54) y 21 ) inverse (6.129c)
= FX(y 21 ) definitionof cdf (6.129d)

(cid:90) y21

= 3t2dt cdfasadefiniteintegral (6.129e)

$$
0 1
$$

= (cid:2)t3(cid:3)t=y2 resultof integration (6.129f)

$$
t=0
$$

= y 23 , 0 (cid:54) y (cid:54) 1 . (6.129g)
Therefore,thecdfof Y is
FY (y) = y 23 (6.130)
for 0 (cid:54) y (cid:54) 1.Toobtainthepdf,wedifferentiatethecdf
d 3
f(y) = dy FY (y) = 2y 12 (6.131)
for 0 (cid:54) y (cid:54) 1.

In Example6.16,weconsideredastrictlymonotonicallyincreasingfunc-
Functionsthathave tion f(x) = 3x2. This means that we could compute an inverse function.
inversesarecalled In general, we require that the function of interest y = U(x) has an in-
bijectivefunctions verse x = U−1(y). A useful result can be obtained by considering the cu-

(Section2.7).

mulative distribution function F (x) of a random variable X, and using

itasthetransformation U(x).Thisleadstothefollowingtheorem.

Theorem6.15. [Theorem2.1.10in Casellaand Berger(2002)]Let X bea

continuous random variable with a strictly monotonic cumulative distribu-
tionfunction F (x).Thentherandomvariable Y definedas

Y := F (x) (6.132)

hasauniformdistribution.

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

6.7Changeof Variables/Inverse Transform 217
Theorem 6.15 is known as the probability integral transform, and it is probabilityintegral
usedtoderivealgorithmsforsamplingfromdistributionsbytransforming transform
the result of sampling from a uniform random variable (Bishop, 2006).
Thealgorithmworksbyfirstgeneratingasamplefromauniformdistribu-
tion, then transforming it by the inverse cdf (assuming this is available)
to obtain a sample from the desired distribution. The probability integral
transformisalsousedforhypothesistestingwhetherasamplecomesfrom
aparticulardistribution(Lehmannand Romano,2005).Theideathatthe
output of a cdf gives a uniform distribution also forms the basis of copu-
las(Nelsen,2006).

6.7.2 Change of Variables

The distribution function technique in Section 6.7.1 is derived from first
principles, based on the definitions of cdfs and using properties of in-
verses,differentiation,andintegration.Thisargumentfromfirstprinciples
reliesontwofacts:
1. Wecantransformthecdfof Y intoanexpressionthatisacdfof X.
2. Wecandifferentiatethecdftoobtainthepdf.
Letusbreakdownthereasoningstepbystep,withthegoalofunderstand-
ingthemoregeneralchange-of-variablesapproachin Theorem6.16. Changeofvariables

inprobabilityrelies

Remark. The name “change of variables” comes from the idea of chang-

ing the variable of integration when faced with a difficult integral. For

change-of-variables

univariatefunctions,weusethesubstitutionruleofintegration, methodin

calculus(Tandra,

(cid:90) (cid:90)
f(g(x))g(cid:48)(x)dx = f(u)du, where u = g(x) . (6.133) 2014).

Thederivationofthisruleisbasedonthechainruleofcalculus(5.32)and
byapplyingtwicethefundamentaltheoremofcalculus.Thefundamental
theoremofcalculusformalizesthefactthatintegrationanddifferentiation
are somehow “inverses” of each other. An intuitive understanding of the
rule can be obtained by thinking (loosely) about small changes (differen-
tials)totheequation u = g(x),thatisbyconsidering ∆u = g(cid:48)(x)∆x asa
differentialof u = g(x).Bysubsituting u = g(x),theargumentinsidethe
integralontheright-handsideof(6.133)becomes f(g(x)).Bypretending
that the term du can be approximated by du ∆u = g(cid:48)(x)∆x, and that
≈
dx ∆x,weobtain(6.133).
≈ ♦
Consider a univariate random variable X, and an invertible function
U, which gives us another random variable Y = U(X). We assume that
random variable X has states x [a,b]. By the definition of the cdf, we
∈
have
F (y) = P (Y (cid:54) y) . (6.134)

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

218 Probabilityand Distributions
Weareinterestedinafunction U oftherandomvariable
P (Y (cid:54) y) = P (U(X) (cid:54) y) , (6.135)
where we assume that the function U is invertible. An invertible function
onanintervaliseitherstrictlyincreasingorstrictlydecreasing.Inthecase
that U isstrictlyincreasing,thenitsinverse U−1 isalsostrictlyincreasing.
Byapplyingtheinverse U−1 totheargumentsof P (U(X) (cid:54) y),weobtain
P (U(X) (cid:54) y) = P (U−1(U(X)) (cid:54) U−1(y)) = P (X (cid:54) U−1(y)) .
(6.136)
Theright-mosttermin(6.136)isanexpressionofthecdfof X.Recallthe
definitionofthecdfintermsofthepdf

(cid:90) U−1(y)

P (X (cid:54) U−1(y)) = f(x)dx. (6.137)

Nowwehaveanexpressionofthecdfof Y intermsof x:

(cid:90) U−1(y)

F (y) = f(x)dx. (6.138)

Toobtainthepdf,wedifferentiate(6.138)withrespectto y:

d d (cid:90) U−1(y)

f(y) = F (y) = f(x)dx. (6.139)
dyy dy

Note that the integral on the right-hand side is with respect to x, but we
need an integral with respect to y because we are differentiating with
respectto y.Inparticular,weuse(6.133)togetthesubstitution
(cid:90) (cid:90)
f(U−1(y))U−1(cid:48)(y)dy = f(x)dx where x = U−1(y) . (6.140)
Using(6.140)ontheright-handsideof(6.139)givesus

d (cid:90) U−1(y)

f(y) = f (U−1(y))U−1(cid:48)(y)dy. (6.141)
dy x

We then recall that differentiation is a linear operator and we use the
subscript x toremindourselvesthat f (U−1(y)) isafunctionof x andnot

y.Invokingthefundamentaltheoremofcalculusagaingivesus
(cid:18) (cid:19)
d
f(y) = f (U−1(y)) U−1(y) . (6.142)
x ·dy
Recallthatweassumedthat U isastrictlyincreasingfunction.Fordecreas-
ing functions, it turns out that we have a negative sign when we follow
thesamederivation.Weintroducetheabsolutevalueofthedifferentialto
havethesameexpressionforbothincreasinganddecreasing U:
(cid:12) (cid:12)
(cid:12)d (cid:12)
f(y) = fx(U−1(y)) · (cid:12)(cid:12)dy U−1(y)(cid:12)(cid:12) . (6.143)

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

6.7Changeof Variables/Inverse Transform 219
(cid:12) (cid:12)
This is called the change-of-variable technique. The term (cid:12)(cid:12)ddy U−1(y)(cid:12)(cid:12) in change-of-variable
(6.143) measures how much a unit volume changes when applying U technique
(seealsothedefinitionofthe Jacobianin Section5.3).
Remark. Incomparisontothediscretecasein(6.125b),wehaveanaddi-
(cid:12) (cid:12)
tionalfactor (cid:12) d U−1(y)(cid:12).Thecontinuouscaserequiresmorecarebecause
(cid:12)dy (cid:12)
P(Y = y) = 0 for all y. The probability density function f(y) does not
haveadescriptionasaprobabilityofaneventinvolving y.
♦
Sofarinthissection,wehavebeenstudyingunivariatechangeofvari-
ables. The case for multivariate random variables is analogous, but com-
plicated by fact that the absolute value cannot be used for multivariate
functions. Instead, we use the determinant of the Jacobian matrix. Recall
from (5.58) that the Jacobian is a matrix of partial derivatives, and that
the existence of a nonzero determinant shows that we can invert the Ja-
cobian. Recall the discussion in Section 4.1 that the determinant arises
because our differentials (cubes of volume) are transformed into paral-
lelepipeds by the Jacobian. Let us summarize preceding the discussion in
thefollowing theorem,whichgives usa recipeformultivariate changeof
variables.

Theorem6.16. [Theorem17.2in Billingsley(1995)]Let f(x) bethevalue

oftheprobabilitydensityofthemultivariatecontinuousrandomvariable X.
If the vector-valued function y = U(x) is differentiable and invertible for
all values within the domain of x, then for corresponding values of y, the
probabilitydensityof Y = U(X) isgivenby
(cid:12)(cid:12) (cid:18)∂ (cid:19)(cid:12)(cid:12)
f(y) = f (U−1(y)) (cid:12)det U−1(y) (cid:12) . (6.144)
x ·(cid:12) ∂y (cid:12)
Thetheoremlooksintimidatingatfirstglance,butthekeypointisthat
a change of variable of a multivariate random variable follows the pro-
cedure of the univariate change of variable. First we need to work out
the inverse transform, and substitute that into the density of x. Then we
calculate the determinant of the Jacobian and multiply the result. The
followingexampleillustratesthecaseofabivariaterandomvariable.

**Definition (Example 6):**
Example 6.17

(cid:20) (cid:21)
x
Considerabivariaterandomvariable X withstates x = 1 andproba-
x

$$
2
$$

bilitydensityfunction
(cid:32) (cid:33)
(cid:18)(cid:20) (cid:21)(cid:19) (cid:20) (cid:21)(cid:62)(cid:20) (cid:21)
x 1 1x x
f 1 = exp 1 1 . (6.145)
x2 2π −2 x2 x2
Weusethechange-of-variabletechniquefrom Theorem6.16toderivethe

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

220 Probabilityand Distributions

effect of a linear transformation (Section 2.7) of the random variable.

Consideramatrix A R2×2 definedas

∈
(cid:20) (cid:21)
a b
A= . (6.146)
c d
We are interested in finding the probability density function of the trans-
formedbivariaterandomvariable Y withstates y = Ax.
Recallthatforchangeofvariableswerequiretheinversetransformation
of x as a function of y. Since we consider linear transformations, the
inverse transformation is given by the matrix inverse (see Section 2.2.2).
For 2 2 matrices,wecanexplicitlywriteouttheformula,givenby
×
(cid:20)(cid:21) (cid:20)(cid:21) (cid:20) (cid:21)(cid:20)(cid:21)
x y 1 d by

$$
1 =A−1 1 = − 1 .
$$ ((6.147))

xy ad bc cay

$$
22 2
$$

− −
Observe that ad bc is the determinant (Section 4.1) of A. The corre-
−
spondingprobabilitydensityfunctionisgivenby
1(cid:16) (cid:17)
f(x) = f(A−1y) = exp 1y(cid:62)A−(cid:62)A−1y . (6.148)
2π −2
Thepartialderivativeofamatrixtimesavectorwithrespecttothevector
isthematrixitself(Section5.5),andtherefore
∂
A−1y = A−1 . (6.149)
∂y
Recall from Section 4.1 that the determinant of the inverse is the inverse
ofthedeterminantsothatthedeterminantofthe Jacobianmatrixis
(cid:18)∂ (cid:19) 1
det A−1y= . (6.150)
∂y ad bc
−
We are now able to apply the change-of-variable formula from Theo-
rem6.16bymultiplying(6.148)with(6.150),whichyields
f(y) = f(x) (cid:12)(cid:12)(cid:12)det (cid:18) ∂ A−1y(cid:19)(cid:12)(cid:12)(cid:12) (6.151a)
(cid:12) ∂y (cid:12)
1(cid:16) (cid:17)
= exp 1y(cid:62)A−(cid:62)A−1y ad bc −1. (6.151b)
2π −2 | − |

While Example 6.17 is based on a bivariate random variable, which al-
lowsustoeasilycomputethematrixinverse,theprecedingrelationholds
forhigherdimensions.
Remark. Wesawin Section6.5thatthedensity f(x) in(6.148)isactually
thestandard Gaussiandistribution,andthetransformeddensity f(y) isa
bivariate Gaussianwithcovariance Σ = AA(cid:62).
♦
We will use the ideas in this chapter to describe probabilistic modeling

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

6.8Further Reading 221
in Section8.4,aswellasintroduceagraphicallanguagein Section8.5.We
will see direct machine learning applications of these ideas in Chapters 9
and11.

6.8 Further Reading

This chapter is rather terse at times. Grinstead and Snell (1997) and
Walpole et al. (2011) provide more relaxed presentations that are suit-
able for self-study. Readers interested in more philosophical aspects of
probability should consider Hacking (2001), whereas an approach that
is more related to software engineering is presented by Downey (2014).
An overview of exponential families can be found in Barndorff-Nielsen
(2014). We will see more about how to use probability distributions to
model machine learning tasks in Chapter 8. Ironically, the recent surge
in interest in neural networks has resulted in a broader appreciation of
probabilisticmodels.Forexample,theideaofnormalizingflows(Jimenez
Rezendeand Mohamed,2015)reliesonchangeofvariablesfortransform-
ingrandomvariables.Anoverviewofmethodsforvariationalinferenceas
applied to neural networks is described in chapters 16 to 20 of the book
by Goodfellowetal.(2016).
Wesidesteppedalargepartofthedifficultyincontinuousrandomvari-
ablesbyavoidingmeasuretheoreticquestions(Billingsley,1995;Pollard,
2002),andbyassumingwithoutconstructionthatwehaverealnumbers,
andwaysofdefiningsetsonrealnumbersaswellastheirappropriatefre-
quencyofoccurrence.Thesedetailsdomatter,forexample,inthespecifi-
cation of conditional probability p(y x) for continuous random variables
|
x,y (Proschan and Presnell, 1998). The lazy notation hides the fact that
we want to specify that X = x (which is a set of measure zero). Fur-
thermore, we are interested in the probability density function of y. A
more precise notation would have to say E [f(y) σ(x)], where we take

|
theexpectationover y ofatestfunction f conditionedonthe σ-algebraof
x. A more technical audience interested in the details of probability the-
ory have many options (Jaynes, 2003; Mac Kay, 2003; Jacod and Protter,
2004; Grimmett and Welsh, 2014), including some very technical discus-
sions(Shiryayev,1984;Lehmannand Casella,1998;Dudley,2002;Bickel
and Doksum,2006;C¸inlar,2011).Analternativewaytoapproachproba-
bility is to start with the concept of expectation, and “work backward” to
derive the necessary properties of a probability space (Whittle, 2000). As
machine learning allows us to model more intricate distributions on ever
more complex types of data, a developer of probabilistic machine learn-
ing models would have to understand these more technical aspects. Ma-
chinelearningtextswithaprobabilisticmodelingfocusincludethebooks
by Mac Kay(2003);Bishop(2006);Rasmussenand Williams(2006);Bar-
ber(2012);Murphy(2012).

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

222 Probabilityand Distributions

| 0.01 | 0.02 | 0.03 | 0.1 |
| --- | --- | --- | --- |
| 0.05 | 0.1 | 0.05 | 0.2 |
| 0.1 | 0.05 | 0.03 | 0.04 |


$$
X Compute: a. Themarginaldistributions p(x) and p(y). b. Theconditionaldistributions p(x|Y = y ) and p(y|X = x ). 1 3
$$

6.2 Consideramixtureoftwo Gaussiandistributions(illustratedin Figure6.4),
(cid:18)(cid:20) (cid:21) (cid:20) (cid:21)(cid:19) (cid:18)(cid:20) (cid:21) (cid:20) (cid:21)(cid:19)
10 1 0 0 8.4 2.0
0.4 N , +0.6 N , .
2 0 1 0 2.0 1.7
a. Computethemarginaldistributionsforeachdimension.
b. Computethemean,modeandmedianforeachmarginaldistribution.
c. Computethemeanandmodeforthetwo-dimensionaldistribution.
6.3 You have written a computer program that sometimes compiles and some-
timesnot(codedoesnotchange).Youdecidetomodeltheapparentstochas-
ticity(successvs.nosuccess) x ofthecompilerusinga Bernoullidistribution
withparameter µ:
p(x | µ)= µx(1 − µ)1−x , x ∈{0, 1} .
Chooseaconjugatepriorforthe Bernoullilikelihoodandcomputethepos-
teriordistribution p(µ | x ,...,x ).
1 N

6.4 Therearetwobags.Thefirstbagcontainsfourmangosandtwoapples;the
secondbagcontainsfourmangosandfourapples.
We also have a biased coin, which shows “heads” with probability 0.6 and
“tails” with probability 0.4. If the coin shows “heads”. we pick a fruit at
randomfrombag1;otherwisewepickafruitatrandomfrombag2.
Yourfriendflipsthecoin(youcannotseetheresult),picksafruitatrandom
fromthecorrespondingbag,andpresentsyouamango.
Whatistheprobabilitythatthemangowaspickedfrombag2?
Hint:Use Bayes’theorem.
6.5 Considerthetime-seriesmodel
(cid:0) (cid:1)
xt+1 = Axt + w , w ∼N 0, Q
(cid:0) (cid:1)
yt = Cxt + v , v ∼N 0, R ,
where w, v arei.i.d.Gaussiannoisevariables.Further,assumethat p(x )=
0

$$
(cid:0) (cid:1) N µ , \Sigma . 0 0
$$

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

Exercises 223
a. Whatistheformof p(x , x ,..., x )?Justifyyouranswer(youdonot
01 T

havetoexplicitlycomputethejointdistribution).
(cid:0) (cid:1)
b. Assumethat p(xt | y1,..., yt)= N µt, Σt .
1. Compute p(x | y ,..., y ).
t+1 1 t
2. Compute p(x , y | y ,..., y ).
t+1 t+1 1 t
3. Attime t+1,weobservethevalue y = yˆ.Computetheconditional
t+1
distribution p(x | y ,..., y ).
t+1 1 t+1

6.6 Provetherelationshipin(6.44),whichrelatesthestandarddefinitionofthe
variancetotheraw-scoreexpressionforthevariance.
6.7 Prove the relationship in (6.45), which relates the pairwise difference be-
tweenexamplesinadatasetwiththeraw-scoreexpressionforthevariance.
6.8 Express the Bernoulli distribution in the natural parameter form of the ex-
ponentialfamily,see(6.107).
6.9 Expressthe Binomialdistributionasanexponentialfamilydistribution.Also
expressthe Betadistributionisanexponentialfamilydistribution.Showthat
the product of the Beta and the Binomial distribution is also a member of
theexponentialfamily.
6.10 Derivetherelationshipin Section6.5.2intwoways:
a. Bycompletingthesquare
b. Byexpressingthe Gaussianinitsexponentialfamilyform
(cid:0) (cid:1)(cid:0) (cid:1)
The product of two Gaussians N x|a, A N x|b, B is an unnormalized
(cid:0) (cid:1)
Gaussiandistribution c N x | c, C with
C =(A−1 + B−1)−1
c = C(A−1a + B−1b)
c =(2π)−D2 | A + B | −21 exp (cid:0) − 1(a − b)(cid:62)(A + B)−1(a − b)(cid:1) .
2

Notethatthenormalizingconstant c itselfcanbeconsidereda(normalized)
Gaussiandistributioneitherin a orin b withan“inflated”covariancematrix
(cid:0) (cid:1)(cid:0) (cid:1)
A + B,i.e., c = N a | b, A + B = N b | a, A + B .

6.11 Iterated Expectations.

Considertworandomvariables x, y withjointdistribution p(x,y).Showthat
E [x]= E (cid:2)E [x | y](cid:3) .
X YX
Here, E [x | y] denotestheexpectedvalueof x undertheconditionaldistri-
X
bution p(x | y).

6.12 Manipulationof Gaussian Random Variables.

Consider a Gaussian random variable x ∼ N(cid:0)x|µx, Σx(cid:1), where x ∈ RD.
Furthermore,wehave
y = Ax + b + w ,
where y ∈ RE, A ∈ RE×D, b ∈ RE, and w ∼ N(cid:0)w|0, Q(cid:1) is indepen-
dent Gaussian noise. “Independent” implies that x and w are independent
randomvariablesandthat Q isdiagonal.
a. Writedownthelikelihood p(y | x).
(cid:82)
b. Thedistribution p(y)= p(y | x)p(x)dx is Gaussian.Computethemean
µy andthecovariance Σy.Deriveyourresultindetail.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

224 Probabilityand Distributions
c. Therandomvariable y isbeingtransformedaccordingtothemeasure-
mentmapping
z = Cy + v ,
where z ∈ RF , C ∈ RF×E,and v ∼ N(cid:0)v | 0, R(cid:1) isindependent Gaus-
sian(measurement)noise.
Writedown p(z | y).
Compute p(z),i.e.,themean µz andthecovariance Σz.Deriveyour
resultindetail.
d. Now,avalue yˆ ismeasured.Computetheposteriordistribution p(x | yˆ).
Hint for solution: This posterior is also Gaussian, i.e., we need to de-
termine only its mean and covariance matrix. Start by explicitly com-
puting the joint Gaussian p(x,y). This also requires us to compute the
cross-covariances Covx,y[x, y] and Covy,x[y, x]. Then apply the rules
for Gaussianconditioning.

6.13 Probability Integral Transformation

Given a continuous random variable x, with cdf Fx(x), show that the ran-
domvariable y = Fx(x) isuniformlydistributed.

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

## 7 Continuous Optimization

### Content

Since machine learning algorithms are implemented on a computer, the
mathematicalformulationsareexpressedasnumericaloptimizationmeth-
ods. This chapter describes the basic numerical methods for training ma-
chine learning models. Training a machine learning model often boils
down to finding a good set of parameters. The notion of “good” is de-
termined by the objective function or the probabilistic model, which we
will see examples of in the second part of this book. Given an objective
function,findingthebestvalueisdoneusingoptimizationalgorithms. Sinceweconsider
Thischaptercoverstwomainbranchesofcontinuousoptimization(Fig- dataandmodelsin

ure 7.1): unconstrained and constrained optimization. We will assume in

this chapter that our objective function is differentiable (see Chapter 5),

problemsweface
hencewehaveaccesstoagradientateachlocationinthespacetohelpus arecontinuous

find the optimum value. By convention, most objective functions in ma- optimization
chine learning are intended to be minimized, that is, the best value is the problems,as

minimum value. Intuitively finding the best value is like finding the val-

leysoftheobjectivefunction,andthegradientspointusuphill.Theideais optimization
tomovedownhill(oppositetothegradient)andhopetofindthedeepest problemsfor
point. For unconstrained optimization, this is the only concept we need, discretevariables.
but there are several design choices, which we discuss in Section 7.1. For
constrained optimization, we need to introduce other concepts to man-
age the constraints (Section 7.2). We will also introduce a special class
ofproblems(convexoptimizationproblemsin Section7.3)wherewecan
makestatementsaboutreachingtheglobaloptimum.
Considerthefunctionin Figure7.2.Thefunctionhasaglobalminimum globalminimum
around x = 4.5, with a function value of approximately 47. Since
− −
the function is “smooth,” the gradients can be used to help find the min-
imum by indicating whether we should take a step to the right or left.
Thisassumesthatweareinthecorrectbowl,asthereexistsanotherlocal localminimum
minimum around x = 0.7. Recall that we can solve for all the stationary
pointsofafunctionbycalculatingitsderivativeandsettingittozero.For Stationarypoints

aretherealrootsof

(cid:96)(x) = x4 +7x3 +5x2 17x +3 , (7.1)

thederivative,that

is,pointsthathave

weobtainthecorrespondinggradientas

d(cid:96)(x)
= 4x3 +21x2 +10x 17 . (7.2)
dx −
225
Thismaterialwillbepublishedby Cambridge University Pressas Mathematicsfor Machine Learn-
ing by Marc Peter Deisenroth,A.Aldo Faisal,and Cheng Soon Ong.Thispre-publicationversionis
freetoviewanddownloadforpersonaluseonly.Notforre-distribution,re-saleoruseinderiva-
tiveworks. (cid:13)c by M.P.Deisenroth,A.A.Faisal,and C.S.Ong,2019. https://mml-book.com.

226 Continuous Optimization

Figure7.1Amind Continuous

mapoftheconceptsoptimization Stepsize
relatedto
optimization,as
presentedinthis
chapter.Thereare Unconstrained
optimization Gradientdescent Momentum
twomainideas:
gradientdescent
andconvex
optimization.
Stochastic
gradient
Constrained Chapter10 descent
optimization Dimensionreduc.

Lagrange Chapter11
multipliers Densityestimation
Convex

Convexoptimization Linear
&duality programming

Convexconjugate Quadratic Chapter12
programming Classification

Sincethisisacubicequation,ithasingeneralthreesolutionswhensetto
zero. In the example, two of them are minimums and one is a maximum
(around x = 1.4). To check whether a stationary point is a minimum
−
or maximum, we need to take the derivative a second time and check
whether the second derivative is positive or negative at the stationary
point.Inourcase,thesecondderivativeis
d2(cid:96)(x)
= 12x2 +42x +10 . (7.3)
dx2
By substituting our visually estimated values of x = 4.5, 1.4,0.7, we
−−(cid:16) (cid:17)

$$
willobservethatasexpectedthemiddlepointisamaximum d_{2}(cid:96)(x) < 0 dx_{2}
$$

andtheothertwostationarypointsareminimums.
Note that we have avoided analytically solving for values of x in the
previous discussion, although for low-order polynomials such as the pre-
ceding we could do so. In general, we are unable to find analytic solu-
tions,andhenceweneedtostartatsomevalue,sayx = 6,andfollow

$$
0
$$

−
the negative gradient. The negative gradient indicates that we should go

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

7.1Optimization Using Gradient Descent 227

Figure7.2 Example

| col_0 | col_1 | col_2 | col_3 | col_4 | col_5 | col_6 | col_7 |
| --- | --- | --- | --- | --- | --- | --- | --- |
|  |  | x4+7x3+ | 5x2 17x | +3 |  |  |  |
|  |  |  | − |  |  |  |  |
|  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |


jb 0
O

60
−6 5 4 3 2 1 0 1 2
− − − − − −
Valueofparameter

right, but not how far (this is called the step-size). Furthermore, if we Accordingtothe
had started at the right side (e.g., x = 0) the negative gradient would Abel–Ruffini

$$
0 theorem,thereisin
$$

haveledustothewrongminimum.Figure7.2illustratesthefactthatfor

generalnoalgebraic

x > 1,thenegativegradientpointstowardtheminimumontherightof
− solutionfor
thefigure,whichhasalargerobjectivevalue. polynomialsof
In Section 7.3, we will learn about a class of functions, called convex degree5ormore

(Abel,1826).

functions,thatdonotexhibitthistrickydependencyonthestartingpoint
of the optimization algorithm. For convex functions, all local minimums
are global minimum. It turns out that many machine learning objective Forconvexfunctions
functions are designed such that they are convex, and we will see an ex- alllocalminimaare

amplein Chapter12.
Thediscussioninthischaptersofarwasaboutaone-dimensionalfunc-
tion, where we are able to visualize the ideas of gradients, descent direc-
tions,andoptimalvalues.Intherestofthischapterwedevelopthesame
ideas in high dimensions. Unfortunately, we can only visualize the con-
cepts in one dimension, but some concepts do not generalize directly to
higherdimensions,thereforesomecareneedstobetakenwhenreading.

7.1 Optimization Using Gradient Descent

Wenowconsidertheproblemofsolvingfortheminimumofareal-valued
function

min f(x) , (7.4)

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

228 Continuous Optimization
where f : Rd R is an objective function that captures the machine
→
learningproblemathand.Weassumethatourfunction f isdifferentiable,
andweareunabletoanalyticallyfindasolutioninclosedform.
Gradient descent is a first-order optimization algorithm. To find a local
minimum of a function using gradient descent, one takes steps propor-
tional to the negative of the gradient of the function at the current point.
Weusethe Recall from Section 5.1 that the gradient points in the direction of the
conventionofrow steepest ascent. Another useful intuition is to consider the set of lines
vectorsfor wherethefunctionisatacertainvalue(f(x) = c forsomevalue c R),
gradients. ∈
which are known as the contour lines. The gradient points in a direction
thatisorthogonaltothecontourlinesofthefunctionwewishtooptimize.
Let us consider multivariate functions. Imagine a surface (described by
the function f(x)) with a ball starting at a particular location x . When

$$
0
$$

the ball is released, it will move downhill in the direction of steepest de-
scent.Gradientdescentexploitsthefactthat f(x ) decreasesfastestifone

$$
0
$$

movesfrom x inthedirectionofthenegativegradient (( f)(x ))(cid:62) of

$$
0 0
$$

− ∇
f at x . We assume in this book that the functions are differentiable, and

$$
0
$$

referthereadertomoregeneralsettingsin Section7.4.Then,if
x =x γ(( f)(x ))(cid:62) (7.5)

$$
10 0
$$

− ∇
for a small step-size γ (cid:62) 0, then f(x ) (cid:54) f(x ). Note that we use the

$$
1 0
$$

transpose for the gradient since otherwise the dimensions will not work
out.
This observation allows us to define a simple gradient descent algo-
rithm: If we want to find a local optimum f(x ) of a function f : Rn

R, x f(x),westartwithaninitialguess x oftheparameterswewish→

$$
0
$$

(cid:55)→
tooptimizeandtheniterateaccordingto
x = x γ (( f)(x ))(cid:62) . (7.6)

$$
i+1 i i i
$$

− ∇
For suitable step-size γ , the sequence f(x ) (cid:62) f(x ) (cid:62) ... converges to

$$
i 01
$$

**Definition (Example 7):**
Example 7.1

Consideraquadraticfunctionintwodimensions
(cid:18)(cid:20) (cid:21)(cid:19) (cid:20) (cid:21)(cid:62)(cid:20) (cid:21)(cid:20) (cid:21) (cid:20) (cid:21)(cid:62)(cid:20) (cid:21)
x 1x 2 1 x 5 x

$$
f 1= 1 1 1
$$ ((7.7))

x2 2 x2 1 20 x2 − 3 x2
withgradient
(cid:18)(cid:20) (cid:21)(cid:19) (cid:20) (cid:21)(cid:62)(cid:20) (cid:21) (cid:20) (cid:21)(cid:62)
x x 21 5
f 1 = 1 . (7.8)
∇ x2 x2 1 20 − 3
Starting at the initial location x = [ 3, 1](cid:62), we iteratively apply (7.6)

$$
0
$$

− −
to obtain a sequence of estimates that converge to the minimum value

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

7.1Optimization Using Gradient Descent 229

$$
2 90 Figure_{7}.3Gradient
$$

$$
50.0 40.0 descentona
$$

| col_0 |
| --- |
|  |
|  |
|  |
|  |
|  |
|  |


$$
75 two-dimensional
$$

quadraticsurface

$$
1 60 (shownasa
$$

$$
0.0
$$

heatmap).See

$$
45 Example_{7}.1fora 20 description.
$$

$$
x
$$

$$
30 15 1
$$

$$
− 10.0 30.0 20.0 0 280.700.060.0 50.0 40.0 15
$$

$$
−4 2 0 2 4− − − x
$$

$$
1
$$

(illustrated in Figure 7.3). We can see (both from the figure and by plug-
ging x into(7.8)with γ = 0.085)thatthenegativegradientat x points

$$
0 0
$$

north and east, leading to x = [ 1.98, 1.21](cid:62). Repeating that argument

$$
1
$$

−
givesus x = [ 1.32, 0.42](cid:62),andsoon.

$$
2
$$

− −
Remark. Gradient descent can be relatively slow close to the minimum:
Its asymptotic rate of convergence is inferior to many other methods. Us-
ingtheballrollingdownthehillanalogy,whenthesurfaceisalong,thin
valley, the problem is poorly conditioned (Trefethen and Bau III, 1997).
For poorly conditioned convex problems, gradient descent increasingly
“zigzags” as the gradients point nearly orthogonally to the shortest di-
rectiontoaminimumpoint;see Figure7.3.
♦

7.1.1 Step-size

As mentioned earlier, choosing a good step-size is important in gradient
descent. If the step-size is too small, gradient descent can be slow. If the Thestep-sizeisalso
step-size is chosen too large, gradient descent can overshoot, fail to con- calledthelearning

verge, or even diverge. We will discuss the use of momentum in the next
section. It is a method that smoothes out erratic behavior of gradient up-
datesanddampensoscillations.
Adaptive gradient methods rescale the step-size at each iteration, de-
pending on local properties of the function. There are two simple heuris-
tics(Toussaint,2012):
When the function value increases after a gradient step, the step-size
wastoolarge.Undothestepanddecreasethestep-size.
Whenthefunctionvaluedecreasesthestepcouldhavebeenlarger.Try
toincreasethestep-size.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

230 Continuous Optimization
Although the “undo” step seems to be a waste of resources, using this
heuristicguaranteesmonotonicconvergence.

**Definition (Example 7):**
Example 7.2 (Solving a Linear Equation System)

Whenwesolvelinearequationsoftheform Ax = b,inpracticewesolve
Ax b = 0 approximatelybyfinding x thatminimizesthesquarederror

−
Ax b 2 = (Ax b)(cid:62)(Ax b) (7.9)
(cid:107)−(cid:107) − −
ifweusethe Euclideannorm.Thegradientof(7.9)withrespectto x is
= 2(Ax b)(cid:62)A . (7.10)

∇ −
We can use this gradient directly in a gradient descent algorithm. How-
ever, for this particular special case, it turns out that there is an analytic
solution, which can be found by setting the gradient to zero. We will see
moreonsolvingsquarederrorproblemsin Chapter9.

Remark. Whenappliedtothesolutionoflinearsystemsofequations Ax =
b,gradientdescentmayconvergeslowly.Thespeedofconvergenceofgra-
conditionnumber dient descent is dependent on the condition number κ = σ(A)max, which

$$
\sigma(A)min
$$

is the ratio of the maximum to the minimum singular value (Section 4.5)
of A. The condition number essentially measures the ratio of the most
curved direction versus the least curved direction, which corresponds to
ourimagerythatpoorlyconditionedproblemsarelong,thinvalleys:They
are very curved in one direction, but very flat in the other. Instead of di-
rectlysolving Ax = b,onecouldinsteadsolve P −1(Ax b) = 0,where
preconditioner P iscalledthe preconditioner.Thegoalistodesign P −1 −suchthat P −1A
has a better condition number, but at the same time P −1 is easy to com-
pute. For further information on gradient descent, preconditioning, and
convergencewereferto Boydand Vandenberghe(2004,chapter9).
♦

7.1.2 Gradient Descent With Momentum

As illustrated in Figure 7.3, the convergence of gradient descent may be
very slow if the curvature of the optimization surface is such that there
areregionsthatarepoorlyscaled.Thecurvatureissuchthatthegradient
descent steps hops between the walls of the valley and approaches the
optimum in small steps. The proposed tweak to improve convergence is
Goh(2017)wrote togivegradientdescentsomememory.
anintuitiveblog Gradientdescentwithmomentum(Rumelhartetal.,1986)isamethod

that introduces an additional term to remember what happened in the

previous iteration. This memory dampens oscillations and smoothes out

the gradient updates. Continuing the ball analogy, the momentum term
emulates the phenomenon of a heavy ball that is reluctant to change di-
rections.Theideaistohaveagradientupdatewithmemorytoimplement

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

7.1Optimization Using Gradient Descent 231
a moving average. The momentum-based method remembers the update
∆x ateachiteration i anddeterminesthenextupdateasalinearcombi-

nationofthecurrentandpreviousgradients
x = x γ (( f)(x ))(cid:62) + α∆x (7.11)

i+1 iiii

− ∇
∆x =x x =α∆x γ (( f)(x ))(cid:62), (7.12)

i i i−1 i−1 i−1 i−1

− −∇
where α [0,1]. Sometimes we will only know the gradient approxi-
∈
mately. In such cases, the momentum term is useful since it averages out
different noisy estimates of the gradient. One particularly useful way to
obtain an approximate gradient is by using a stochastic approximation,
whichwediscussnext.

7.1.3 Stochastic Gradient Descent

Computingthegradientcanbeverytimeconsuming.However,oftenitis
possible to find a “cheap” approximation of the gradient. Approximating
thegradientisstillusefulaslongasitpointsinroughlythesamedirection
asthetruegradient. stochasticgradient
Stochastic gradient descent (often shortened as SGD) is a stochastic ap- descent
proximation of the gradient descent method for minimizing an objective
function that is written as a sum of differentiable functions. The word
stochastic here refers to the fact that we acknowledge that we do not
know the gradient precisely, but instead only know a noisy approxima-
tion to it. By constraining the probability distribution of the approximate
gradients,wecanstilltheoreticallyguaranteethat SGDwillconverge.
Inmachinelearning,given n = 1,...,N datapoints,weoftenconsider
objective functions that are the sum of the losses L incurred by each

example n.Inmathematicalnotation,wehavetheform

(cid:88)
L(θ) = L (θ) , (7.13)

$$
n n=1
$$

where θ isthevectorofparametersofinterest,i.e.,wewanttofind θ that
minimizes L.Anexamplefromregression(Chapter9)isthenegativelog-
likelihood, which is expressed as a sum over log-likelihoods of individual
examplessothat

(cid:88)
L(θ) = log p(y x , θ) , (7.14)

− |

$$
n=1
$$

where x RD arethetraininginputs, y arethetrainingtargets,and θ

∈
aretheparametersoftheregressionmodel.
Standard gradient descent, as introduced previously, is a “batch” opti-
mizationmethod,i.e.,optimizationisperformedusingthefulltrainingset

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

232 Continuous Optimization
byupdatingthevectorofparametersaccordingto

(cid:88)
θ = θ γ ( L(θ ))(cid:62) = θ γ ( L (θ ))(cid:62) (7.15)

$$
i+1 iiiiini
$$

−∇ − ∇

$$
n=1
$$

forasuitablestep-sizeparameter γ .Evaluatingthesumgradientmayre-

quire expensive evaluations of the gradients from all individual functions
L . When the training set is enormous and/or no simple formulas exist,

evaluatingthesumsofgradientsbecomesveryexpensive.
Considertheterm(cid:80)N ( L (θ ))in(7.15),wecanreducetheamount

$$
n=1 \nabla n i
$$

of computation by taking a sum over a smaller set of L . In contrast to

batchgradientdescent,whichusesall L for n = 1,...,N,werandomly

choose a subset of L for mini-batch gradient descent. In the extreme

case, we randomly select only a single L to estimate the gradient. The

key insight about why taking a subset of data is sensible is to realize that
for gradient descent to converge, we only require that the gradient is an
unbiased estimate of the true gradient. In fact the term (cid:80)N ( L (θ ))

n=1 ∇ n i

in(7.15)isanempiricalestimateoftheexpectedvalue(Section6.4.1)of
the gradient. Therefore, any other unbiased empirical estimate of the ex-
pectedvalue,forexampleusinganysubsampleofthedata,wouldsuffice
forconvergenceofgradientdescent.
Remark. Whenthelearningratedecreasesatanappropriaterate,andsub-
ject to relatively mild assumptions, stochastic gradient descent converges
almostsurelytolocalminimum(Bottou,1998).
♦
Why should oneconsider using an approximate gradient?A major rea-
son is practical implementation constraints, such as the size of central
processing unit (CPU)/graphics processing unit (GPU) memory or limits
oncomputationaltime.Wecanthinkofthesizeofthesubsetusedtoesti-
matethegradientinthesamewaythatwethoughtofthesizeofasample
when estimating empirical means (Section 6.4.1). Large mini-batch sizes
will provide accurate estimates of the gradient, reducing the variance in
theparameterupdate.Furthermore,largemini-batchestakeadvantageof
highly optimized matrix operations in vectorized implementations of the
cost and gradient. The reduction in variance leads to more stable conver-
gence,buteachgradientcalculationwillbemoreexpensive.
In contrast, small mini-batches are quick to estimate. If we keep the
mini-batch size small, the noise in our gradient estimate will allow us to
get out of some bad local optima, which we may otherwise get stuck in.
In machine learning, optimization methods are used for training by min-
imizing an objective function on the training data, but the overall goal
is to improve generalization performance (Chapter 8). Since the goal in
machinelearningdoesnotnecessarilyneedapreciseestimateofthemin-
imum of the objective function, approximate gradients using mini-batch
approaches have been widely used. Stochastic gradient descent is very
effective in large-scale machine learning problems (Bottou et al., 2018),

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

7.2Constrained Optimizationand Lagrange Multipliers 233

3 Figure7.4

Illustrationof
constrained
optimization.The
2
unconstrained
problem(indicated
bythecontour
1 lines)hasa
minimumonthe
rightside(indicated

x20 bythecircle).The

boxconstraints
(−1 (cid:54) x (cid:54) 1 and
−1 (cid:54) y (cid:54) 1)require
1
− thattheoptimal
solutioniswithin
thebox,resultingin
2 anoptimalvalue
−
indicatedbythe
star.
3
−3 2 1 0 1 2 3
− − − x

such as training deep neural networks on millions ofimages (Dean et al.,
2012),topicmodels(Hoffmanetal.,2013),reinforcementlearning(Mnih
etal.,2015),ortrainingoflarge-scale Gaussianprocessmodels(Hensman
etal.,2013;Galetal.,2014).

7.2 Constrained Optimization and Lagrange Multipliers

Intheprevioussection,weconsideredtheproblemofsolvingforthemin-
imumofafunction
min f(x) , (7.16)

where f : RD R.
→
In this section, we have additional constraints. That is, for real-valued
functions g : RD R for i = 1,...,m, we consider the constrained

→
optimizationproblem(see Figure7.4foranillustration)
min f(x) (7.17)

subjectto g (x) (cid:54) 0 forall i = 1,...,m.

It is worth pointing out that the functions f and g could be non-convex

ingeneral,andwewillconsidertheconvexcaseinthenextsection.
One obvious, but not very practical, way of converting the constrained
problem(7.17)intoanunconstrainedoneistouseanindicatorfunction

(cid:88)
J(x) = f(x)+ 1(g (x)) , (7.18)

$$
i i=1
$$

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

234 Continuous Optimization
where 1(z) isaninfinitestepfunction
(cid:40)
0 if z (cid:54) 0
1(z) = . (7.19)
otherwise
∞
This gives infinite penalty if the constraint is not satisfied, and hence
would provide the same solution. However, this infinite step function is
equally difficult to optimize. We can overcome this difficulty by introduc-
Lagrangemultiplier ing Lagrangemultipliers.Theideaof Lagrangemultipliersistoreplacethe
stepfunctionwithalinearfunction.
Lagrangian We associate to problem (7.17) the Lagrangian by introducing the La-
grange multipliers λ (cid:62) 0 corresponding to each inequality constraint re-

spectively(Boydand Vandenberghe,2004,chapter4)sothat

(cid:88)
L(x, λ) = f(x)+ λ g (x) (7.20a)

$$
i i i=1
$$

= f(x)+ λ(cid:62)g(x) , (7.20b)
where in the last line we have concatenated all constraints g (x) into a

vector g(x),andallthe Lagrangemultipliersintoavector λ Rm.
∈
We now introduce the idea of Lagrangian duality. In general, duality
in optimization is the idea of converting an optimization problem in one
set of variables x (called the primal variables), into another optimization
problem in a different set of variables λ (called the dual variables). We
introduce two different approaches to duality: In this section, we discuss
Lagrangianduality;in Section7.3.3,wediscuss Legendre–Fenchelduality.

**Definition (Definition 7):**
Definition 7.1. Theproblemin(7.17)

min f(x) (7.21)

subjectto g (x) (cid:54) 0 forall i = 1,...,m

primalproblem is known as the primal problem, corresponding to the primal variables x.
Lagrangiandual Theassociated Lagrangiandualproblem isgivenby

max D(λ)

λ∈Rm (7.22)

subjectto λ (cid:62) 0 ,
where λ arethedualvariablesand D(λ) = minx∈Rd L(x, λ).
Remark. Inthediscussionof Definition7.1,weusetwoconceptsthatare
alsoofindependentinterest(Boydand Vandenberghe,2004).
minimaxinequality First is the minimax inequality, which says that for any function with
twoarguments ϕ(x, y),themaximinislessthantheminimax,i.e.,
max min ϕ(x, y) (cid:54) min max ϕ(x, y) . (7.23)

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

7.2Constrained Optimizationand Lagrange Multipliers 235
Thisinequalitycanbeprovedbyconsideringtheinequality
Forall x, y min ϕ(x, y) (cid:54) max ϕ(x, y) . (7.24)

Notethattakingthemaximumover y oftheleft-handsideof(7.24)main-
tains the inequality since the inequality is true for all y. Similarly, we can
taketheminimumover x oftheright-handsideof(7.24)toobtain(7.23).
The second concept is weak duality, which uses (7.23) to show that weakduality
primal values are always greater than or equal to dual values. This is de-
scribedinmoredetailin(7.27).
♦
Recall that the difference between J(x) in (7.18) and the Lagrangian
in (7.20b) is that we have relaxed the indicator function to a linear func-
tion. Therefore, when λ (cid:62) 0, the Lagrangian L(x, λ) is a lower bound of
J(x).Hence,themaximumof L(x, λ) withrespectto λ is
J(x) = max L(x, λ) . (7.25)

λ(cid:62)0

Recallthattheoriginalproblemwasminimizing J(x),
min max L(x, λ) . (7.26)

x∈Rd λ(cid:62)0

By the minimax inequality (7.23), it follows that swapping the order of
theminimumandmaximumresultsinasmallervalue,i.e.,
min max L(x, λ) (cid:62) max min L(x, λ) . (7.27)

x∈Rd λ(cid:62)0 λ(cid:62)0 x∈Rd

This is also known as weak duality. Note that the inner part of the right- weakduality
handsideisthedualobjectivefunction D(λ) andthedefinitionfollows.
Incontrasttotheoriginaloptimizationproblem,whichhasconstraints,
minx∈Rd L(x,λ) is an unconstrained optimization problem for a given
value of λ. If solving minx∈Rd L(x,λ) is easy, then the overall problem
is easy to solve. The reason is that the outer problem (maximization over
λ) is a maximum over a set of affine functions, and hence is a concave
function,eventhough f( ) and g ( ) maybenonconvex.Themaximumof

· ·
aconcavefunctioncanbeefficientlycomputed.
Assuming f( ) and g ( ) are differentiable, we find the Lagrange dual

· ·
problem by differentiating the Lagrangian with respect to x, setting the
differentialtozero,andsolvingfortheoptimalvalue.Wewilldiscusstwo
concrete examples in Sections 7.3.1 and 7.3.2, where f( ) and g ( ) are

· ·
convex.
Remark (Equality Constraints). Consider (7.17) with additional equality
constraints
min f(x)

subjectto g (x) (cid:54) 0 forall i = 1,...,m (7.28)

h (x) = 0 forall j = 1,...,n.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

236 Continuous Optimization
We can model equality constraints by replacing them with two inequality
constraints.Thatisforeachequalityconstraint h (x) = 0 weequivalently

replace it by two constraints h (x) (cid:54) 0 and h (x) (cid:62) 0. It turns out that

theresulting Lagrangemultipliersarethenunconstrained.
Therefore, we constrain the Lagrange multipliers corresponding to the
inequality constraints in (7.28) to be non-negative, and leave the La-
grangemultiplierscorrespondingtotheequalityconstraintsunconstrained.
♦

7.3 Convex Optimization

We focus our attention of a particularly useful class of optimization prob-
lems, where we can guarantee global optimality. When f( ) is a convex
·
function,andwhentheconstraintsinvolving g( ) and h( ) areconvexsets,
· ·
convexoptimization thisiscalleda convexoptimizationproblem.Inthissetting,wehave strong
problem duality: The optimal solution of the dual problem is the same as the opti-
strongduality malsolutionoftheprimalproblem.Thedistinctionbetweenconvexfunc-
tionsandconvexsetsareoftennotstrictlypresentedinmachinelearning
literature,butonecanofteninfertheimpliedmeaningfromcontext.

convexset Definition7.2. Aset isa convexset ifforany x,y andforanyscalar

C ∈C
θ with 0 (cid:54) θ (cid:54) 1,wehave
θx+(1 θ)y . (7.29)
− ∈C

Figure7.5 Example

ofaconvexset. Convex sets are sets such that a straight line connecting any two ele-
ments of the set lie inside the set. Figures 7.5 and 7.6 illustrate convex
andnonconvexsets,respectively.
Convex functions are functions such that a straight line between any
twopointsofthefunctionlieabovethefunction.Figure7.2showsanon-
convexfunction,and Figure7.3showsaconvexfunction.Anotherconvex
functionisshownin Figure7.7.

Figure7.6 Example

ofanonconvexset. Definition7.3. Letfunction f : RD R beafunctionwhosedomainisa

→
convexset.Thefunction f isa convexfunction ifforall x, y inthedomain
of f,andforanyscalar θ with 0 (cid:54) θ (cid:54) 1,wehave
f(θx +(1 θ)y) (cid:54) θf(x)+(1 θ)f(y) . (7.30)
− −
Remark. A concavefunction isthenegativeofaconvexfunction.
♦
Theconstraintsinvolving g( ) and h( ) in(7.28)truncatefunctionsata

· ·
scalar value, resulting in sets. Another relation between convex functions

concavefunction

and convex sets is to consider the set obtained by “filling in” a convex
function.Aconvexfunctionisabowl-likeobject,andweimaginepouring
epigraph water into it to fill it up. This resulting filled-in set, called the epigraph of
theconvexfunction,isaconvexset.
If a function f : Rn R is differentiable, we can specify convexity in
→

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

7.3Convex Optimization 237

Figure7.7 Example

ofaconvex
40 function.
y =3x2 5x +2
30
−

0
3 2 1 0 1 2 3
− − −
x

terms of its gradient f(x) (Section 5.2). A function f(x) is convex if

∇
andonlyifforanytwopoints x, y itholdsthat
f(y) (cid:62) f(x)+ f(x)(cid:62)(y x) . (7.31)

∇ −
Ifwefurtherknowthatafunction f(x) istwicedifferentiable,thatis,the
Hessian(5.147)existsforallvaluesinthedomainof x,thenthefunction
f(x) is convex if and only if 2f(x) is positive semidefinite (Boyd and
∇x
Vandenberghe,2004).

**Definition (Example 7):**
Example 7.3

The negative entropy f(x) = x log x is convex for x > 0. A visualization

$$
2
$$

ofthefunctionisshownin Figure7.8,andwecanseethatthefunctionis
convex.Toillustratethepreviousdefinitionsofconvexity,letuscheckthe
calculationsfortwopoints x = 2 and x = 4.Notethattoproveconvexity
of f(x) wewouldneedtocheckforallpoints x R.
∈
Recall Definition7.3.Considerapointmidwaybetweenthetwopoints
(thatis θ = 0.5);thentheleft-handsideis f(0.5 2+0.5 4) = 3log 3
· · 2≈
4.75.Theright-handsideis 0.5(2log 2)+0.5(4log 4) = 1+4 = 5.And

$$
2 2
$$

thereforethedefinitionissatisfied.
Since f(x) isdifferentiable,wecanalternativelyuse(7.31).Calculating
thederivativeof f(x),weobtain
1 1
(x log x) = 1 log x + x = log x + . (7.32)
∇x 2 · 2 ·xlog2 2 log2

Using the same two test points x = 2 and x = 4, the left-hand side of
(7.31)isgivenby f(4) = 8.Theright-handsideis
f(x)+ (cid:62)(y x)=f(2)+ f(2) (4 2) (7.33a)
∇x − ∇ · −
1
=2+(1+ ) 2 6.9. (7.33b)
log 2 · ≈

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

238 Continuous Optimization

Figure7.8 The

negativeentropy xlog x

function(whichis 10
tangent at x =2
convex)andits
tangentat x =2.
) 5

x
(
f

0

We can check that a function or set is convex from first principles by
recallingthedefinitions.Inpractice,weoftenrelyonoperationsthatpre-
serve convexity to check that a particular function or set is convex. Al-
though the details are vastly different, this is again the idea of closure
thatweintroducedin Chapter2forvectorspaces.

**Definition (Example 7):**
Example 7.4

A nonnegative weighted sum of convex functions is convex. Observe that
if f is a convex function, and α (cid:62) 0 is a nonnegative scalar, then the
function αf isconvex.Wecanseethisbymultiplying α tobothsidesofthe
equation in Definition 7.3, and recalling that multiplying a nonnegative
numberdoesnotchangetheinequality.
Iff andf areconvexfunctions,thenwehavebythedefinition

$$
1 2
$$

f (θx +(1 θ)y) (cid:54) θf (x)+(1 θ)f (y) (7.34)

$$
1 1 1
$$

− −
f (θx +(1 θ)y) (cid:54) θf (x)+(1 θ)f (y) . (7.35)

$$
2 2 2
$$

− −
Summingupbothsidesgivesus
f (θx +(1 θ)y)+ f (θx +(1 θ)y)

$$
1 2
$$

− −
(cid:54) θf (x)+(1 θ)f (y)+ θf (x)+(1 θ)f (y) , (7.36)

$$
1 1 2 2
$$

− −
wheretheright-handsidecanberearrangedto
θ(f (x)+ f (x))+(1 θ)(f (y)+ f (y)) , (7.37)

$$
1 2 1 2
$$

−
completingtheproofthatthesumofconvexfunctionsisconvex.
Combining the preceding two facts, we see that αf (x) + βf (x) is

$$
1 2
$$

convex for α,β (cid:62) 0. This closure property can be extended using a sim-
ilar argument for nonnegative weighted sums of more than two convex
functions.

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

7.3Convex Optimization 239
Remark. The inequality in (7.30) is sometimes called Jensen’s inequality. Jensen’sinequality
Infact,awholeclassofinequalitiesfortakingnonnegativeweightedsums
ofconvexfunctionsareallcalled Jensen’sinequality.
♦
Insummary,aconstrainedoptimizationproblemiscalledaconvexopti- convexoptimization
mizationproblemif problem
minf(x)

subjectto g (x) (cid:54) 0 forall i = 1,...,m (7.38)

h (x) = 0 forall j = 1,...,n,

whereallfunctions f(x) and g (x) areconvexfunctions,andall h (x) =

0 areconvexsets.Inthefollowing,wewilldescribetwoclassesofconvex
optimizationproblemsthatarewidelyusedandwellunderstood.

7.3.1 Linear Programming

Considerthespecialcasewhenalltheprecedingfunctionsarelinear,i.e.,
min c(cid:62)x (7.39)

subjectto Ax (cid:54) b ,
where A Rm×d and b Rm.Thisisknownasa linearprogram.Ithas d linearprogram
∈ ∈
variablesand m linearconstraints.The Lagrangianisgivenby Linearprogramsare

L(x, λ) = c(cid:62)x + λ(cid:62)(Ax b) , (7.40) widelyused
−

where λ Rm is the vector of non-negative Lagrange multipliers. Rear- industry.
∈
rangingthetermscorrespondingto x yields
L(x, λ) = (c + A(cid:62)λ)(cid:62)x λ(cid:62)b . (7.41)
−
Taking the derivative of L(x,λ) with respect to x and setting it to zero
givesus
c + A(cid:62)λ = 0 . (7.42)
Therefore, the dual Lagrangian is D(λ) = λ(cid:62)b. Recall we would like
−
to maximize D(λ). In addition to the constraint due to the derivative of
L(x,λ) being zero, we also have the fact that λ (cid:62) 0, resulting in the
followingdualoptimizationproblem Itisconventionto

minimizetheprimal

max b(cid:62)λ (7.43) andmaximizethe

λ∈Rm −
dual.

subjectto c + A(cid:62)λ = 0
λ (cid:62) 0 .
This is also a linear program, but with m variables. We have the choice
of solving the primal (7.39) or the dual (7.43) program depending on

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

240 Continuous Optimization
whether m or d islarger.Recallthat d isthenumberofvariablesand m is
thenumberofconstraintsintheprimallinearprogram.

**Definition (Example 7):**
Example 7.5 (Linear Program)

Considerthelinearprogram
(cid:20) (cid:21)(cid:62)(cid:20) (cid:21)
5 x
min 1

$$
x\inR_{2} − 3 x_{2}
$$

  
22 33
(7.44)
 2 4(cid:20) (cid:21)  8 
subjectto  2 −1  x1 (cid:54) 5 
−0 1 x2  1
− −
01 8
withtwovariables.Thisprogramisalsoshownin Figure7.9.Theobjective
function is linear, resulting in linear contour lines. The constraint set in
standardformistranslatedintothelegend.Theoptimalvaluemustliein
theshaded(feasible)region,andisindicatedbythestar.

| 2x2≤ 33 2x1
−
4x2≥ 2x1− 8
x2≤ 2x1− 5
x2≥ 1
x2≤ 8 |
| --- |
|  |
|  |


theconstraintsare x2

shownbythestar.
4

0
0 2 4 6 8 10 12 14 16

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

7.3Convex Optimization 241

7.3.2 Quadratic Programming

Considerthecaseofaconvexquadraticobjectivefunction,wherethecon-
straintsareaffine,i.e.,
1
min x(cid:62)Qx + c(cid:62)x (7.45)

x∈Rd 2

subjectto Ax (cid:54) b ,

where A Rm×d, b Rm,and c Rd.Thesquaresymmetricmatrix Q

Rd×d is positive∈ definite,∈ and therefore∈ the objective function is convex.∈
Thisis knownasa quadraticprogram.Observe thatithas d variablesand
m linearconstraints.

**Definition (Example 7):**
Example 7.6 (Quadratic Program)

Considerthequadraticprogram
(cid:20) (cid:21)(cid:62)(cid:20) (cid:21)(cid:20) (cid:21) (cid:20) (cid:21)(cid:62)(cid:20) (cid:21)
1x 2 1 x 5 x

$$
min 1 1+ 1
$$ ((7.46))

x∈R2 2 x2 1 4 x2 3 x2
  
10 1
(cid:20) (cid:21)
subjectto −1 0  x1 (cid:54)1 (7.47)
 0 1  x2 1
01 1
−
of two variables. The program is also illustrated in Figure 7.4. The objec-
tive function is quadratic with a positive semidefinite matrix Q, resulting
inellipticalcontourlines.Theoptimalvaluemustlieintheshaded(feasi-
ble)region,andisindicatedbythestar.

The Lagrangianisgivenby
1
L(x, λ) = x(cid:62)Qx + c(cid:62)x + λ(cid:62)(Ax b) (7.48a)
2 −
1
= x(cid:62)Qx +(c + A(cid:62)λ)(cid:62)x λ(cid:62)b , (7.48b)
2 −
whereagainwehaverearrangedtheterms.Takingthederivativeof L(x, λ)
withrespectto x andsettingittozerogives
Qx +(c + A(cid:62)λ) = 0 . (7.49)
Assumingthat Q isinvertible,weget
x = Q−1(c + A(cid:62)λ) . (7.50)
−
Substituting (7.50) into the primal Lagrangian L(x,λ), we get the dual
Lagrangian
1
D(λ) = (c + A(cid:62)λ)(cid:62)Q−1(c + A(cid:62)λ) λ(cid:62)b . (7.51)
−2 −

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

242 Continuous Optimization
Therefore,thedualoptimizationproblemisgivenby
1
max (c + A(cid:62)λ)(cid:62)Q−1(c + A(cid:62)λ) λ(cid:62)b

λ∈Rm −2 − (7.52)

subjectto λ (cid:62) 0 .
Wewillseeanapplicationofquadraticprogramminginmachinelearning
in Chapter12.

7.3.3 Legendre–Fenchel Transform and Convex Conjugate

Let us revisit the idea of duality from Section 7.2, without considering
constraints. One useful fact about a convex set is that it can be equiva-
lently described by its supporting hyperplanes. A hyperplane is called a
supporting supporting hyperplane of a convex set if it intersects the convex set, and
hyperplane theconvexsetiscontainedonjustonesideofit.Recallthatwecanfillup
aconvexfunctiontoobtaintheepigraph,whichisaconvexset.Therefore,
wecanalsodescribeconvexfunctionsintermsoftheirsupportinghyper-
planes.Furthermore,observethatthesupportinghyperplanejusttouches
the convex function, and is in fact the tangent to the function at that
point. And recall that the tangent of a function f(x) at a given point x

$$
0
$$

(cid:12)
is the evaluation of the gradient of that function at that point df(x)(cid:12) .

dx (cid:12)
x=x0

Insummary,becauseconvexsetscanbeequivalentlydescribedbyitssup-
porting hyperplanes, convex functions can be equivalently described by a
Legendretransform functionoftheirgradient.The Legendretransform formalizesthisconcept
Physicsstudentsare .
oftenintroducedto We begin with the most general definition, which unfortunately has a

the Legendre

counter-intuitiveform,andlookatspecialcasestorelatethedefinitionto

the intuition described in the preceding paragraph. The Legendre–Fenchel

Lagrangianandthe transform is a transformation (in the sense of a Fourier transform) from
Hamiltonianin a convex differentiable function f(x) to a function that depends on the
classicalmechanics. tangents s(x) = f(x).Itisworthstressingthatthisisatransformation

Legendre–Fenchel ∇
ofthefunction f( ) andnotthevariable x orthefunctionevaluatedat x.
transform ·
The Legendre–Fenchel transform is also known as the convex conjugate

convexconjugate

(for reasons we will see soon) and is closely related to duality (Hiriart-
Urrutyand Lemar´echal,2001,chapter5).

convexconjugate Definition 7.4. The convex conjugate of a function f : RD R is a

→
function f∗ definedby
f∗(s) = sup ( s, x f(x)) . (7.53)

x∈RD (cid:104) (cid:105)−

Note that the preceding convex conjugate definition does not need the
function f tobeconvexnordifferentiable.In Definition7.4,wehaveused
a general inner product (Section 3.2) but in the rest of this section we

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

7.3Convex Optimization 243
willconsiderthestandarddotproductbetweenfinite-dimensionalvectors
( s, x = s(cid:62)x)toavoidtoomanytechnicaldetails.
(cid:104) (cid:105)
To understand Definition 7.4 in a geometric fashion, consider an nice Thisderivationis
simple one-dimensional convex and differentiable function, for example easiestto
f(x) = x2.Note thatsince weare lookingat aone-dimensional problem, understandby

hyperplanesreducetoaline.Consideraline y = sx+c.Recallthatweare

able to describe convex functions by their supporting hyperplanes, so let progresses.
us try to describe this function f(x) by its supporting lines. Fix the gradi-
entoftheline s R andforeachpoint (x ,f(x )) onthegraphof f,find

$$
0 0
$$

∈
theminimumvalueof c suchthatthelinestillintersects (x ,f(x )).Note

$$
0 0
$$

that the minimum value of c is the place where a line with slope s “just
touches” the function f(x) = x2. The line passing through (x ,f(x ))

$$
0 0
$$

withgradient s isgivenby
y f(x ) = s(x x ). (7.54)

$$
0 0
$$

− −
The y-intercept of this line is sx + f(x ). The minimum of c for which

$$
0 0
$$

−
y = sx + c intersectswiththegraphof f istherefore
inf sx + f(x ). (7.55)

$$
0 0
$$

x0 −
The preceding convex conjugate is by convention defined to be the nega-
tive of this. The reasoning in this paragraph did not rely on the fact that
wechoseaone-dimensionalconvexanddifferentiablefunction,andholds
for f : RD R,whicharenonconvexandnon-differentiable.
→ Theclassical
Remark. Convexdifferentiablefunctionssuchastheexample f(x) = x2 is Legendretransform
anicespecialcase,wherethereisnoneedforthesupremum,andthereis isdefinedonconvex

a one-to-one correspondence between a function and its Legendre trans-

functionsin RD.

form. Let us derive this from first principles. For a convex differentiable
function,weknowthatat x thetangenttouches f(x ) sothat

$$
0 0
$$

f(x ) = sx + c. (7.56)

$$
0 0
$$

Recall that we want to describe the convex function f(x) in terms of its
gradient f(x), and that s = f(x ). We rearrange to get an expres-

$$
x x_{0}
$$

∇ ∇
sionfor ctoobtain
−
c = sx f(x ) . (7.57)

$$
0 0
$$

− −
Note that c changes with x and therefore with s, which is why we can

$$
0
$$

−
thinkofitasafunctionof s,whichwecall
f∗(s) := sx f(x ) . (7.58)

$$
0 0
$$

−
Comparing(7.58)with Definition7.4,weseethat(7.58)isaspecialcase
(withoutthesupremum).
♦
The conjugate function has nice properties; for example, for convex
functions,applyingthe Legendretransformagaingetsusbacktotheorig-
inalfunction.Inthesamewaythattheslopeof f(x) is s,theslopeof f∗(s)

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

244 Continuous Optimization
is x.Thefollowingtwoexamplesshowcommonusesofconvexconjugates
inmachinelearning.

**Definition (Example 7):**
Example 7.7 (Convex Conjugates)

To illustrate the application of convex conjugates, consider the quadratic
function
λ
f(y) = y(cid:62)K−1y (7.59)
2
based on a positive definite matrix K Rn×n. We denote the primal
variabletobey Rnandthedualvariabletobe∈ α Rn.
∈ ∈
Applying Definition7.4,weobtainthefunction
λ
f∗(α) = sup y, α y(cid:62)K−1y . (7.60)

y∈Rn (cid:104) (cid:105)− 2

Since the function is differentiable, we can find the maximum by taking
thederivativeandwithrespectto y settingittozero.
∂ (cid:2) y, α λy(cid:62)K−1y(cid:3)
(cid:104) (cid:105)− 2 = (α λ K−1y)(cid:62) (7.61)
∂y −
and hence when the gradient is zero we have y = 1Kα. Substituting

into(7.60)yields
1 λ(cid:18)1 (cid:19)(cid:62) (cid:18)1 (cid:19) 1
f∗(α) = α(cid:62)Kα Kα K−1 Kα = α(cid:62)Kα .
λ −2λ λ 2λ
(7.62)

**Definition (Example 7):**
Example 7.8

Inmachinelearning,weoftenusesumsoffunctions;forexample,theob-
jectivefunctionofthetrainingsetincludesasumofthelossesforeachex-
ampleinthetrainingset.Inthefollowing,wederivetheconvexconjugate
of a sum of losses (cid:96)(t), where (cid:96) : R R. This also illustrates the appli-
cation of the convex conjugate to the→vector case. Let (t) = (cid:80)n (cid:96) (t ).

L i=1 i i

(cid:88)
∗(z) = sup z, t (cid:96) (t ) (7.63a)

L t∈Rn (cid:104) (cid:105)−

$$
i=1 n
$$

(cid:88)
= sup z t (cid:96) (t ) definitionof dotproduct (7.63b)

$$
iiii t\inRn − i=1 n
$$

(cid:88)
= sup z t (cid:96) (t ) (7.63c)

$$
iiii t\inRn − i=1
$$

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

7.3Convex Optimization 245

(cid:88)
= (cid:96)∗(z ). definitionof conjugate (7.63d)

i i
i=1

Recallthatin Section7.2wederivedadualoptimizationproblemusing
Lagrange multipliers. Furthermore, for convex optimization problems we
have strong duality, that is the solutions of the primal and dual problem
match. The Legendre–Fenchel transform described here also can be used
to derive a dual optimization problem. Furthermore, when the function
is convex and differentiable, the supremum is unique. To further investi-
gate the relation between these two approaches, let us consider a linear
equalityconstrainedconvexoptimizationproblem.

**Definition (Example 7):**
Example 7.9

Let f(y) and g(x) beconvexfunctions,and A arealmatrixofappropriate
dimensionssuchthat Ax = y.Then
min f(Ax)+ g(x) = min f(y)+ g(x). (7.64)

x Ax=y

Byintroducingthe Lagrangemultiplier u fortheconstraints Ax = y,
min f(y)+ g(x) = min max f(y)+ g(x)+(Ax y)(cid:62)u (7.65a)

Ax=y x,y u −

= max min f(y)+ g(x)+(Ax y)(cid:62)u , (7.65b)

ux,y −

where the last step of swapping max and min is due to the fact that f(y)
and g(x) are convex functions. By splitting up the dot product term and
collecting x and y,
max min f(y)+ g(x)+(Ax y)(cid:62)u (7.66a)

u x,y −

(cid:20) (cid:21)
(cid:104) (cid:105)
= max min y(cid:62)u + f(y) + min(Ax)(cid:62)u + g(x) (7.66b)

u y− x

(cid:20) (cid:21)
(cid:104) (cid:105)
= max min y(cid:62)u + f(y) + min x(cid:62)A(cid:62)u + g(x) (7.66c)

u y− x

Recall the convex conjugate (Definition 7.4) and the fact that dot prod- Forgeneralinner

uctsaresymmetric, products, A(cid:62) is
replacedbythe

(cid:20) (cid:21)(cid:104) (cid:105) adjoint A∗.
max min y(cid:62)u + f(y) + min x(cid:62)A(cid:62)u + g(x) (7.67a)

u y− x

= max f∗(u) g∗( A(cid:62)u) . (7.67b)
u − − −
Therefore,wehaveshownthat
min f(Ax)+ g(x) = max f∗(u) g∗( A(cid:62)u) . (7.68)
x u− − −

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

246 Continuous Optimization
The Legendre–Fenchel conjugate turns out to be quite useful for ma￾
chine learning problems that can be expressed as convex optimization
problems. In particular, for convex loss functions that apply independently
to each example, the conjugate loss is a convenient way to derive a dual
problem.

7.4 Further Reading

Continuous optimization is an active area of research, and we do not try
to provide a comprehensive account of recent advances.
From a gradient descent perspective, there are two major weaknesses
which each have their own set of literature. The first challenge is the fact
that gradient descent is a first-order algorithm, and does not use infor￾
mation about the curvature of the surface. When there are long valleys,
the gradient points perpendicularly to the direction of interest. The idea
of momentum can be generalized to a general class of acceleration meth￾
ods (Nesterov, 2018). Conjugate gradient methods avoid the issues faced
by gradient descent by taking previous directions into account (Shewchuk,
1994). Second-order methods such as Newton methods use the Hessian to
provide information about the curvature. Many of the choices for choos￾
ing step-sizes and ideas like momentum arise by considering the curvature
of the objective function (Goh, 2017; Bottou et al., 2018). Quasi-Newton
methods such as L-BFGS try to use cheaper computational methods to ap￾
proximate the Hessian (Nocedal and Wright, 2006). Recently there has
been interest in other metrics for computing descent directions, result￾
ing in approaches such as mirror descent (Beck and Teboulle, 2003) and
natural gradient (Toussaint, 2012).
The second challenge is to handle non-differentiable functions. Gradi￾
ent methods are not well defined when there are kinks in the function.
In these cases, subgradient methods can be used (Shor, 1985). For fur￾
ther information and algorithms for optimizing non-differentiable func￾
tions, we refer to the book by Bertsekas (1999). There is a vast amount
of literature on different approaches for numerically solving continuous
optimization problems, including algorithms for constrained optimization
problems. Good starting points to appreciate this literature are the books
by Luenberger (1969) and Bonnans et al. (2006). A recent survey of con￾
Hugo Gonc¸alves’ tinuous optimization is provided by Bubeck (2015).
blog is also a good Modern applications of machine learning often mean that the size of
resource for an datasets prohibit the use of batch gradient descent, and hence stochastic

easier introduction

gradient descent is the current workhorse of large-scale machine learning

to Legendre–Fenchel

transforms: methods. Recent surveys of the literature include Hazan (2015) and Bot￾
https://tinyurl. tou et al. (2018).
com/ydaal7hj For duality and convex optimization, the book by Boyd and Vanden￾
berghe (2004) includes lectures and slides online. A more mathematical
treatment is provided by Bertsekas (2009), and recent book by one of

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

Exercises 247
the key researchers in the area of optimization is Nesterov (2018). Con-
vexoptimizationisbaseduponconvexanalysis,andthereaderinterested
in more foundational results about convex functions is referred to Rock-
afellar (1970), Hiriart-Urruty and Lemar´echal (2001), and Borwein and
Lewis(2006).Legendre–Fencheltransformsarealsocoveredintheafore-
mentioned books on convex analysis, but a more beginner-friendly pre-
sentation is available at Zia et al. (2009). The role of Legendre–Fenchel
transforms in the analysis of convex optimization algorithms is surveyed
in Polyak(2016).

7.1 Considertheunivariatefunction
f(x)= x3 +6x2 − 3x − 5.
Find its stationary points and indicate whether they are maximum, mini-
mum,orsaddlepoints.
7.2 Considertheupdateequationforstochasticgradientdescent(Equation(7.15)).
Writedowntheupdatewhenweuseamini-batchsizeofone.
7.3 Considerwhetherthefollowingstatementsaretrueorfalse:
a. Theintersectionofanytwoconvexsetsisconvex.
b. Theunionofanytwoconvexsetsisconvex.
c. Thedifferenceofaconvexset A fromanotherconvexset B isconvex.
7.4 Considerwhetherthefollowingstatementsaretrueorfalse:
a. Thesumofanytwoconvexfunctionsisconvex.
b. Thedifferenceofanytwoconvexfunctionsisconvex.
c. Theproductofanytwoconvexfunctionsisconvex.
d. Themaximumofanytwoconvexfunctionsisconvex.
7.5 Expressthefollowingoptimizationproblemasastandardlinearprogramin
matrixnotation
max p(cid:62)x + ξ
x∈R2,ξ∈R

subjecttotheconstraintsthat ξ (cid:62) 0, x (cid:54) 0 and x (cid:54) 3.

$$
0 1
$$

7.6 Considerthelinearprogramillustratedin Figure7.9,
(cid:20) (cid:21)(cid:62)(cid:20) (cid:21)
5 x
min− 1
x∈R2 3 x2

  
22 33
 2 −4(cid:20) (cid:21)  8 
subjectto −2 1  x1 (cid:54)  5 
 x2  
 0 −1 −1
01 8
Derivetheduallinearprogramusing Lagrangeduality.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

248 Continuous Optimization
7.7 Considerthequadraticprogramillustratedin Figure7.4,
(cid:20) (cid:21)(cid:62)(cid:20) (cid:21)(cid:20) (cid:21) (cid:20)(cid:21)(cid:62)(cid:20) (cid:21)
min1 x1 2 1 x1 + 5 x1
x∈R22 x2 1 4 x2 3 x2
  
10 1
(cid:20) (cid:21)
subjectto −1 0  x1 (cid:54) 1
 0 1  x2 1
0−1 1
Derivethedualquadraticprogramusing Lagrangeduality.
7.8 Considerthefollowingconvexoptimizationproblem
1
min w(cid:62)w
w∈RD 2
subjectto w(cid:62)x (cid:62) 1 .
Derivethe Lagrangiandualbyintroducingthe Lagrangemultiplier λ.
7.9 Considerthenegativeentropyof x ∈ RD,

$$
(cid:88) f(x)= x log x . d d d=1
$$

Derive the convex conjugate function f∗(s), by assuming the standard dot
product.
Hint:Takethegradientofanappropriatefunctionandsetthegradienttozero.
7.10 Considerthefunction
1
f(x)= x(cid:62)Ax + b(cid:62)x + c,
2
where A isstrictlypositivedefinite,whichmeansthatitisinvertible.Derive
theconvexconjugateof f(x).
Hint:Takethegradientofanappropriatefunctionandsetthegradienttozero.
7.11 The hinge loss (which is the loss used by the support vector machine) is
givenby
L(α)=max{0, 1 − α} ,
If we are interested in applying gradient methods such as L-BFGS, and do
not want to resort to subgradient methods, we need to smooth the kink in
thehingeloss.Computetheconvexconjugateofthehingeloss L∗(β) where
β isthedualvariable.Adda (cid:96) proximalterm,andcomputetheconjugate
2

$$
oftheresultingfunction \gamma L∗(\beta)+ \beta_{2} , 2 where \gamma isagivenhyperparameter.
$$

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

# Part Part II:

## Central Machine Learning Problems

### Content

249
Thismaterialwillbepublishedby Cambridge University Pressas Mathematicsfor Machine Learn-
ing by Marc Peter Deisenroth,A.Aldo Faisal,and Cheng Soon Ong.Thispre-publicationversionis
freetoviewanddownloadforpersonaluseonly.Notforre-distribution,re-saleoruseinderiva-
tiveworks. (cid:13)c by M.P.Deisenroth,A.A.Faisal,and C.S.Ong,2019. https://mml-book.com.

## 8 When Models Meet Data

### x

the machine learning problems such as that in the previous paragraph.
Representing data as vectors xn allows us to use concepts from linear al￾
gebra (introduced in Chapter 2). In many machine learning algorithms,
we need to additionally be able to compare two vectors. As we will see in
Chapters 9 and 12, computing the similarity or distance between two ex￾
amples allows us to formalize the intuition that examples with similar fea￾
tures should have similar labels. The comparison of two vectors requires
that we construct a geometry (explained in Chapter 3) and allows us to
optimize the resulting learning problem using techniques from Chapter 7.
Since we have vector representations of data, we can manipulate data to
find potentially better representations of it. We will discuss finding good
representations in two ways: finding lower-dimensional approximations
of the original feature vector, and using nonlinear higher-dimensional
combinations of the original feature vector. In Chapter 10, we will see an
example of finding a low-dimensional approximation of the original data
space by finding the principal components. Finding principal components
is closely related to concepts of eigenvalue and singular value decomposi￾
tion as introduced in Chapter 4. For the high-dimensional representation,
feature map we will see an explicit feature map φ(·) that allows us to represent in￾
puts xn using a higher-dimensional representation φ(xn). The main mo￾
tivation for higher-dimensional representations is that we can construct
new features as non-linear combinations of the original features, which in
turn may make the learning problem easier. We will discuss the feature
kernel map in Section 9.2 and show how this feature map leads to a kernel in
Section 12.4. In recent years, deep learning methods (Goodfellow et al.,
2016) have shown promise in using the data itself to learn new good fea￾
tures and have been very successful in areas, such as computer vision,
speech recognition, and natural language processing. We will not cover
neural networks in this part of the book, but the reader is referred to

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

8.1Data,Models,and Learning 255

Figure8.2 Example

| col_0 | col_1 |
| --- | --- |
|  |  |


Section 5.6 for the mathematical description of backpropagation, a key
conceptfortrainingneuralnetworks.

8.1.2 Models as Functions

Oncewehavedatainanappropriatevectorrepresentation,wecangetto
the business of constructing a predictive function (known as a predictor). predictor
In Chapter1,wedidnotyethavethelanguagetobepreciseaboutmodels.
Using the concepts from the first part of the book, we can now introduce
what “model” means. We present two major approaches in this book: a
predictor as a function, and a predictor as a probabilistic model. We de-
scribetheformerhereandthelatterinthenextsubsection.
A predictor is a function that, when given a particular input example
(in our case, a vector of features), produces an output. For now, consider
theoutputtobeasinglenumber,i.e.,areal-valuedscalaroutput.Thiscan
bewrittenas
f : RD R, (8.1)
→
wheretheinputvector x is D-dimensional(has D features),andthefunc-
tion f then applied to it (written as f(x)) returns a real number. Fig-
ure 8.2 illustrates a possible function that can be used to compute the
valueofthepredictionforinputvalues x.
Inthisbook,wedonotconsiderthegeneralcaseofallfunctions,which
would involve the need for functional analysis. Instead, we consider the
specialcaseoflinearfunctions
f(x) = θ(cid:62)x + θ (8.2)

$$
0
$$

for unknown θ and θ . This restriction means that the contents of Chap-

$$
0
$$

ters 2 and 3 suffice for precisely stating the notion of a predictor for
thenon-probabilistic(incontrasttotheprobabilisticviewdescribednext)

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

256 When Models Meet Data

Figure 8.3 Example

function (black solid 150
diagonal line) and
itspredictive 125
uncertainty at
x = 60 (drawn as a 100
Gaussian).

### y

$$
75
$$

$$
50
$$

$$
25
$$

$$
0 0 10 20 30 40 50 60 70 80
$$

### x

view of machine learning. Linear functions strike a good balance between
the generality of the problems that can be solved and the amount of back￾
ground mathematics that is needed.

8.1.3 Models as Probability Distributions

We often consider data to be noisy observations of some true underlying
effect, and hope that by applying machine learning we can identify the
signal from the noise. This requires us to have a language for quantify￾
ing the effect of noise. We often would also like to have predictors that
express some sort of uncertainty, e.g., to quantify the confidence we have
about the value of the prediction for a particular test data point. As we
have seen in Chapter 6, probability theory provides a language for quan￾
tifying uncertainty. Figure 8.3 illustrates the predictive uncertainty of the
function as a Gaussian distribution.
Instead of considering a predictor as a single function, we could con￾
sider predictors to be probabilistic models, i.e., models describing the dis￾
tribution of possible functions. We limit ourselves in this book to the spe￾
cial case of distributions with finite-dimensional parameters, which allows
us to describe probabilistic models without needing stochastic processes
and random measures. For this special case, we can think about prob￾
abilistic models as multivariate probability distributions, which already
allow for a rich class of models.
We will introduce how to use concepts from probability (Chapter 6) to
define machine learning models in Section 8.4, and introduce a graphical
language for describing probabilistic models in a compact way in Sec￾
tion 8.5.

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

8.1Data,Models,and Learning 257

8.1.4 Learning is Finding Parameters

The goal of learning is to find a model and its corresponding parame-
ters such that the resulting predictor will perform well on unseen data.
There are conceptually three distinct algorithmic phases when discussing
machinelearningalgorithms:
1. Predictionorinference
2. Trainingorparameterestimation
3. Hyperparametertuningormodelselection
Thepredictionphaseiswhenweuseatrainedpredictoronpreviouslyun-
seentestdata.Inotherwords,theparametersandmodelchoiceisalready
fixed and the predictor is applied to new vectors representing new input
datapoints.Asoutlinedin Chapter1andtheprevioussubsection,wewill
consider two schools of machine learning in this book, corresponding to
whether the predictor is a function or a probabilistic model. When we
have a probabilistic model (discussed further in Section 8.4) the predic-
tionphaseiscalledinference.
Remark. Unfortunately, there is no agreed upon naming for the different
algorithmicphases.Theword“inference”issometimesalsousedtomean
parameterestimationofaprobabilisticmodel,andlessoftenmaybealso
usedtomeanpredictionfornon-probabilisticmodels.
♦
The training or parameter estimation phase is when weadjust our pre-
dictive model based on training data. We would like to find good predic-
tors given training data, and there are two main strategies for doing so:
finding the best predictor based on some measure of quality (sometimes
called finding a point estimate), or using Bayesian inference. Finding a
point estimate can be applied to both types of predictors, but Bayesian
inferencerequiresprobabilisticmodels.
Forthenon-probabilisticmodel,wefollowtheprincipleofempiricalrisk empiricalrisk
minimization, which we describe in Section 8.2. Empirical risk minimiza- minimization
tion directly provides an optimization problem for finding good parame-
ters. With a statistical model, the principle of maximum likelihood is used maximumlikelihood
tofindagoodsetofparameters(Section8.3).Wecanadditionallymodel
the uncertainty of parameters using a probabilistic model, which we will
lookatinmoredetailin Section8.4.
We use numerical methods to find good parameters that “fit” the data,
and most training methods can be thought of as hill-climbing approaches
tofindthemaximumofanobjective,forexamplethemaximumofalikeli-
hood.Toapplyhill-climbingapproachesweusethegradientsdescribedin Theconventionin
Chapter5andimplementnumericaloptimizationapproachesfrom Chap- optimizationisto

minimizeobjectives.

Hence,thereisoften

Asmentionedin Chapter1,weareinterestedinlearningamodelbased

anextraminussign

on data such that it performs well on future data. It is not enough for inmachinelearning

objectives.
(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

258 When Models Meet Data
the model to only fit the training data well, the predictor needs to per￾
form well on unseen data. We simulate the behavior of our predictor on
cross-validation future unseen data using cross-validation (Section 8.2.4). As we will see
in this chapter, to achieve the goal of performing well on unseen data,
we will need to balance between fitting well on training data and finding
“simple” explanations of the phenomenon. This trade-off is achieved us￾
ing regularization (Section 8.2.3) or by adding a prior (Section 8.3.2). In
philosophy, this is considered to be neither induction nor deduction, but
abduction is called abduction. According to the Stanford Encyclopedia of Philosophy,
abduction is the process of inference to the best explanation (Douven,

A good movie title is 2017).

“AI abduction”. We often need to make high-level modeling decisions about the struc￾
ture of the predictor, such as the number of components to use or the
class of probability distributions to consider. The choice of the number of
hyperparameter components is an example of a hyperparameter, and this choice can af￾
fect the performance of the model significantly. The problem of choosing
model selection among different models is called model selection, which we describe in
Section 8.6. For non-probabilistic models, model selection is often done
nested using nested cross-validation, which is described in Section 8.6.1. We also
cross-validation use model selection to choose hyperparameters of our model.
Remark. The distinction between parameters and hyperparameters is some￾
what arbitrary, and is mostly driven by the distinction between what can
be numerically optimized versus what needs to use search techniques.
Another way to consider the distinction is to consider parameters as the
explicit parameters of a probabilistic model, and to consider hyperparam￾
eters (higher-level parameters) as parameters that control the distribution
of these explicit parameters. ♦
In the following sections, we will look at three flavors of machine learn￾
ing: empirical risk minimization (Section 8.2), the principle of maximum
likelihood (Section 8.3), and probabilistic modeling (Section 8.4).

8.2 Empirical Risk Minimization

After having all the mathematics under our belt, we are now in a posi￾
tion to introduce what it means to learn. The “learning” part of machine
learning boils down to estimating parameters based on training data.
In this section, we consider the case of a predictor that is a function,
and consider the case of probabilistic models in Section 8.3. We describe
the idea of empirical risk minimization, which was originally popularized
by the proposal of the support vector machine (described in Chapter 12).
However, its general principles are widely applicable and allow us to ask
the question of what is learning without explicitly constructing probabilis￾
tic models. There are four main design choices, which we will cover in
detail in the following subsections:

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

8.2Empirical Risk Minimization 259

Section 8.2.1 Whatisthesetoffunctionsweallowthepredictortotake?
Section 8.2.2 How do we measure how well the predictor performs on

thetrainingdata?

Section 8.2.3 How do we construct predictors from only training data

thatperformswellonunseentestdata?

Section 8.2.4 Whatistheprocedureforsearchingoverthespaceofmod-

8.2.1 Hypothesis Class of Functions

Assume we are given N examples x RD and corresponding scalar la-

bels y R.Weconsiderthesupervisedlearningsetting,whereweobtain∈

∈
pairs (x ,y ),..., (x ,y ). Given this data, we would like to estimate a

$$
1 1 N N
$$

predictor f( , θ) : RD R,parametrizedby θ.Wehopetobeabletofind
agoodparameter· θ∗ suchthatwefitthedatawell,thatis,→
f(x , θ∗) y forall n = 1,...,N . (8.3)

≈
Inthissection,weusethenotation yˆ = f(x , θ∗) torepresenttheoutput

ofthepredictor.
Remark. For ease of presentation, we will describe empirical risk mini-
mization in terms of supervised learning (where we have labels). This
simplifies the definition of the hypothesis class and the loss function. It
is also common in machine learning to choose a parametrized class of
functions,forexampleaffinefunctions.
♦

**Definition (Example 8):**
Example 8.1

Weintroducetheproblemofordinaryleast-squaresregressiontoillustrate
empiricalriskminimization.Amorecomprehensiveaccountofregression
is given in Chapter 9. When the label y is real-valued, a popular choice

of function class for predictors is the set of affine functions. We choose a Affinefunctionsare
more compact notation for an affine function by concatenating an addi- oftenreferredtoas

linearfunctionsin

tional unit feature x(0) = 1 to x , i.e., x = [1,x(1),x(2),...,x(D)](cid:62). The

nn nn n machinelearning.

parametervectoriscorrespondingly θ = [θ ,θ ,θ ,...,θ ](cid:62),allowingus

$$
0 1 2 D
$$

towritethepredictorasalinearfunction
f(x , θ) = θ(cid:62)x . (8.4)

Thislinearpredictorisequivalenttotheaffinemodel

$$
(cid:88) f(x , \theta) = \theta + \theta x(d) .
$$ ((8.5))

$$
n 0 dn d=1
$$

The predictor takes the vector of features representing a single example
x as input and produces a real-valued output, i.e., f : RD+1 R. The

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

260 When Models Meet Data

previous figures in this chapter had a straight line as a predictor, which
meansthatwehaveassumedanaffinefunction.
Instead of a linear function, we may wish to consider non-linear func-
tionsaspredictors.Recentadvancesinneuralnetworksallowforefficient
computationofmorecomplexnon-linearfunctionclasses.

Given the class of functions, we want to search for a good predictor.
Wenowmoveontothesecondingredientofempiricalriskminimization:
howtomeasurehowwellthepredictorfitsthetrainingdata.

8.2.2 Loss Function for Training

Considerthelabely foraparticularexample;andthecorrespondingpre-

diction yˆ that we make based on x . To define what it means to fit the

lossfunction datawell,weneedtospecifya lossfunction (cid:96)(yn, yˆn) thattakestheground
truthlabelandthepredictionasinputandproducesanon-negativenum-
ber (referred to as the loss) representing how much error we have made
Theexpression onthisparticularprediction.Ourgoalforfindingagoodparametervector
“error”isoftenused θ∗ istominimizetheaveragelossonthesetof N trainingexamples.

One assumption that is commonly made in machine learning is that
independentand the set of examples (x1,y1),...,(x N,y N) is independent and identically
identically distributed. The word independent (Section 6.4.5) means that two data
distributed points (x ,y ) and (x ,y ) donotstatisticallydependoneachother,mean-

ing that the empirical mean is a good estimate of the population mean
(Section 6.4.1). This implies that we can use the empirical mean of the
trainingset lossonthetrainingdata.Foragiven trainingset (x1,y1),..., (x N,y N) ,
{ }
we introduce the notation of an example matrix X := [x ,...,x ](cid:62)

$$
1 N
$$

∈
RN×D and a label vector y := [y ,...,y ](cid:62) RN. Using this matrix

$$
1 N
$$

∈
notationtheaveragelossisgivenby

1 (cid:88)
R (f, X, y) = (cid:96)(y , yˆ ) , (8.6)

$$
emp N nn n=1
$$

empiricalrisk where yˆn = f(xn, θ). Equation (8.6) is called the empirical risk and de-
pendsonthreearguments,thepredictor f andthedata X, y.Thisgeneral
empiricalrisk strategyforlearningiscalledempiricalriskminimization.

**Definition (Example 8):**
Example 8.2 (Least-Squares Loss)

Continuing the example of least-squares regression, we specify that we
measure the cost of making an error during training using the squared
loss (cid:96)(y , yˆ ) = (y yˆ )2.Wewishtominimizetheempiricalrisk(8.6),

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

8.2Empirical Risk Minimization 261

whichistheaverageofthelossesoverthedata

1 (cid:88)
min (y f(x , θ))2, (8.7)

$$
\theta\inRD N n − n n=1
$$

wherewesubstitutedthe predictor yˆ = f(x , θ).Byusingour choiceof

alinearpredictor f(x , θ) = θ(cid:62)x ,weobtaintheoptimizationproblem

1 (cid:88)
min (y θ(cid:62)x )2. (8.8)

$$
\theta\inRD N n − n n=1
$$

Thisequationcanbeequivalentlyexpressedinmatrixform
1
min y Xθ2. (8.9)
θ∈RD N (cid:107) − (cid:107)
Thisisknownastheleast-squaresproblem.Thereexistsaclosed-forman- least-squares
alytic solution for this by solving the normal equations, which we will problem
discussin Section9.2.

We are not interested in a predictor that only performs well on the
training data. Instead, we seek a predictor that performs well (has low
risk) on unseen test data. More formally, we are interested in finding a
predictor f (withparametersfixed)thatminimizesthe expectedrisk expectedrisk
R (f) = E [(cid:96)(y,f(x))] , (8.10)

$$
true x,y
$$

where y is the label and f(x) is the prediction based on the example x.
Thenotation R (f) indicatesthatthisisthetrueriskifwehadaccessto

$$
true
$$

aninfiniteamountofdata.Theexpectationisoverthe(infinite)setofall Anotherphrase
possibledataandlabels.Therearetwopracticalquestionsthatarisefrom commonlyusedfor

our desire to minimize expected risk, which we address in the following

“populationrisk”.

twosubsections:

Howshouldwechangeourtrainingproceduretogeneralizewell?
Howdoweestimateexpectedriskfrom(finite)data?
Remark. Many machine learning tasks are specified with an associated
performance measure, e.g., accuracy of prediction or root mean squared
error.Theperformancemeasurecouldbemorecomplex,becostsensitive,
and capture details about the particular application. In principle, the de-
signofthelossfunctionforempiricalriskminimizationshouldcorrespond
directly to the performance measure specified by the machine learning
task.Inpractice,thereisoftenamismatchbetweenthedesignoftheloss
function and the performance measure. This could be due to issues such
aseaseofimplementationorefficiencyofoptimization.
♦

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

262 When Models Meet Data

8.2.3 Regularization to Reduce Overfitting

This section describes an addition to empirical risk minimization that al￾
lows it to generalize well (approximately minimizing expected risk). Re￾
call that the aim of training a machine learning predictor is so that we can
perform well on unseen data, i.e., the predictor generalizes well. We sim￾
ulate this unseen data by holding out a proportion of the whole dataset.
test set This hold out set is referred to as the test set. Given a sufficiently rich class
Even knowing only of functions for the predictor f, we can essentially memorize the training
the performance of data to obtain zero empirical risk. While this is great to minimize the loss

the predictor on the

test set leaks (and therefore the risk) on the training data, we would not expect the
information (Blum predictor to generalize well to unseen data. In practice, we have only a
and Hardt, 2015). finite set of data, and hence we split our data into a training and a test
set. The training set is used to fit the model, and the test set (not seen
by the machine learning algorithm during training) is used to evaluate
generalization performance. It is important for the user to not cycle back
to a new round of training after having observed the test set. We use the
subscripts and to denote the training and test sets, respectively.

$$
train test
$$

We will revisit this idea of using a finite dataset to evaluate expected risk
in Section 8.2.4.
overfitting It turns out that empirical risk minimization can lead to overfitting, i.e.,
the predictor fits too closely to the training data and does not general￾
ize well to new data (Mitchell, 1997). This general phenomenon of hav￾
ing very small average loss on the training set but large average loss on
the test set tends to occur when we have little data and a complex hy￾
pothesis class. For a particular predictor f (with parameters fixed), the
phenomenon of overfitting occurs when the risk estimate from the train￾
ing data Remp(f, Xtrain, ytrain) underestimates the expected risk Rtrue(f).
Since we estimate the expected risk Rtrue(f) by using the empirical risk
on the test set Remp(f, Xtest, ytest) if the test risk is much larger than
the training risk, this is an indication of overfitting. We revisit the idea of
overfitting in Section 8.3.3.
Therefore, we need to somehow bias the search for the minimizer of
empirical risk by introducing a penalty term, which makes it harder for
the optimizer to return an overly flexible predictor. In machine learning,
regularization the penalty term is referred to as regularization. Regularization is a way
to compromise between accurate solution of empirical risk minimization
and the size or complexity of the solution.

**Definition (Example 8):**
Example 8.3 (Regularized Least Squares)

Regularization is an approach that discourages complex or extreme solu￾
tions to an optimization problem. The simplest regularization strategy is

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

8.2Empirical Risk Minimization 263

toreplacetheleast-squaresproblem
1
min y Xθ2. (8.11)
θ N(cid:107) − (cid:107)
in the previous example with the “regularized” problem by adding a
penaltyterminvolvingonly θ:
1
min y Xθ 2 +λ θ 2 . (8.12)
θ N(cid:107) − (cid:107) (cid:107) (cid:107)

$$
2
$$

The additional term θ is called the regularizer, and the parameter regularizer
(cid:107) (cid:107)
λ is the regularization parameter. The regularization parameter trades regularization
off minimizing the loss on the training set and the magnitude of the pa- parameter
rameters θ. It often happens that the magnitude of the parameter values
becomesrelativelylargeifwerunintooverfitting(Bishop,2006).

Theregularizationtermissometimescalledthepenaltyterm,whichbi- penaltyterm
asesthevector θ tobeclosertotheorigin.Theideaofregularizationalso
appearsinprobabilisticmodelsasthepriorprobabilityoftheparameters.
Recallfrom Section6.6thatfortheposteriordistributiontobeofthesame
formasthepriordistribution,thepriorandthelikelihoodneedtobecon-
jugate.Wewillrevisitthisideain Section8.3.2.Wewillseein Chapter12
thattheideaoftheregularizerisequivalenttotheideaofalargemargin.

8.2.4 Cross-Validation to Assess the Generalization Performance

Wementionedintheprevioussectionthatwemeasurethegeneralization
error by estimating it by applying the predictor on test data. This data is
alsosometimesreferredtoasthe validationset.Thevalidationsetisasub- validationset
setoftheavailabletrainingdatathatwekeepaside.Apracticalissuewith
this approach is that the amount of data is limited, and ideally we would
use as much of the data available to train the model. This would require
us to keep our validation set small, which then would lead to a noisy
V
estimate (with high variance) of the predictive performance. One solu-
tion to these contradictory objectives (large training set, large validation
set)istouse cross-validation. K-foldcross-validationeffectivelypartitions cross-validation
the data into K chunks, K 1 of which form the training set , and
− R
the last chunk serves as the validation set (similar to the idea outlined
V
previously). Cross-validation iterates through (ideally) all combinations
of assignments of chunks to and ; see Figure 8.4. This procedure is
R V
repeated for all K choices for the validation set, and the performance of
themodelfromthe K runsisaveraged.
Wepartitionourdatasetintotwosets= ,suchthattheydonot
D R∪V
overlap ( = ), where is the validation set, and train our model
R∩V∅ V
on . After training, we assess the performance of the predictor f on the
R

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

264 When Models Meet Data

Figure8.4 K-fold

cross-validation.
Training
Thedatasetis
dividedinto K =5
chunks, K − 1 of
whichserveasthe
trainingset(blue)
andoneasthe Validation
validationset
(orangehatch).

| col_0 |
| --- |
|  |
|  |
|  |
|  |


| col_0 |
| --- |
|  |
|  |
|  |
|  |


| col_0 |
| --- |
|  |
|  |
|  |
|  |


| col_0 |
| --- |
|  |
|  |
|  |
|  |


| col_0 |
| --- |
|  |
|  |
|  |
|  |


validation set (e.g., by computing root mean square error (RMSE) of
V
thetrainedmodelonthevalidationset).Moreprecisely,foreachpartition
k the training data (k) produces a predictor f(k), which is then applied
R

$$
tovalidationset (k) tocomputetheempiricalrisk R(f(k), (k)).Wecycle
$$

V V
throughallpossiblepartitioningsofvalidationandtrainingsetsandcom-
pute the average generalization error of the predictor. Cross-validation
approximatestheexpectedgeneralizationerror

1 (cid:88)
E [R(f, )] R(f(k), (k)) , (8.13)
V V≈K V

$$
k=1
$$

where R(f(k), (k)) is the risk (e.g., RMSE) on the validation set (k) for
V V
predictor f(k). The approximation has two sources: first, due to the finite

$$
trainingset,whichresultsinnotthebestpossible f(k);andsecond,dueto
$$

the finite validation set, which results in an inaccurate estimation of the
risk R(f(k), (k)). A potential disadvantage of K-fold cross-validation is
V
the computational cost of training the model K times, which can be bur-
densome if the training cost is computationally expensive. In practice, it
isoftennotsufficienttolookatthedirectparametersalone.Forexample,
we need to explore multiple complexity parameters (e.g., multiple regu-
larizationparameters),whichmaynotbedirectparametersofthemodel.
Evaluatingthequalityofthemodel,dependingonthesehyperparameters,
mayresultinanumberoftrainingrunsthatisexponentialinthenumber
ofmodelparameters.Onecanusenestedcross-validation(Section8.6.1)
tosearchforgoodhyperparameters.
embarrassingly However,cross-validationisan embarrassinglyparallel problem,i.e.,lit-
parallel tle effort is needed to separate the problem into a number of parallel
tasks.Givensufficientcomputingresources(e.g.,cloudcomputing,server
farms),cross-validationdoesnotrequirelongerthanasingleperformance
assessment.
Inthissection,wesawthatempiricalriskminimizationisbasedonthe
followingconcepts:thehypothesisclassoffunctions,thelossfunctionand
regularization.In Section8.3,wewillseetheeffectofusingaprobability
distributiontoreplacetheideaoflossfunctionsandregularization.

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

8.3Parameter Estimation 265

8.2.5 Further Reading

Due to the fact that the original development of empirical risk minimiza-
tion (Vapnik, 1998) was couched in heavily theoretical language, many
of the subsequent developments have been theoretical. The area of study
is called statistical learning theory (Vapnik, 1999; Evgeniou et al., 2000; statisticallearning
Hastieetal.,2001;von Luxburgand Scho¨lkopf,2011).Arecentmachine theory
learningtextbookthatbuildsonthetheoreticalfoundationsanddevelops
efficientlearningalgorithmsis Shalev-Shwartzand Ben-David(2014).
Theconceptofregularizationhasitsrootsinthesolutionofill-posedin-
verse problems (Neumaier, 1998). The approach presented here is called
Tikhonovregularization,andthereisacloselyrelatedconstrainedversion Tikhonov
called Ivanov regularization. Tikhonov regularization has deep relation- regularization
ships to the bias-variance trade-off and feature selection (Bu¨hlmann and
Van De Geer, 2011). An alternative to cross-validation is bootstrap and
jackknife(Efronand Tibshirani,1993;Davidsonand Hinkley,1997;Hall,
1992).
Thinking about empirical risk minimization (Section 8.2) as “probabil-
ity free” is incorrect. There is an underlying unknown probability distri-
bution p(x,y) that governs the data generation. However, the approach
of empirical risk minimization is agnostic to that choice of distribution.
This is in contrast to standard statistical approaches that explicitly re-
quire the knowledge of p(x,y). Furthermore, since the distribution is a
jointdistributiononbothexamples x andlabels y,thelabelscanbenon-
deterministic. In contrast to standard statistics we do not need to specify
thenoisedistributionforthelabels y.

8.3 Parameter Estimation

In Section 8.2, we did not explicitly model our problem using probability
distributions. In this section, we will see how to use probability distribu-
tions to model our uncertainty due to the observation process and our
uncertainty in the parameters of our predictors. In Section 8.3.1, we in-
troducethelikelihood,whichisanalogoustotheconceptoflossfunctions
(Section8.2.2)inempiricalriskminimization.Theconceptofpriors(Sec-
tion8.3.2)isanalogoustotheconceptofregularization(Section8.2.3).

8.3.1 Maximum Likelihood Estimation

Theideabehind maximumlikelihoodestimation (MLE)istodefineafunc- maximumlikelihood
tion of the parameters that enables us to find a model that fits the data estimation
well. The estimation problem is focused on the likelihood function, or likelihood
more precisely its negative logarithm. For data represented by a random
variable x and for a family of probability densities p(x θ) parametrized
|
by θ,the negativelog-likelihood isgivenby negative

log-likelihood
(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

266 When Models Meet Data
(θ) = log p(x θ) . (8.14)

L − |
The notation (θ) emphasizes the fact that the parameter θ is varying

L
andthedata x isfixed.Weveryoftendropthereferenceto x whenwriting
the negative log-likelihood, as it is really a function of θ, and write it as
(θ) when the random variable representing the uncertainty in the data
L
isclearfromthecontext.
Let us interpret what the probability density p(x θ) is modeling for a
|
fixedvalueof θ.Itisadistributionthatmodelstheuncertaintyofthedata.
In other words, once we have chosen the type of function we want as a
predictor,thelikelihoodprovidestheprobabilityofobservingdata x.
In a complementary view, if we consider the data to be fixed (because
ithasbeenobserved),andwevarytheparameters θ,whatdoes (θ) tell
L
us?Ittellsushowlikelyaparticularsettingof θ isfortheobservations x.
Basedonthissecondview,themaximumlikelihoodestimatorgivesusthe
mostlikelyparameter θ forthesetofdata.
We consider the supervised learning setting, where we obtain pairs
(x ,y ),...,(x ,y ) with x RD and labels y R. We are inter-

$$
11 NN n n
$$

∈ ∈
ested in constructing a predictor that takes a feature vector x as input

and produces a prediction y (or something close to it), i.e., given a vec-

torx wewanttheprobabilitydistributionofthelabely .Inotherwords,

we specify the conditional probability distribution of the labels given the
examplesfortheparticularparametersetting θ.

**Definition (Example 8):**
Example 8.4

The first example that is often used is to specify that the conditional
probability of the labels given the examples is a Gaussian distribution. In
other words, we assume that we can explain our observation uncertainty
by independent Gaussian noise (refer to Section 6.5) with zero mean,
(cid:0) (cid:1)
ε 0, σ2 . We further assume that the linear model x(cid:62)θ is used for
n ∼ N n
prediction.Thismeanswespecifya Gaussianlikelihoodforeachexample
labelpair (x ,y ),

p(y x , θ) = (cid:0)y x(cid:62)θ, σ2(cid:1) . (8.15)

n| nN n| n

An illustration of a Gaussian likelihood for a given parameter θ is shown
in Figure 8.3. We will see in Section 9.2 how to explicitly expand the
precedingexpressionoutintermsofthe Gaussiandistribution.

independentand Weassumethatthesetofexamples (x1,y1),..., (x N,y N) are independent
identically andidenticallydistributed(i.i.d.).Theword“independent”(Section6.4.5)
distributed implies that the likelihood of the whole dataset ( = y ,...,y and

$$
1 N
$$

Y{ }
= x ,...,x factorizes into a product of the likelihoods of each

$$
1 N
$$

X{ }

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

8.3Parameter Estimation 267
individualexample

(cid:89)
p( , θ) = p(y x , θ) , (8.16)

Y|X |

$$
n=1
$$

where p(y x , θ) isaparticulardistribution(whichwas Gaussianin Ex-

|
ample8.4).Theexpression“identicallydistributed”meansthateachterm
in the product (8.16) is of the same distribution, and all of them share
the same parameters. It is often easier from an optimization viewpoint to
computefunctionsthatcanbedecomposedintosumsofsimplerfunctions.

Hence,inmachinelearningweoftenconsiderthenegativelog-likelihood Recall log(ab)=
log(a)+log(b)
N

(cid:88)
(θ) = log p( , θ) = log p(y x , θ) . (8.17)

L − Y|X − |

$$
n=1
$$

Whileitistempingtointerpretthefactthat θ isontherightofthecondi-
tioningin p(y x , θ) (8.15),andhenceshouldbeinterpretedasobserved

|
andfixed,thisinterpretationisincorrect.Thenegativelog-likelihood (θ)
L
is a function of θ. Therefore, to find a good parameter vector θ that
explains the data (x ,y ),..., (x ,y ) well, minimize the negative log-

$$
1 1 N N
$$

likelihood (θ) withrespectto θ.
L
Remark. The negative sign in (8.17) is a historical artifact that is due
to the convention that we want to maximize likelihood, but numerical
optimizationliteraturetendstostudyminimizationoffunctions.
♦

**Definition (Example 8):**
Example 8.5

Continuing on our example of Gaussian likelihoods (8.15), the negative
log-likelihoodcanberewrittenas

(θ) = (cid:88) log p(y x , θ) = (cid:88) log (cid:0)y x(cid:62)θ, σ2(cid:1) (8.18a)
L − n| n − N n| n

$$
n=1 n=1
$$

= (cid:88)N log 1 exp (cid:18) (yn − x(cid:62)n θ)2 (cid:19) (8.18b)
− √2πσ2 − 2σ2

$$
n=1
$$

= (cid:88)N logexp (cid:18) (yn − x(cid:62)n θ)2 (cid:19) (cid:88)N log 1 (8.18c)
− − 2σ2 − √2πσ2

$$
n=1 n=1 N N
$$

1(cid:88) (cid:88) 1
= (y x(cid:62)θ)2 log . (8.18d)
2σ2 n− n − √2πσ2

$$
n=1 n=1
$$

As σ isgiven,thesecondtermin(8.18d)isconstant,andminimizing (θ)
L
corresponds to solving the least-squares problem (compare with (8.8))
expressedinthefirstterm.

It turns out that for Gaussian likelihoods the resulting optimization

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

268 When Models Meet Data

Figure 8.5 For the

given data, the 150
maximum likelihood
estimate of the 125
parameters results
in the black

$$
100
$$

diagonal line. The
orangesquare y 75
shows the value of
the maximum

$$
50
$$

likelihood
prediction at

$$
25
$$

$$
x = 60.
$$

$$
0 0 10 20 30 40 50 60 70 80
$$

### x

Figure 8.6

Comparingthe 150 MLE
predictions with the MAP
maximum likelihood

$$
125
$$

estimate and the
MAP estimate at 100
x = 60. The prior
biases the slope to y

$$
75
$$

be less steep and the
intercept to be

$$
50
$$

closer to zero. In
this example, the

$$
25
$$

bias that moves the
intercept closer to

$$
0 zeroactually 0 10 20 30 40 50 60 70 80
$$

increases the slope.

### x

problem corresponding to maximum likelihood estimation has a closed￾
form solution. We will see more details on this in Chapter 9. Figure 8.5
shows a regression dataset and the function that is induced by the maxi￾
mum-likelihood parameters. Maximum likelihood estimation may suffer
from overfitting (Section 8.3.3), analogous to unregularized empirical risk
minimization (Section 9.2.3). For other likelihood functions, i.e., if we
model our noise with non-Gaussian distributions, maximum likelihood es￾
timation may not have a closed-form analytic solution. In this case, we
resort to numerical optimization methods discussed in Chapter 7.

8.3.2 Maximum A Posteriori Estimation

If we have prior knowledge about the distribution of the parameters θ, we
can multiply an additional term to the likelihood. This additional term is
a prior probability distribution on parameters p(θ). For a given prior, after

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

8.3Parameter Estimation 269
observing some data x, how should we update the distribution of θ? In
otherwords,howshouldwerepresentthefactthatwehavemorespecific
knowledge of θ after observing data x? Bayes’ theorem, as discussed in
Section 6.3, gives us a principled tool to update our probability distribu-
tionsofrandomvariables.Itallowsustocomputea posterior distribution posterior
p(θ x) (the more specific knowledge) on the parameters θ from general
|
prior statements (prior distribution) p(θ) and the function p(x θ) that prior
|
linkstheparameters θ andtheobserveddata x (calledthe likelihood): likelihood
p(x θ)p(θ)
p(θx)= | . (8.19)
| p(x)
Recall that we are interested in finding the parameter θ that maximizes
the posterior. Since the distribution p(x) does not depend on θ, we can
ignorethevalueofthedenominatorfortheoptimizationandobtain
p(θ x) p(x θ)p(θ) . (8.20)
| ∝ |
The preceding proportion relation hides the density of the data p(x),
which may be difficult to estimate. Instead of estimating the minimum
of the negative log-likelihood, we now estimate the minimum of the neg-
ative log-posterior, which is referred to as maximum a posteriori estima- maximuma
tion (MAP estimation). An illustration of the effect of adding a zero-mean posteriori

Gaussianpriorisshownin Figure8.6.

**Definition (Example 8):**
Example 8.6

Inadditiontotheassumptionof Gaussianlikelihoodinthepreviousexam-
ple, we assume that the parameter vector is distributed as a multivariate
(cid:0) (cid:1)
Gaussian with zero mean, i.e., p(θ) = 0, Σ , where Σ is the covari-
N
ance matrix (Section 6.5). Note that the conjugate prior of a Gaussian
is also a Gaussian (Section 6.6.1), and therefore we expect the posterior
distribution to also be a Gaussian. We will see the details of maximum a
posterioriestimationin Chapter9.

The idea of including prior knowledge about where good parameters
lie is widespread in machine learning. An alternative view, which we saw
in Section 8.2.3, is the idea of regularization, which introduces an addi-
tional term that biases the resulting parameters to be close to the origin.
Maximum a posteriori estimation can be considered to bridge the non-
probabilistic and probabilistic worlds as it explicitly acknowledges the
need for a prior distribution but it still only produces a point estimate
oftheparameters.
Remark. The maximum likelihood estimate θ possesses the following

properties(Lehmannand Casella,1998;Efronand Hastie,2016):
Asymptotic consistency: The MLE converges to the true value in the

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

270 When Models Meet Data

Figure 8.7 Model

fitting. In a Mθ parametrized class Mθ of models, we

$$
M\theta
$$

optimize the model ∗

$$
parameters \theta to M∗
$$

$$
M\theta_{0}
$$

minimize the
distance to the true
(unknown) model
M∗.

limit of infinitely many observations, plus a random error that is ap￾
proximately normal.
The size of the samples necessary to achieve these properties can be
quite large.
The error’s variance decays in 1/N, where N is the number of data
points.
Especially, in the “small” data regime, maximum likelihood estimation
can lead to overfitting.
♦
The principle of maximum likelihood estimation (and maximum a pos￾
teriori estimation) uses probabilistic modeling to reason about the uncer￾
tainty in the data and model parameters. However, we have not yet taken
probabilistic modeling to its full extent. In this section, the resulting train￾
ing procedure still produces a point estimate of the predictor, i.e., training
returns one single set of parameter values that represent the best predic￾
tor. In Section 8.4, we will take the view that the parameter values should
also be treated as random variables, and instead of estimating “best” val￾
ues of that distribution, we will use the full parameter distribution when
making predictions.

8.3.3 Model Fitting

Consider the setting where we are given a dataset, and we are interested
in fitting a parametrized model to the data. When we talk about “fit￾
ting”, we typically mean optimizing/learning model parameters so that
they minimize some loss function, e.g., the negative log-likelihood. With
maximum likelihood (Section 8.3.1) and maximum a posteriori estima￾
tion (Section 8.3.2), we already discussed two commonly used algorithms
for model fitting.
The parametrization of the model defines a model class Mθ with which
we can operate. For example, in a linear regression setting, we may define
the relationship between inputs x and (noise-free) observations y to be
y = ax + b, where θ := {a, b} are the model parameters. In this case, the
model parameters θ describe the family of affine functions, i.e., straight
lines with slope a, which are offset from 0 by b. Assume the data comes

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

8.3Parameter Estimation 271

Figure8.8 Fitting

| col_0 | Trainingdata
MLE |
| --- | --- |
|  |  |


4 Trainingdata4 Trainingdata4 Trainingdata
MLE MLE MLE(bymaximum
2 2 2 likelihood)of

y0 y0 y0 differentmodel

−2 −2 −2 classestoa
4 4 4 regressiondataset.
− − −
4 2 0 2 4 4 2 0 2 4 4 2 0 2 4
− − x − − x − − x

(a)Overfitting (b)Underfitting. (c)Fittingwell.

from a model M∗, which is unknown to us. For a given training dataset,
we optimize θ so that M is as close as possible to M∗, where the “close-

ness” is defined by the objective function we optimize (e.g., squared loss
onthetrainingdata).Figure8.7illustratesasettingwherewehaveasmall
model class (indicated by the circle M ), and the data generation model

M∗ lies outside the set of considered models. We begin our parameter
search at M . After the optimization, i.e., when we obtain the best pos-

sible parameters θ∗, we distinguish three different cases: (i) overfitting,
(ii) underfitting, and (iii) fitting well. We will give a high-level intuition
ofwhatthesethreeconceptsmean.
Roughly speaking, overfitting refers to the situation where the para- overfitting
metrized model class is too rich to model the dataset generated by M∗,
i.e.,M couldmodelmuchmorecomplicateddatasets.Forinstance,ifthe

dataset was generated by a linear function, and we define M to be the

class of seventh-order polynomials, we could model not only linear func-
tions, but also polynomials of degree two, three, etc. Models that over-
fit typically have a large number of parameters. An observation we often Onewaytodetect
makeisthattheoverlyflexiblemodelclass M usesallitsmodelingpower overfittingin

to reduce the training error. If the training data is noisy, it will therefore

findsomeuseful signal inthenoiseitself.Thiswill causeenormousprob-

lemswhenwepredictawayfromthetrainingdata.Figure8.8(a)givesan trainingriskbut
example of overfitting in the context of regression where the model pa- hightestriskduring
rametersarelearnedbymeansofmaximumlikelihood(see Section8.3.1). crossvalidation

(Section8.2.4).

Wewilldiscussoverfittinginregressionmorein Section9.2.2.
When we run into underfitting, we encounter the opposite problem underfitting
where the model class M is not rich enough. For example, if our dataset

was generated by a sinusoidal function, but θ only parametrizes straight
lines, the best optimization procedure will not get us close to the true
model.However,westilloptimizetheparametersandfindthebeststraight
line that models the dataset. Figure 8.8(b) shows an example of a model
thatunderfitsbecauseitisinsufficientlyflexible.Modelsthatunderfittyp-
icallyhavefewparameters.
The third case is when the parametrized model class is about right.
Then,ourmodelfitswell,i.e.,itneitheroverfitsnorunderfits.Thismeans
our model class is just rich enough to describe the dataset we are given.
Figure8.8(c)showsamodelthatfitsthegivendatasetfairlywell.Ideally,

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

272 When Models Meet Data
this is the model class we would want to work with since it has good
generalizationproperties.
In practice, we often define very rich model classes M with many pa-

rameters,suchasdeepneuralnetworks.Tomitigatetheproblemofover-
fitting,wecanuseregularization(Section8.2.3)orpriors(Section8.3.2).
Wewilldiscusshowtochoosethemodelclassin Section8.6.

8.3.4 Further Reading

When considering probabilistic models, the principle of maximum likeli-
hoodestimationgeneralizestheideaofleast-squaresregressionforlinear
models, which we will discuss in detail in Chapter 9. When restricting
the predictor to have linear form with an additional nonlinear function ϕ
appliedtotheoutput,i.e.,
p(y x , θ) = ϕ(θ(cid:62)x ) , (8.21)

nn n

|
we can consider other models for other prediction tasks, such as binary
classification or modeling count data (Mc Cullagh and Nelder, 1989). An
alternative view of this is to consider likelihoods that are from the ex-
ponential family (Section 6.6). The class of models, which have linear
dependence between parameters and data, and have potentially nonlin-
linkfunction ear transformation ϕ (called a link function), is referred to as generalized
generalizedlinear linearmodels(Agresti,2002,chapter4).
model Maximum likelihood estimation has a rich history, and was originally
proposedby Sir Ronald Fisherinthe1930s.Wewillexpandupontheidea
of a probabilistic model in Section 8.4. One debate among researchers
whouseprobabilisticmodels,isthediscussionbetween Bayesianandfre-
quentist statistics. As mentioned in Section 6.1.1, it boils down to the
definition of probability. Recall from Section 6.1 that one can consider
probabilitytobeageneralization(byallowinguncertainty)oflogicalrea-
soning (Cheeseman, 1985; Jaynes, 2003). The method of maximum like-
lihood estimation is frequentist in nature, and the interested reader is
pointed to Efron and Hastie (2016) for a balanced view of both Bayesian
andfrequentiststatistics.
There are some probabilistic models where maximum likelihood esti-
mationmaynotbepossible.Thereaderisreferredtomoreadvancedsta-
tisticaltextbooks,e.g.,Casellaand Berger(2002),forapproaches,suchas
methodofmoments, M-estimation,andestimatingequations.

8.4 Probabilistic Modeling and Inference

Inmachinelearning,wearefrequentlyconcernedwiththeinterpretation
and analysis of data, e.g., for prediction of future events and decision
making. To make this task more tractable, we often build models that
generativeprocess describethe generativeprocess thatgeneratestheobserveddata.

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

8.4Probabilistic Modelingand Inference 273
For example, we can describe the outcome of a coin-flip experiment
(“heads” or “tails”) in two steps. First, we define a parameter µ, which
describestheprobabilityof“heads”astheparameterofa Bernoullidistri-
bution (Chapter 6); second, we can sample an outcome x head,tail
∈{ }
from the Bernoulli distribution p(x µ) = Ber(µ). The parameter µ gives
|
rise to a specific dataset and depends on the coin used. Since µ is un-
X
known in advance and can never be observed directly, we need mecha-
nisms to learn something about µ given observed outcomes of coin-flip
experiments.Inthefollowing,wewilldiscusshowprobabilisticmodeling
canbeusedforthispurpose.

8.4.1 Probabilistic Models

Probabilistic models represent the uncertain aspects of an experiment as modelisspecified
probability distributions. The benefit of using probabilistic models is that bythejoint

distributionofall

they offer a unified and consistent set of tools from probability theory

randomvariables.

(Chapter6)formodeling,inference,prediction,andmodelselection.
In probabilistic modeling, the joint distribution p(x, θ) of the observed
variables x and the hidden parameters θ is of central importance: It en-
capsulatesinformationfromthefollowing:
Thepriorandthelikelihood(productrule,Section6.3).
The marginal likelihood p(x), which will play an important role in
modelselection(Section8.6),canbecomputedbytakingthejointdis-
tributionandintegratingouttheparameters(sumrule,Section6.3).
Theposterior,whichcanbeobtainedbydividingthejointbythemarginal
likelihood.
Only the joint distribution has this property. Therefore, a probabilistic
modelisspecifiedbythejointdistributionofallitsrandomvariables.

8.4.2 Bayesian Inference

Akeytaskinmachinelearningistotakeamodelandthedatatouncover estimationcanbe
the values of the model’s hidden variables θ given the observed variables phrasedasan

x. In Section 8.3.1, we already discussed two ways for estimating model

parameters θ using maximum likelihood or maximum a posteriori esti-
mation. In both cases, we obtain a single-best value for θ so that the key
algorithmic problem of parameter estimation is solving an optimization
problem.Oncethesepointestimates θ∗ areknown,weusethemtomake
predictions. More specifically, the predictive distribution will be p(x θ∗),
whereweuse θ∗ inthelikelihoodfunction. |
Asdiscussedin Section6.3,focusingsolelyonsomestatisticofthepos-
terior distribution (such as the parameter θ∗ that maximizes the poste-
rior) leads to loss of information, which can be critical in a system that

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

274 When Models Meet Data
uses the prediction p(x θ∗) to make decisions. These decision-making
|
Bayesianinference systems typically have different objective functions than the likelihood, a
isaboutlearningthe squared-error loss or a mis-classification error. Therefore, having the full

posterior distribution around can be extremely useful and leads to more

randomvariables.

robust decisions. Bayesian inference is about finding this posterior distri-

Bayesianinference

bution(Gelmanetal.,2004).Foradataset ,aparameterprior p(θ),and
X
alikelihoodfunction,theposterior
p( θ)p(θ) (cid:90)
p(θ ) = X | , p( ) = p( θ)p(θ)dθ , (8.22)
|X p() X X|
X
Bayesianinference is obtained by applying Bayes’ theorem. The key idea is to exploit Bayes’
invertsthe theoremtoinverttherelationshipbetweentheparameters θ andthedata
relationship (givenbythelikelihood)toobtaintheposteriordistributionp(θ ).
betweenparameters X |X
The implication of having a posterior distribution on the parameters is

that it can be used to propagate uncertainty from the parameters to the
data. More specifically, with a distribution p(θ) on the parameters our
predictionswillbe
(cid:90)
p(x) = p(x θ)p(θ)dθ = E [p(x θ)] , (8.23)

| |
and they no longer depend on the model parameters θ, which have been
marginalized/integrated out. Equation (8.23) reveals that the prediction
isanaverageoverallplausibleparametervalues θ,wheretheplausibility
isencapsulatedbytheparameterdistribution p(θ).
Havingdiscussedparameterestimationin Section8.3and Bayesianin-
ferencehere,letuscomparethesetwoapproachestolearning.Parameter
estimationviamaximumlikelihoodor MAPestimationyieldsaconsistent
point estimate θ∗ of the parameters, and the key computational problem
tobesolvedisoptimization.Incontrast,Bayesianinferenceyieldsa(pos-
terior) distribution, and the key computational problem to be solved is
integration.Predictionswithpointestimatesarestraightforward,whereas
predictionsinthe Bayesianframeworkrequiresolvinganotherintegration
problem; see (8.23). However, Bayesian inference gives us a principled
way to incorporate prior knowledge, account for side information, and
incorporate structural knowledge, all of which is not easily done in the
contextofparameterestimation.Moreover,thepropagationofparameter
uncertainty to the prediction can be valuable in decision-making systems
for risk assessment and exploration in the context of data-efficient learn-
ing(Deisenrothetal.,2015;Kamtheand Deisenroth,2018).
While Bayesianinferenceisamathematicallyprincipledframeworkfor
learning about parameters and making predictions, there are some prac-
tical challenges that come with it because of the integration problems we
needtosolve;see(8.22)and(8.23).Morespecifically,ifwedonotchoose
aconjugatepriorontheparameters(Section6.6.1),theintegralsin(8.22)
and(8.23)arenotanalyticallytractable,andwecannotcomputethepos-

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

8.4Probabilistic Modelingand Inference 275
terior, the predictions, or the marginal likelihood in closed form. In these
cases, we need to resort to approximations. Here, we can use stochas-
tic approximations, such as Markov chain Monte Carlo (MCMC) (Gilks
et al., 1996), or deterministic approximations, such as the Laplace ap-
proximation (Bishop, 2006; Barber, 2012; Murphy, 2012), variational in-
ference (Jordan et al., 1999; Blei et al., 2017), or expectation propaga-
tion(Minka,2001a).
Despite these challenges, Bayesian inference has been successfully ap-
pliedtoavarietyofproblems,includinglarge-scaletopicmodeling(Hoff-
man et al., 2013), click-through-rate prediction (Graepel et al., 2010),
data-efficientreinforcementlearningincontrolsystems(Deisenrothetal.,
2015),onlinerankingsystems(Herbrichetal.,2007),andlarge-scalerec-
ommender systems. There are generic tools, such as Bayesian optimiza-
tion (Brochu et al., 2009; Snoek et al., 2012; Shahriari et al., 2016), that
are very useful ingredients for an efficient search of meta parameters of
modelsoralgorithms.
Remark. In the machine learning literature, there can be a somewhat ar-
bitraryseparationbetween(random)“variables”and“parameters”.While
parameters are estimated (e.g., via maximum likelihood), variables are
usually marginalized out. In this book, we are not so strict with this sep-
aration because, in principle, we can place a prior on any parameter and
integrateitout,whichwouldthenturntheparameterintoarandomvari-
ableaccordingtotheaforementionedseparation.
♦

8.4.3 Latent-Variable Models

In practice, it is sometimes useful to have additional latent variables z latentvariable
(besides the model parameters θ) as part of the model (Moustaki et al.,
2015). These latent variables are different from the model parameters
θ as they do not parametrize the model explicitly. Latent variables may
describe the data-generating process, thereby contributing to the inter-
pretability of the model. They also often simplify the structure of the
model and allow us to define simpler and richer model structures. Sim-
plification of the model structure often goes hand in hand with a smaller
number of model parameters (Paquet, 2008; Murphy, 2012). Learning in
latent-variablemodels(atleastviamaximumlikelihood)canbedoneina
principledwayusingtheexpectationmaximization(EM)algorithm(Demp-
ster et al., 1977; Bishop, 2006). Examples, where such latent variables
are helpful, are principal component analysis for dimensionality reduc-
tion(Chapter10),Gaussianmixturemodelsfordensityestimation(Chap-
ter 11), hidden Markov models (Maybeck, 1979) or dynamical systems
(Ghahramani and Roweis, 1999; Ljung, 1999) for time-series modeling,
and meta learning and task generalization (Hausman et al., 2018; Sæ-
mundssonetal.,2018).Althoughtheintroductionoftheselatentvariables

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

276 When Models Meet Data
maymakethemodelstructureandthegenerativeprocesseasier,learning
inlatent-variablemodelsisgenerallyhard,aswewillseein Chapter11.
Since latent-variable models also allow us to define the process that
generatesdatafromparameters,letushavealookatthisgenerativepro-
cess. Denoting data by x, the model parameters by θ and the latent vari-
ablesby z,weobtaintheconditionaldistribution
p(x θ, z) (8.24)
|
thatallowsustogeneratedataforanymodelparametersandlatentvari-
ables.Giventhat z arelatentvariables,weplaceaprior p(z) onthem.
As the models we discussed previously, models with latent variables
can be used for parameter learning and inference within the frameworks
we discussed in Sections 8.3 and 8.4.2. To facilitate learning (e.g., by
means of maximum likelihood estimation or Bayesian inference), we fol-
lowatwo-stepprocedure.First,wecomputethelikelihood p(x θ) ofthe
|
model,whichdoesnotdependonthelatentvariables.Second,weusethis
likelihood for parameter estimation or Bayesian inference, where we use
exactlythesameexpressionsasin Sections8.3and8.4.2,respectively.
Sincethelikelihoodfunction p(x θ) isthepredictivedistributionofthe
|
data given the model parameters, we need to marginalize out the latent
variablessothat
(cid:90)
p(x θ) = p(x θ, z)p(z)dz , (8.25)
| |
where p(x z,θ) is given in (8.24) and p(z) is the prior on the latent
|
Thelikelihoodisa variables.Notethatthelikelihoodmustnotdependonthelatentvariables
functionofthedata z,butitisonlyafunctionofthedata x andthemodelparameters θ.

The likelihood in (8.25) directly allows for parameter estimation via

parameters,butis

maximum likelihood. MAP estimation is also straightforward with an ad-

independentofthe

latentvariables. ditional prior on the model parameters θ as discussed in Section 8.3.2.
Moreover, with the likelihood (8.25) Bayesian inference (Section 8.4.2)
in a latent-variable model works in the usual way: We place a prior p(θ)
on the model parameters and use Bayes’ theorem to obtain a posterior
distribution
p( θ)p(θ)
p(θ )= X| (8.26)
|X p( )
X
overthemodelparametersgivenadataset .Theposteriorin(8.26)can
X
beusedforpredictionswithina Bayesianinferenceframework;see(8.23).
One challenge we have in this latent-variable model is that the like-
lihood p( θ) requires the marginalization of the latent variables ac-
X |
cording to (8.25). Except when we choose a conjugate prior p(z) for
p(x z, θ), the marginalization in (8.25) is not analytically tractable, and
|
we need to resort to approximations (Bishop, 2006; Paquet, 2008; Mur-
phy,2012;Moustakietal.,2015).

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

8.4Probabilistic Modelingand Inference 277
Similar to the parameter posterior (8.26) we can compute a posterior
onthelatentvariablesaccordingto
p( z)p(z) (cid:90)
p(z ) = X | , p( z) = p( z, θ)p(θ)dθ , (8.27)
|X p() X| X|
X
where p(z) is the prior on the latent variables and p( z) requires us to
X |
integrateoutthemodelparameters θ.
Giventhedifficultyofsolvingintegralsanalytically,itisclearthatmar-
ginalizing out both the latent variables and the model parameters at the
same time is not possible in general (Bishop, 2006; Murphy, 2012). A
quantitythatiseasiertocomputeistheposteriordistributiononthelatent
variables,butconditionedonthemodelparameters,i.e.,
p( z, θ)p(z)
p(z , θ) = X | , (8.28)
|X p( θ)
X |
where p(z) is the prior on the latent variables and p( z,θ) is given
X |
in(8.24).
In Chapters 10 and 11, we derive the likelihood functions for PCA and
Gaussian mixture models, respectively. Moreover, we compute the poste-
riordistributions(8.28)onthelatentvariablesforboth PCAand Gaussian
mixturemodels.
Remark. In the following chapters, we may not be drawing such a clear
distinction between latent variables z and uncertain model parameters θ
and call the model parameters “latent” or “hidden” as well because they
areunobserved.In Chapters10and11,whereweusethelatentvariables
z, we will pay attention to the difference as we will have two different
typesofhiddenvariables:modelparameters θ andlatentvariables z.
♦
Wecanexploitthefactthatalltheelementsofaprobabilisticmodelare
random variables to define a unified language for representing them. In
Section8.5,wewillseeaconcisegraphicallanguageforrepresentingthe
structure of probabilistic models. We will use this graphical language to
describetheprobabilisticmodelsinthesubsequentchapters.

8.4.4 Further Reading

Probabilistic models in machine learning (Bishop, 2006; Barber, 2012;
Murphy,2012)provideawayforuserstocaptureuncertaintyaboutdata
andpredictivemodelsinaprincipledfashion.Ghahramani(2015)presents
ashortreviewofprobabilisticmodelsinmachinelearning.Givenaproba-
bilisticmodel,wemaybeluckyenoughtobeabletocomputeparameters
of interest analytically. However, in general, analytic solutions are rare,
and computational methods such as sampling (Gilks et al., 1996; Brooks
et al., 2011) and variational inference (Jordan et al., 1999; Blei et al.,

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

278 When Models Meet Data
2017) are used. Moustaki et al. (2015) and Paquet (2008) provide a good
overview of Bayesian inference in latent-variable models.
In recent years, several programming languages have been proposed
that aim to treat the variables defined in software as random variables
corresponding to probability distributions. The objective is to be able to
write complex functions of probability distributions, while under the hood
the compiler automatically takes care of the rules of Bayesian inference.
probabilistic This rapidly changing field is called probabilistic programming.

8.5 Directed Graphical Models

In this section, we introduce a graphical language for specifying a prob￾
directed graphical abilistic model, called the directed graphical model. It provides a compact
model and succinct way to specify probabilistic models, and allows the reader to
visually parse dependencies between random variables. A graphical model
visually captures the way in which the joint distribution over all random
variables can be decomposed into a product of factors depending only on
a subset of these variables. In Section 8.4, we identified the joint distri￾
bution of a probabilistic model as the key quantity of interest because it
comprises information about the prior, the likelihood, and the posterior.
Directed graphical However, the joint distribution by itself can be quite complicated, and
models are also it does not tell us anything about structural properties of the probabilis￾
known as Bayesian tic model. For example, the joint distribution p(a, b, c) does not tell us

anything about independence relations. This is the point where graphical
models come into play. This section relies on the concepts of independence
and conditional independence, as described in Section 6.4.5.
graphical model In a graphical model, nodes are random variables. In Figure 8.9(a), the
nodes represent the random variables a, b, c. Edges represent probabilistic
relations between variables, e.g., conditional probabilities.
Remark. Not every distribution can be represented in a particular choice of
graphical model. A discussion of this can be found in Bishop (2006). ♦
Probabilistic graphical models have some convenient properties:
They are a simple way to visualize the structure of a probabilistic model.
They can be used to design or motivate new kinds of statistical models.
Inspection of the graph alone gives us insight into properties, e.g., con￾
ditional independence.
Complex computations for inference and learning in statistical models
can be expressed in terms of graphical manipulations.

8.5.1 Graph Semantics

directed graphical Directed graphical models/Bayesian networks are a method for representing
model/Bayesian conditional dependencies in a probabilistic model. They provide a visual

network
Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

8.5Directed Graphical Models 279
descriptionoftheconditionalprobabilities,hence,providingasimplelan-
guage for describing complex interdependence. The modular description Withadditional
alsoentailscomputationalsimplification.Directedlinks(arrows)between assumptions,the

arrowscanbeused

two nodes (random variables) indicate conditional probabilities. For ex-

toindicatecausal

ample, the arrow between a and b in Figure 8.9(a) gives the conditional

relationships(Pearl,

probability p(b a) of b given a. 2009).
|

a b x1 x2 x5Examplesof
directedgraphical
models.

$$
3 4 (a)Fullyconnected. (b)Notfullyconnected.
$$

Directed graphical models can be derived from joint distributions if we
knowsomethingabouttheirfactorization.

**Definition (Example 8):**
Example 8.7

Considerthejointdistribution
p(a,b,c) = p(c a,b)p(b a)p(a) (8.29)
| |
ofthreerandomvariables a,b,c.Thefactorizationofthejointdistribution
in (8.29) tells us something about the relationship between the random
variables:
c dependsdirectlyon a and b.
b dependsdirectlyon a.
a dependsneitheron b noron c.
For the factorization in (8.29), we obtain the directed graphical model in
Figure8.9(a).

Ingeneral,wecanconstructthecorrespondingdirectedgraphicalmodel
fromafactorizedjointdistributionasfollows:
1. Createanodeforallrandomvariables.
2. For each conditional distribution, we add a directed link (arrow) to
the graph from the nodes corresponding to the variables on which the
distributionisconditioned.

The graph layout depends on the choice of factorization of the joint dis- dependsonthe

factorizationofthe

jointdistribution.

We discussed how to get from a known factorization of the joint dis-
tribution to the corresponding directed graphical model. Now, we will do

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

280 When Models Meet Data
exactly the opposite and describe how to extract the joint distribution of
asetofrandomvariablesfromagivengraphicalmodel.

**Definition (Example 8):**
Example 8.8

Looking at the graphical model in Figure 8.9(b), we exploit two proper-
ties:
The joint distribution p(x ,...,x ) we seek is the product of a set of

$$
1 5
$$

conditionals,oneforeachnodeinthegraph.Inthisparticularexample,
wewillneedfiveconditionals.
Each conditional depends only on the parents of the corresponding
nodeinthegraph.Forexample, x willbeconditionedon x .

$$
4 2
$$

These two properties yield the desired factorization of the joint distribu-
tion
p(x ,x ,x ,x ,x ) = p(x )p(x )p(x x )p(x x ,x )p(x x ). (8.30)

$$
1 2 3 4 5 1 5 2 5 3 1 2 4 2
$$

| | |

Ingeneral,thejointdistribution p(x) = p(x ,...,x ) isgivenas

$$
1 K K
$$

(cid:89)
p(x) = p(x Pa ), (8.31)

|

$$
k=1
$$

where Pa means “the parent nodes of x ”. Parent nodes of x are nodes

thathavearrowspointingto x .

We conclude this subsection with a concrete example of the coin-flip
experiment. Consider a Bernoulli experiment (Example 6.8) where the
probabilitythattheoutcome x ofthisexperimentis“heads”is
p(x µ) = Ber(µ) . (8.32)
|
Wenowrepeatthisexperiment N timesandobserveoutcomes x ,...,x

$$
1 N
$$

sothatweobtainthejointdistribution

(cid:89)
p(x ,...,x µ) = p(x µ) . (8.33)

$$
1N n
$$

| |

$$
n=1
$$

The expression on the right-hand side is a product of Bernoulli distribu-
tions on each individual outcome because the experiments are indepen-
dent. Recall from Section 6.4.5 that statistical independence means that
thedistributionfactorizes.Towritethegraphicalmodeldownforthisset-
ting, we make the distinction between unobserved/latent variables and
observedvariables.Graphically,observedvariablesaredenotedbyshaded
nodes so that we obtain the graphical model in Figure 8.10(a). We see
that the single parameter µ is the same for all x , n = 1,...,N as the

outcomes x are identically distributed. A more compact, but equivalent,

graphical model for this setting is given in Figure 8.10(b), where we use

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

8.5Directed Graphical Models 281

µαµβ Graphicalmodels µ forarepeated Bernoulli xx experiment.

x x
1 N n =1,...,N n =1,...,N
(a)Versionwith xn explicit. (b) Version with (c) Hyperparameters α
platenotation. and β onthelatent µ.

the plate notation.Theplate(box)repeatseverythinginside(inthiscase, plate
theobservations x ) N times.Therefore,bothgraphicalmodelsareequiv-

alent, but the plate notation is more compact. Graphical models immedi-
ately allow us to place a hyperprior on µ. A hyperprior is a second layer hyperprior
of prior distributions on the parameters of the first layer of priors. Fig-
ure 8.10(c) places a Beta(α,β) prior on the latent variable µ. If we treat
α and β as deterministic parameters, i.e., not random variables, we omit
thecirclearoundit.

8.5.2 Conditional Independence and d-Separation

Directedgraphicalmodelsallowustofindconditionalindependence(Sec-
tion6.4.5)relationshippropertiesofthejointdistributiononlybylooking
atthegraph.Aconceptcalled d-separation (Pearl,1988)iskeytothis. d-separation
Considerageneraldirectedgraphinwhich , , arearbitrarynonin-
A B C
tersecting sets of nodes (whose union may be smaller than the complete
setofnodesinthegraph).Wewishtoascertainwhetheraparticularcon-
ditional independence statement, “ is conditionally independent of
A B
given ”,denotedby
C
, (8.34)
A ⊥⊥ B|C
is implied by a given directed acyclic graph. To do so, we consider all
possible trails (paths that ignore the direction of the arrows) from any
node in to any nodes in . Any such path is said to be blocked if it
A B
includesanynodesuchthateitherofthefollowingaretrue:

The arrows on the path meet either head to tail or tail to tail at the
node,andthenodeisintheset .
C
The arrows meet head to head at the node, and neither the node nor
anyofitsdescendantsisintheset .
C
If all paths are blocked, then is said to be d-separated from by ,
A BC
andthejointdistributionoverallofthevariablesinthegraphwillsatisfy
.
A ⊥⊥ B|C

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

282 When Models Meet Data

Figure8.12 Three

typesofgraphical
a ba ba b
models:(a)Directed
graphicalmodels
(Bayesian
networks); c c c
(b)Undirected
graphicalmodels (a)Directedgraphicalmodel (b) Undirected graphical (c)Factorgraph
(Markovrandom model
fields);(c)Factor
graphs.

**Definition (Example 8):**
Example 8.9 (Conditional Independence)

Figure8.11 a b c

D-separation
example.
d

Considerthegraphicalmodelin Figure8.11.Visualinspectiongivesus
b da,c (8.35)
⊥⊥ |
a cb (8.36)
⊥⊥ |
b dc (8.37)
⊥(cid:54)⊥ |
a cb,e (8.38)
⊥(cid:54)⊥ |

Directed graphical models allow a compact representation of proba-
bilistic models, and we will see examples of directed graphical models in
Chapters9,10,and11.Therepresentation,alongwiththeconceptofcon-
ditional independence, allows us to factorize the respective probabilistic
modelsintoexpressionsthatareeasiertooptimize.
The graphical representation of the probabilistic model allows us to
visually see the impact of design choices we have made on the structure
of the model. We often need to make high-level assumptions about the
structure of the model. These modeling assumptions (hyperparameters)
affect the prediction performance, but cannot be selected directly using
the approaches we have seen so far. We will discuss different ways to
choosethestructurein Section8.6.

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

8.6Model Selection 283

8.5.3 Further Reading

An introduction to probabilistic graphical models can be found in Bishop
(2006, chapter 8), and an extensive description of the different applica-
tionsandcorrespondingalgorithmicimplicationscanbefoundinthebook
by Kollerand Friedman(2009).Therearethreemaintypesofprobabilistic
graphicalmodels:

directedgraphical

Directedgraphicalmodels (Bayesiannetworks);see Figure8.12(a) model
Undirectedgraphicalmodels (Markovrandomfields);see Figure8.12(b) Bayesiannetwork
Factorgraphs;see Figure8.12(c) undirectedgraphical

Graphical models allow for graph-based algorithms for inference and Markovrandom
learning, e.g., via local message passing. Applications range from rank- field

ing in online games (Herbrich et al., 2007) and computer vision (e.g.,
image segmentation, semantic labeling, image denoising, image restora-
tion (Kittler and Fo¨glein, 1984; Sucar and Gillies, 1994; Shotton et al.,
2006;Szeliskietal.,2008))tocodingtheory(Mc Elieceetal.,1998),solv-
ing linear equation systems (Shental et al., 2008), and iterative Bayesian
stateestimationinsignalprocessing(Bicksonetal.,2007;Deisenrothand
Mohamed,2012).
One topic that is particularly important in real applications that we do
not discuss in this book is the idea of structured prediction (Bakir et al.,
2007; Nowozin et al., 2014), which allows machine learning models to
tackle predictions that are structured, for example sequences, trees, and
graphs. The popularity of neural network models has allowed more flex-
ible probabilistic models to be used, resulting in many useful applica-
tionsofstructuredmodels(Goodfellowetal.,2016,chapter16).Inrecent
years, there has been a renewed interest in graphical models due to their
applications to causal inference (Pearl, 2009; Imbens and Rubin, 2015;
Petersetal.,2017;Rosenbaum,2017).

8.6 Model Selection

Inmachinelearning,weoftenneedtomakehigh-levelmodelingdecisions
that critically influence the performance of the model. The choices we
make (e.g., the functional form of the likelihood) influence the number
and type of free parameters in the model and thereby also the flexibility
and expressivity of the model. More complex models are more flexible in Apolynomial
the sense that they can be used to describe more datasets. For instance, a y = a0+a1x+a2x2
polynomialofdegree 1 (aline y = a + a x)canonlybeusedtodescribe canalsodescribe

$$
0 1 linearfunctionsby
$$

linear relations between inputs x and observations y. A polynomial of

setting a2 =0,i.e.,

degree 2 canadditionallydescribequadraticrelationshipsbetweeninputs itisstrictlymore
andobservations. expressivethana
Onewouldnowthinkthatveryflexiblemodelsaregenerallypreferable first-order

to simple models because they are more expressive. A general problem

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

284 When Models Meet Data

Figure8.13 Nested

Alllabeleddata
cross-validation.We
performtwolevels
of K-fold
Alltrainingdata Testdata
cross-validation.

Totrainmodel Validation

is that at training time we can only use the training set to evaluate the
performance of the model and learn its parameters. However, the per-
formance on the training set is not really what we are interested in. In
Section 8.3, we have seen that maximum likelihood estimation can lead
to overfitting, especially when the training dataset is small. Ideally, our
model(also)workswellonthetestset(whichisnotavailableattraining
time). Therefore, we need some mechanisms for assessing how a model
generalizes to unseen test data. Model selection is concerned with exactly
thisproblem.

8.6.1 Nested Cross-Validation

Wehavealreadyseenanapproach(cross-validationin Section8.2.4)that
can be used for model selection. Recall that cross-validation provides an
estimateofthegeneralizationerrorbyrepeatedlysplittingthedatasetinto
training and validation sets. We can apply this idea one more time, i.e.,
for each split, we can perform another round of cross-validation. This is
nested sometimesreferredtoasnestedcross-validation;see Figure8.13.Theinner
cross-validation level is used to estimate the performance of a particular choice of model
or hyperparameter on a internal validation set. The outer level is used to
estimate generalization performance for the best choice of model chosen
bytheinnerloop.Wecantestdifferentmodelandhyperparameterchoices
in the inner loop. To distinguish the two levels, the set used to estimate
testset thegeneralizationperformanceisoftencalledthe testset andthesetused
validationset for choosing the best model is called the validation set. The inner loop
estimatestheexpectedvalueofthegeneralizationerrorforagivenmodel
(8.39),byapproximatingitusingtheempiricalerroronthevalidationset,
Thestandarderror i.e.,

isdefinedas √σ ,

where Kisthe K E [R( M)] 1 (cid:88)K R( (k) M), (8.39)
numberof V V| ≈K V |

experimentsand σ k=1

isthestandard where R( M) istheempiricalrisk(e.g.,rootmeansquareerror)onthe
deviationoftherisk V|
validationset formodel M.Werepeatthisprocedureforallmodelsand
ofeachexperiment. V
choose the model that performs best. Note that cross-validation not only
gives us the expected generalization error, but we can also obtain high-
order statistics, e.g., the standard error, an estimate of how uncertain the

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

8.6Model Selection 285

| col_0 | col_1 | col_2 | col_3 |
| --- | --- | --- | --- |
|  |  |  |  |


mean estimate is. Once the model is chosen, we can evaluate the final from Mac Kay
performanceonthetestset. (2003).

8.6.2 Bayesian Model Selection

Therearemanyapproachestomodelselection,someofwhicharecovered
in this section. Generally, they all attempt to trade off model complexity
and data fit. We assume that simpler models are less prone to overfitting
thancomplexmodels,andhencetheobjectiveofmodelselectionistofind
thesimplestmodelthatexplainsthedatareasonablywell.Thisconceptis
alsoknownas Occam’srazor. Occam’srazor
Remark. If we treat model selection as a hypothesis testing problem, we
arelookingforthesimplesthypothesisthatisconsistentwiththedata(Mur-
phy,2012).
♦
Onemayconsiderplacingaprioronmodelsthatfavorssimplermodels.
However, it is not necessary to do this: An “automatic Occam’s Razor” is
quantitativelyembodiedintheapplicationof Bayesianprobability(Smith
and Spiegelhalter, 1980; Jefferys and Berger, 1992; Mac Kay, 1992). Fig-
ure 8.14, adapted from Mac Kay (2003), gives us the basic intuition why
complex and very expressive models may turn out to be a less probable
choice for modeling a given dataset . Let us think of the horizontal axis Thesepredictions
D
representing the space of all possible datasets . If we are interested in arequantifiedbya
theposteriorprobability p(M ) ofmodel M Dgiventhedata ,wecan normalized

|D Dprobability
employ Bayes’ theorem. Assuming a uniform prior p(M) over all mod-

distributionon D,

els, Bayes’ theorem rewards models in proportion to how much they pre- i.e.,itneedsto
dicted the data that occurred. This prediction of the data given model integrate/sumto1.
Mi, p( Mi), is called the evidence for Mi. A simple model M1 can only evidence
D|
predict a small number of datasets, which is shown by p( M ); a more

$$
1
$$

D|
powerful model M that has, e.g., more free parameters than M , is able

$$
2 1
$$

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

286 When Models Meet Data
to predict a greater variety of datasets. This means, however, that M

$$
2
$$

does not predict the datasets in region C as well as M . Suppose that

$$
1
$$

equal prior probabilities have been assigned to the two models. Then, if
the dataset falls into region C, the less powerful model M is the more

$$
1
$$

probablemodel.
Earlierinthischapter,wearguedthatmodelsneedtobeabletoexplain
thedata,i.e.,thereshouldbeawaytogeneratedatafromagivenmodel.
Furthermore, if the model has been appropriately learned from the data,
thenweexpectthatthegenerateddatashouldbesimilartotheempirical
data. For this, it is helpful to phrase model selection as a hierarchical
inference problem, which allows us to compute the posterior distribution
overmodels.
Let us consider a finite number of models M = M ,...,M , where

$$
1 K
$$

{ }
Bayesianmodel each model Mk possesses parameters θk. In Bayesian model selection, we
selection place a prior p(M) on the set of models. The corresponding generative
generativeprocess processthatallowsustogeneratedatafromthismodelis

Illustrationofthe M p(M) (8.40)

θ p(θ M ) (8.41)
generativeprocess k∼ | k
in Bayesianmodel p( θ) (8.42)

selection.Weplace D∼ D|
aprior p(M) onthe and illustrated in Figure 8.15. Given a training set , we apply Bayes’
D
setofmodels.For theoremandcomputetheposteriordistributionovermodelsas

eachmodel,thereis

adistribution p(M ) p(M )p( M ). (8.43)

k k k
p(θ |M) onthe |D ∝ D|

corresponding Note that this posterior no longer depends on the model parameters θk
modelparameters, becausetheyhavebeenintegratedoutinthe Bayesiansettingsince

(cid:90)

generatethedata D.

p( M )= p( θ )p(θ M )dθ , (8.44)

D| D| |
M
where p(θ M ) is the prior distribution of the model parameters θ of

kk k

|
model M .Theterm(8.44)isreferredtoasthe modelevidence or marginal

likelihood.Fromtheposteriorin(8.43),wedeterminethe MAPestimate
θ
M∗ = argmax p(M ) . (8.45)

Mk |D
With a uniform prior p(M ) = 1 , which gives every model equal (prior)

D
probability, determining the MAP estimate over models amounts to pick-

ingthemodelthatmaximizesthemodelevidence(8.44).

marginallikelihood

Remark (Likelihoodand Marginal Likelihood). Therearesomeimportant
differences between a likelihood and a marginal likelihood (evidence):
Whilethelikelihoodispronetooverfitting,themarginallikelihoodistyp-
ically not as the model parameters have been marginalized out (i.e., we
no longer have to fit the parameters). Furthermore, the marginal likeli-
hood automatically embodies a trade-off between model complexity and
datafit(Occam’srazor).
♦

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

8.6Model Selection 287

8.6.3 Bayes Factors for Model Comparison

Consider the problem of comparing two probabilistic models M ,M ,

$$
1 2
$$

givenadataset .Ifwecomputetheposteriors p(M ) and p(M ),

$$
1 2
$$

D |D|D
wecancomputetheratiooftheposteriors
p(M ) p(D|M1)p(M1) p(M ) p( M )

$$
1|D = p(D) = 1 D| 1 .
$$ ((8.46))

p(M2 ) p(D|M2)p(M2) p(M2) p( M2)

$$
|D p(D) D|
$$

(cid:124) (cid:123)(cid:122) (cid:125) (cid:124)(cid:123)(cid:122)(cid:125)(cid:124) (cid:123)(cid:122) (cid:125)

posteriorodds priorodds Bayesfactor

The ratio of the posteriors is also called the posterior odds. The first frac- posteriorodds
tion on the right-hand side of (8.46), the prior odds, measures how much priorodds
ourprior(initial)beliefsfavor M over M .Theratioofthemarginallike-

$$
1 2
$$

lihoods (second fraction on the right-hand-side) is called the Bayes factor Bayesfactor
andmeasureshowwellthedata ispredictedby M comparedto M .

$$
1 2
$$

D
Remark. The Jeffreys-Lindley paradox states that the “Bayes factor always Jeffreys-Lindley
favorsthesimplermodelsincetheprobabilityofthedataunderacomplex paradox
model with a diffuse prior will be very small” (Murphy, 2012). Here, a
diffuse prior refers to a prior that does not favor specific models, i.e.,
manymodelsareaprioriplausibleunderthisprior.
♦
Ifwechooseauniformpriorovermodels,theprioroddstermin(8.46)
is 1,i.e.,theposterioroddsistheratioofthemarginallikelihoods(Bayes
factor)
p( M)
D| 1 . (8.47)
p( M)

$$
2
$$

D|
If the Bayes factor is greater than 1, we choose model M , otherwise

$$
1
$$

model M . In a similar way to frequentist statistics, there are guidelines

$$
2
$$

on the size of the ratio that one should consider before ”significance” of
theresult(Jeffreys,1961).
Remark (Computing the Marginal Likelihood). The marginal likelihood
plays an important role in model selection: We need to compute Bayes
factors(8.46)andposteriordistributionsovermodels(8.43).
Unfortunately, computing the marginal likelihood requires us to solve
an integral (8.44). This integration is generally analytically intractable,
and we will have to resort to approximation techniques, e.g., numerical
integration (Stoer and Burlirsch, 2002), stochastic approximations using
Monte Carlo(Murphy,2012),or Bayesian Monte Carlotechniques(O’Hagan,
1991;Rasmussenand Ghahramani,2003).
However,therearespecialcasesinwhichwecansolveit.In Section6.6.1,
wediscussedconjugatemodels.Ifwechooseaconjugateparameterprior
p(θ), we can compute the marginal likelihood in closed form. In Chap-
ter9,wewilldoexactlythisinthecontextoflinearregression.
♦
We have seen a brief introduction to the basic concepts of machine
learning in this chapter. For the rest of this part of the book we will see

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

288 When Models Meet Data
howthethreedifferentflavorsoflearningin Sections8.2,8.3,and8.4are
appliedtothefourpillarsofmachinelearning(regression,dimensionality
reduction,densityestimation,andclassification).

8.6.4 Further Reading

Wementionedatthestartofthesectionthattherearehigh-levelmodeling
choicesthatinfluencetheperformanceofthemodel.Examplesincludethe
following:
Thedegreeofapolynomialinaregressionsetting
Thenumberofcomponentsinamixturemodel
Thenetworkarchitectureofa(deep)neuralnetwork
Thetypeofkernelinasupportvectormachine
Thedimensionalityofthelatentspacein PCA
Thelearningrate(schedule)inanoptimizationalgorithm

models,thenumber Rasmussen and Ghahramani (2001) showed that the automatic Occam’s
ofparametersis razordoesnotnecessarilypenalizethenumberofparametersinamodel,

oftenrelatedtothe

but it is active in terms of the complexity of functions. They also showed

complexityofthe

that the automatic Occam’s razor also holds for Bayesian nonparametric

modelswithmanyparameters,e.g.,Gaussianprocesses.
Ifwefocusonthemaximumlikelihoodestimate,thereexistanumberof
heuristics for model selection that discourage overfitting. They are called
informationcriteria,andwechoosethemodelwiththelargestvalue.The
Akaikeinformation Akaikeinformationcriterion(AIC)(Akaike,1974)

logp(x θ) M (8.48)
| −
corrects for the bias of the maximum likelihood estimator by addition of
apenaltytermtocompensatefortheoverfittingofmorecomplexmodels
withlotsofparameters.Here, M isthenumberofmodelparameters.The
AICestimatestherelativeinformationlostbyagivenmodel.
Bayesian The Bayesianinformationcriterion (BIC)(Schwarz,1978)
information (cid:90)
1
criterion log p(x) = log p(x θ)p(θ)dθ log p(x θ) M log N (8.49)
| ≈ |−2
can be used for exponential family distributions. Here, N is the number
of data points and M is the number of parameters. BIC penalizes model
complexitymoreheavilythan AIC.

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

## 9 Linear Regression

### Content

In the following, we will apply the mathematical concepts from Chap-
ters 2, 5, 6, and 7 to solve linear regression (curve fitting) problems. In
regression,weaimtofindafunction f thatmapsinputs x RD tocorre- regression
spondingfunctionvalues f(x) R.Weassumewearegivenasetoftrain-∈
∈
inginputs x andcorrespondingnoisyobservations y = f(x )+(cid:15),where

n nn

(cid:15) is an i.i.d. random variable that describes measurement/observation
noise and potentially unmodeled processes (which we will not consider
further in this chapter). Throughout this chapter, we assume zero-mean
Gaussian noise. Our task is to find a function that not only models the
training data, but generalizes well to predicting function values at input
locations that are not part of the training data (see Chapter 8). An il-
lustration of such a regression problem is given in Figure 9.1. A typical
regression setting is given in Figure 9.1(a): For some input values x , we

observe (noisy) function values y = f(x )+ (cid:15). The task is to infer the

function f thatgeneratedthedataandgeneralizeswelltofunctionvalues
atnewinputlocations.Apossiblesolutionisgivenin Figure9.1(b),where
wealsoshowthreedistributionscenteredatthefunctionvalues f(x) that
representthenoiseinthedata.
Regression is a fundamental problem in machine learning, and regres-
sion problems appear in a diverse range of research areas and applica-

0.4 0.4 (a)Dataset;
(b)possiblesolution
0.2 0.2
totheregression
problem.
y 0.0 y 0.0
0.2 0.2
− −
0.4 0.4
− −
4 2 0 2 4 4 2 0 2 4
− − x − − x
(a)Regressionproblem:observednoisyfunc- (b) Regression solution: possible function
tionvaluesfromwhichwewishtoinferthe that could have generated the data (blue)
underlyingfunctionthatgeneratedthedata. withindicationofthemeasurementnoiseof
the function value at the corresponding in-
puts(orangedistributions).

289
Thismaterialwillbepublishedby Cambridge University Pressas Mathematicsfor Machine Learn-
ing by Marc Peter Deisenroth,A.Aldo Faisal,and Cheng Soon Ong.Thispre-publicationversionis
freetoviewanddownloadforpersonaluseonly.Notforre-distribution,re-saleoruseinderiva-
tiveworks. (cid:13)c by M.P.Deisenroth,A.A.Faisal,and C.S.Ong,2019. https://mml-book.com.

290 Linear Regression
tions, including time-series analysis (e.g., system identification), control
and robotics (e.g., reinforcement learning, forward/inverse model learn￾
ing), optimization (e.g., line searches, global optimization), and deep￾
learning applications (e.g., computer games, speech-to-text translation,
image recognition, automatic video annotation). Regression is also a key
ingredient of classification algorithms. Finding a regression function re￾
quires solving a variety of problems, including the following:

Choice of the model (type) and the parametrization of the regres￾

Normally, the type sion function. Given a dataset, what function classes (e.g., polynomi￾
ofnoise could also als) are good candidates for modeling the data, and what particular
be a“modelchoice”, parametrization (e.g., degree of the polynomial) should we choose?

but we fix the noise

to be Gaussian in Model selection, as discussed in Section 8.6, allows us to compare var￾
this chapter. ious models to find the simplest model that explains the training data
reasonably well.

Finding good parameters. Having chosen a model of the regression

function, how do we find good model parameters? Here, we will need to
look at different loss/objective functions (they determine what a “good”
fit is) and optimization algorithms that allow us to minimize this loss.

Overfitting and model selection. Overfitting is a problem when the

regression function fits the training data “too well” but does not gen￾
eralize to unseen test data. Overfitting typically occurs if the underly￾
ing model (or its parametrization) is overly flexible and expressive; see
Section 8.6. We will look at the underlying reasons and discuss ways to
mitigate the effect of overfitting in the context of linear regression.

Relationship between loss functions and parameter priors. Loss func￾

tions (optimization objectives) are often motivated and induced by prob￾
abilistic models. We will look at the connection between loss functions
and the underlying prior assumptions that induce these losses.

Uncertainty modeling. In any practical setting, we have access to only

a finite, potentially large, amount of (training) data for selecting the
model class and the corresponding parameters. Given that this finite
amount of training data does not cover all possible scenarios, we may
want to describe the remaining parameter uncertainty to obtain a mea￾
sure of confidence of the model’s prediction at test time; the smaller the
training set, the more important uncertainty modeling. Consistent mod￾
eling of uncertainty equips model predictions with confidence bounds.
In the following, we will be using the mathematical tools from Chap￾
ters 3, 5, 6 and 7 to solve linear regression problems. We will discuss
maximum likelihood and maximum a posteriori (MAP) estimation to find
optimal model parameters. Using these parameter estimates, we will have
a brief look at generalization errors and overfitting. Toward the end of
this chapter, we will discuss Bayesian linear regression, which allows us to
reason about model parameters at a higher level, thereby removing some
of the problems encountered in maximum likelihood and MAP estimation.

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

9.1Problem Formulation 291

9.1 Problem Formulation

Because of the presence of observation noise, we will adopt a probabilis-
tic approach and explicitly model the noise using a likelihood function.
More specifically, throughout this chapter, we consider a regression prob-
lemwiththelikelihoodfunction
p(y x) = (cid:0)y f(x), σ2(cid:1) . (9.1)
| N |
Here, x RD are inputs and y R are noisy function values (targets).
∈ ∈
With(9.1),thefunctionalrelationshipbetween x and y isgivenas
y = f(x)+ (cid:15), (9.2)
(cid:0) (cid:1)
where (cid:15) 0, σ2 is independent, identically distributed (i.i.d.) Gaus-
∼ N
sian measurement noise with mean 0 and variance σ2. Our objective is
to find a function that is close (similar) to the unknown function f that
generatedthedataandthatgeneralizeswell.
In this chapter, we focus on parametric models, i.e., we choose a para-
metrizedfunctionandfindparameters θ that“workwell”formodelingthe
data. For the time being, we assume that the noise variance σ2 is known
and focus on learning the model parameters θ. In linear regression, we
consider the special case that the parameters θ appear linearly in our
model.Anexampleoflinearregressionisgivenby
p(y x, θ) = (cid:0)y x(cid:62)θ, σ2(cid:1) (9.3)
| N|
y = x(cid:62)θ + (cid:15), (cid:15) (cid:0)0, σ2(cid:1) , (9.4)
⇐⇒ ∼N
where θ RD are the parameters we seek. The class of functions de-
∈
scribed by (9.4) are straight lines that pass through the origin. In (9.4),
wechoseaparametrization f(x) = x(cid:62)θ. ADiracdelta(delta
The likelihood in (9.3) is the probability density function of y evalu- function)iszero
ated at x(cid:62)θ. Note that the only source of uncertainty originates from the everywhereexcept

atasinglepoint,

observation noise (as x and θ are assumed known in (9.3)). Without ob-

anditsintegralis 1.

servation noise, the relationship between x and y would be deterministic Itcanbeconsidered
and(9.3)wouldbea Diracdelta. a Gaussianinthe

limitof σ2 → 0.
likelihood

**Definition (Example 9):**
Example 9.1

For x,θ R the linear regression model in (9.4) describes straight lines
∈
(linear functions), and the parameter θ is the slope of the line. Fig-
ure9.2(a)showssomeexamplefunctionsfordifferentvaluesof θ.

Linearregression

The linear regression model in (9.3)–(9.4) is not only linear in the pa- referstomodelsthat
rameters, but also linear in the inputs x. Figure 9.2(a) shows examples arelinearinthe

of such functions. We will see later that y = φ(cid:62)(x)θ for nonlinear trans-
formations φ isalsoalinearregressionmodelbecause“linearregression”

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

292 Linear Regression

Figure9.2Linear 20

regressionexample. 10 10

(a)Example

functionsthatfall

intothiscategory; 10 10
20 − −
(b)trainingset; − 10 0 10 10 5 0 5 10 10 5 0 5 10
− x − − x − − x

(c)maximum
likelihoodestimate. (a)Examplefunctions(straight (b)Trainingset. (c)Maximumlikelihoodesti-
lines)thatcanbedescribedus- mate.
ingthelinearmodelin(9.4).

refers to models that are “linear in the parameters”, i.e., models that de-
scribe a function by a linear combination of input features. Here, a “fea-
ture”isarepresentation φ(x) oftheinputs x.
In the following, we will discuss in more detail how to find good pa-
rameters θ and how to evaluate whether a parameter set “works well”.
Forthetimebeing,weassumethatthenoisevariance σ2 isknown.

9.2 Parameter Estimation

Consider the linear regression setting (9.4) and assume we are given a
trainingset training set := (x1,y1),...,(x N,y N) consisting of N inputs xn
D{ } ∈

Figure9.3 RD and corresponding observations/targets yn R, n = 1,...,N. The

∈
Probabilistic corresponding graphical model is given in Figure 9.3. Note that y and y

graphicalmodelfor are conditionally independent given their respective inputs x , x so that

i j
linearregression.

thelikelihoodfactorizesaccordingto

Observedrandom
variablesare

p( , θ) = p(y ,...,y x ,..., x , θ) (9.5a)

$$
shaded, 1 N_{1} N
$$

Y|X |

deterministic/ N N

knownvaluesare = (cid:89) p(y x , θ) = (cid:89) (cid:0)y x(cid:62)θ, σ2(cid:1) , (9.5b)

withoutcircles. n| n N n| n
n=1 n=1

θ
where we defined := x ,...,x and := y ,...,y as the sets

$$
1 N 1 N
$$

σ X{ } Y{ }
of training inputs and corresponding targets, respectively. The likelihood
xn yn and the factors p(yn |xn,θ) are Gaussian due to the noise distribution;
see(9.3).
n =1,...,N In the following, we will discuss how to find optimal parameters θ∗
RD for the linear regression model (9.4). Once the parameters θ∗ are∈
found, we can predict function values by using this parameter estimate
in (9.4) so that at an arbitrary test input x the distribution of the corre-

spondingtargety is

p(y x , θ∗) = (cid:0)y x(cid:62)θ∗, σ2(cid:1) . (9.6)

∗| ∗ N ∗| ∗

In the following, we will have a look at parameter estimation by maxi-
mizing the likelihood, a topic that we already covered to some degree in
Section8.3.

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

9.2Parameter Estimation 293

9.2.1 Maximum Likelihood Estimation

Awidelyusedapproachtofindingthedesiredparameters θ ML is maximum maximumlikelihood
likelihood estimation, where we find parameters θ that maximize the estimation

likelihood (9.5b). Intuitively, maximizing the likelihood means maximiz- Maximizingthe
ingthepredictivedistributionofthetrainingdatagiventhemodelparam- likelihoodmeans

eters.Weobtainthemaximumlikelihoodparametersas

θ = argmax p( , θ) . (9.7) distributionofthe

θ Y|X (training)data

Remark. Thelikelihood p(y x, θ) isnotaprobabilitydistributionin θ:It parameters.
|
is simply a function of the parameters θ but does not integrate to 1 (i.e., Thelikelihoodisnot
it is unnormalized), and may not even be integrable with respect to θ. aprobability
However, the likelihood in (9.7) is a normalized probability distribution distributioninthe

in y.
♦
To find the desired parameters θ that maximize the likelihood, we

typically perform gradient ascent (or gradient descent on the negative
likelihood). In the case of linear regression we consider here, however, Sincethelogarithm
a closed-form solution exists, which makes iterative gradient descent un- isa(strictly)

necessary. In practice, instead of maximizing the likelihood directly, we

increasingfunction,

apply the log-transformation to the likelihood function and minimize the

theoptimumofa
negativelog-likelihood. function f is
identicaltothe

Remark (Log-Transformation). Since the likelihood (9.5b) is a product of

optimumof log f.

N Gaussiandistributions,thelog-transformationisusefulsince(a)itdoes
notsufferfromnumericalunderflow,and(b)thedifferentiationruleswill
turn out simpler. More specifically, numerical underflow will be a prob-
lem when we multiply N probabilities, where N is the number of data
points, since we cannot represent very small numbers, such as 10−256.
Furthermore, the log-transform will turn the product into a sum of log-
probabilities such that the corresponding gradient is a sum of individual
gradients, instead of a repeated application of the product rule (5.46) to
computethegradientofaproductof N terms.
♦
To find the optimal parameters θ of our linear regression problem,

weminimizethenegativelog-likelihood

(cid:89) (cid:88)
log p( , θ) = log p(y x , θ) = log p(y x , θ) , (9.8)

− Y|X − | − |

$$
n=1 n=1
$$

where we exploited that the likelihood (9.5b) factorizes over the number
ofdatapointsduetoourindependenceassumptiononthetrainingset.
In the linear regression model (9.4), the likelihood is Gaussian (due to
the Gaussianadditivenoiseterm),suchthatwearriveat
1
log p(y x , θ) = (y x(cid:62)θ)2 + const , (9.9)
n | n −2σ2 n − n
wheretheconstantincludesalltermsindependentof θ.Using(9.9)inthe

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

294 Linear Regression
negativelog-likelihood(9.8),weobtain(ignoringtheconstantterms)

1 (cid:88)
(θ) := (y x(cid:62)θ)2 (9.10a)

$$
L 2\sigma_{2} n− n n=1
$$

1 1
= (y Xθ)(cid:62)(y Xθ) = y Xθ 2, (9.10b)
2σ2 − − 2σ2(cid:107) − (cid:107)
Thenegative where we define the design matrix X := [x1,...,x N](cid:62) RN×D as the
log-likelihood collectionoftraininginputsand y := [y ,...,y ](cid:62) RN ∈asavectorthat

$$
1 N
$$

functionisalso collectsalltrainingtargets.Notethatthenthrowinthedesignmatrix∈ X

called errorfunction.

correspondstothetraininginputx .In(9.10b),weusedthefactthatthe

designmatrix n

sumofsquarederrorsbetweentheobservationsy andthecorresponding

Thesquarederroris n

modelprediction x(cid:62)θ equalsthesquareddistancebetween y and Xθ.

oftenusedasa n

measureofdistance. With(9.10b),wehavenowaconcreteformofthenegativelog-likelihood
Recallfrom functionweneedtooptimize.Weimmediatelyseethat(9.10b)isquadratic

in θ. This means that we can find a unique global solution θ for mini-

(cid:107)x(cid:107)2 = x(cid:62)x ifwe ML

mizing the negative log-likelihood . We can find the global optimum by
choosethedot L
productastheinner computingthegradientof ,settingitto 0 andsolvingfor θ.
L
product. Using the results from Chapter 5, we compute the gradient of with
L
respecttotheparametersas
(cid:18) (cid:19)
d d 1
L = (y Xθ)(cid:62)(y Xθ) (9.11a)
dθ dθ 2σ2 − −
1 d (cid:16) (cid:17)
= y(cid:62)y 2y(cid:62)Xθ + θ(cid:62)X(cid:62)Xθ (9.11b)
2σ2 dθ −
1
= ( y(cid:62)X + θ(cid:62)X(cid:62)X) R1×D . (9.11c)
σ2 − ∈
The maximum likelihood estimator θ solves d L = 0(cid:62) (necessary opti-

$$
ML d\theta
$$

Ignoringthe malitycondition)andweobtain

duplicatedata d L = 0(cid:62) (9.11c) θ(cid:62) X(cid:62)X = y(cid:62)X (9.12a)

points,rk(X)=D dθ ⇐⇒ ML
if N (cid:62) D,i.e.,we

θ(cid:62) = y(cid:62)X(X(cid:62)X)−1 (9.12b)
donothavemore ⇐⇒ML
parametersthan θ = (X(cid:62)X)−1X(cid:62)y . (9.12c)

datapoints. ⇐⇒
Wecouldright-multiplythefirstequationby (X(cid:62)X)−1 because X(cid:62)X is
positivedefiniteif rk(X) = D,where rk(X) denotestherankof X.
Remark. Settingthegradientto 0(cid:62) isanecessaryandsufficientcondition,
and we obtain a global minimum since the Hessian 2 (θ) = X(cid:62)X

RD×D ispositivedefinite. ∇θ L ∈

♦
Remark. Themaximumlikelihoodsolutionin(9.12c)requiresustosolve
a system of linear equations of the form Aθ = b with A = (X(cid:62)X) and
b = X(cid:62)y.
♦

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

9.2Parameter Estimation 295

**Definition (Example 9):**
Example 9.2 (Fitting Lines)

Letushavealookat Figure9.2,whereweaimtofitastraightline f(x) =
θx,where θ isanunknownslope,toadatasetusingmaximumlikelihood
estimation. Examples of functions in this model class (straight lines) are
shown in Figure 9.2(a). For the dataset shown in Figure 9.2(b), we find
the maximum likelihood estimate of the slope parameter θ using (9.12c)
andobtainthemaximumlikelihoodlinearfunctionin Figure9.2(c).

Maximum Likelihood Estimation with Features
So far, we considered the linear regression setting described in (9.4),
which allowed us to fit straight lines to data using maximum likelihood
estimation. However, straight lines are not sufficiently expressive when it Linearregression
comestofittingmoreinterestingdata.Fortunately,linearregressionoffers refersto“linear-in-

the-parameters”

usawaytofitnonlinearfunctionswithinthelinearregressionframework:

regressionmodels,

Since “linear regression” only refers to “linear in the parameters”, we can

buttheinputscan

perform an arbitrary nonlinear transformation φ(x) of the inputs x and undergoany
then linearly combine the components of this transformation. The corre- nonlinear
spondinglinearregressionmodelis transformation.
p(y x, θ) = (cid:0)y φ(cid:62)(x)θ, σ2(cid:1)
| N|

K−1 (9.13)

(cid:88)
y = φ(cid:62)(x)θ + (cid:15) = θ φ (x)+ (cid:15),

$$
k=0
$$

where φ : RD RK is a (nonlinear) transformation of the inputs x and
→
φk : RD R is the kth component of the feature vector φ. Note that the featurevector
→
modelparameters θ stillappearonlylinearly.

**Definition (Example 9):**
Example 9.3 (Polynomial Regression)

Weareconcernedwitharegressionproblem y = φ(cid:62)(x)θ+(cid:15),where x R
and θ RK.Atransformationthatisoftenusedinthiscontextis ∈
∈
 
1
 
φ0(x)  x 
 
 φ1(x)   x2 
φ(x) =  ...  =  x3  ∈ RK . (9.14)
 .. 
φ K−1(x)  . 

x K−1

This means that we “lift” the original one-dimensional input space into
a K-dimensional feature space consisting of all monomials xk for k =
0,...,K 1. With these features, we can model polynomials of degree
(cid:54) K 1 withintheframeworkoflinearregression:Apolynomialofdegree−
−

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

296 Linear Regression

K 1is
−

$$
K−1
$$

(cid:88)
f(x) = θ xk = φ(cid:62)(x)θ , (9.15)

$$
k k=0
$$

where φ is defined in (9.14) and θ = [θ ,...,θ ](cid:62) RK contains the

$$
0 K−1
$$

∈
(linear)parameters θ .

Letusnowhavealookatmaximumlikelihoodestimationoftheparam-
eters θ inthe linearregression model(9.13). Weconsidertraining inputs
featurematrix xn RD andtargets yn R, n = 1,...,N,anddefinethe featurematrix
∈ ∈
designmatrix (designmatrix)as
 
Φ :=  φ(cid:62)(...x1)  =  φφ00((...xx12)) ······ φφ KK−−11...((xx12))  ∈ RN×K , (9.16)
φ(cid:62)(x )
N φ (x ) φ (x )

$$
0 N K−1 N
$$

···
where Φ = φ (x ) and φ : RD R.

ij j i j

**Definition (Example 9):**
Example 9.4 (Feature Matrix for Second-order Polynomials)

For a second-order polynomial and N training points x R,n =

∈
1,...,N,thefeaturematrixis
1 x x2

$$
1 1
$$

Φ = 1. x.2 x.22  . (9.17)
. . .
. . .
1 x x2

Withthefeaturematrix Φ definedin(9.16),thenegativelog-likelihood
forthelinearregressionmodel(9.13)canbewrittenas
1
log p( , θ) = (y Φθ)(cid:62)(y Φθ)+ const . (9.18)
− Y|X 2σ2 − −
Comparing(9.18)withthenegativelog-likelihoodin(9.10b)forthe“fea-
ture-free” model, we immediately see we just need to replace X with Φ.
Sinceboth X and Φ areindependentoftheparameters θ thatwewishto
maximumlikelihood optimize,wearriveimmediatelyatthemaximumlikelihoodestimate

θ = (Φ(cid:62)Φ)−1Φ(cid:62)y (9.19)

forthelinearregressionproblemwithnonlinearfeaturesdefinedin(9.13).
Remark. When we were working without features, we required X(cid:62)X to
be invertible, which is the case when rk(X) = D, i.e., the columns of X

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

9.2Parameter Estimation 297
are linearly independent. In (9.19), we therefore require Φ(cid:62)Φ RK×K
∈
tobeinvertible.Thisisthecaseifandonlyif rk(Φ) = K.
♦

**Definition (Example 9):**
Example 9.5 (Maximum Likelihood Polynomial Fit)

Polynomial
4 4 Trainingdata
MLE regression:
2 2 (a)dataset
consistingof
y 0 y 0 (xn,yn) pairs,
n =1,...,10;
2 2
− − (b)maximum
4 4 likelihood
− −
polynomialof
4 2 0 2 4 4 2 0 2 4
− − x − − x degree4.
(a)Regressiondataset. (b)Polynomialofdegree4determinedbymax-
imumlikelihoodestimation.

Consider the dataset in Figure 9.4(a). The dataset consists of N = 10
pairs (x ,y ),where x [ 5,5] and y = sin(x /5)+cos(x )+(cid:15),

nn nnnn

(cid:0) (cid:1) ∼U− −
where (cid:15) 0, 0.22 .
∼ N
We fit a polynomial of degree 4 using maximum likelihood estimation,
i.e.,parametersθ aregivenin(9.19).Themaximumlikelihoodestimate

yields function values φ(cid:62)(x )θ at any test location x . The result is

∗ML ∗

shownin Figure9.4(b).

Estimating the Noise Variance
Thus far, we assumed that the noise variance σ2 is known. However, we
canalsousetheprincipleofmaximumlikelihoodestimationtoobtainthe
maximum likelihood estimator σ2 for the noise variance. To do this, we

follow the standard procedure: We write down the log-likelihood, com-
pute its derivative with respect to σ2 > 0, set it to 0, and solve. The
log-likelihoodisgivenby

log p( , θ,σ2) = (cid:88) log (cid:0)y φ(cid:62)(x )θ, σ2(cid:1) (9.20a)

Y|X N|

$$
n=1
$$

N(cid:18) (cid:19)
(cid:88)1 1 1
= log(2π) log σ2 (y φ(cid:62)(x )θ)2 (9.20b)
−2 − 2 − 2σ2 n − n

$$
n=1
$$

N 1(cid:88)N
= log σ2 (y φ(cid:62)(x )θ)2 + const . (9.20c)
− 2 − 2σ2 n − n

$$
n=1
$$

(cid:124) (cid:123)(cid:122) (cid:125)

$$
=:s
$$

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

298 Linear Regression
Thepartialderivativeofthelog-likelihoodwithrespectto σ2 isthen
∂ log p( , θ,σ2) N 1
Y|X = + s=0 (9.21a)
∂σ2 −2σ2 2σ4
N s
= (9.21b)
⇐⇒ 2σ2 2σ4
sothatweidentify
s 1(cid:88)N
σ2 = = (y φ(cid:62)(x )θ)2. (9.22)
ML N N n− n

$$
n=1
$$

Therefore, the maximum likelihood estimate of the noise variance is the
empirical mean of the squared distances between the noise-free function
values φ(cid:62)(x )θ and the corresponding noisy observations y at input lo-

cations x .

9.2.2 Overfitting in Linear Regression

We just discussed how to use maximum likelihood estimation to fit lin-
ear models (e.g., polynomials) to data. We can evaluate the quality of
the model by computing the error/loss incurred. One way of doing this
is to compute the negative log-likelihood (9.10b), which we minimized
to determine the maximum likelihood estimator. Alternatively, given that
the noise parameter σ2 is not a free model parameter, we can ignore the
scaling by 1/σ2, so that we end up with a squared-error-loss function
rootmeansquare y Φθ 2.Insteadofusingthissquaredloss,weoftenusetherootmean
(cid:107) − (cid:107)
error squareerror (RMSE)

(cid:118)
(cid:114) (cid:117)N
1 y Φθ 2 = (cid:117)(cid:116) 1 (cid:88)(y φ(cid:62)(x )θ)2 , (9.23)
N(cid:107) − (cid:107) N n− n

$$
n=1
$$

which (a) allows us to compare errors of datasets with different sizes
The RMSEis and (b) has the same scale and the same units as the observed func-
normalized. tion values y . For example, if we fit a model that maps post-codes (x

is given in latitude, longitude) to house prices (y-values are EUR) then
the RMSE is also measured in EUR, whereas the squared error is given
Thenegative in EUR2. If we choose to include the factor σ2 from the original negative
log-likelihoodis log-likelihood (9.10b), then we end up with a unitless objective, i.e., in
unitless. theprecedingexample,ourobjectivewouldnolongerbein EURor EUR2.
For model selection (see Section 8.6), we can use the RMSE (or the
negativelog-likelihood)todeterminethebestdegreeofthepolynomialby
findingthepolynomialdegree M thatminimizestheobjective.Giventhat
the polynomial degree is a natural number, we can perform a brute-force
search and enumerate all (reasonable) values of M. For a training set of
size N it is sufficient to test 0 (cid:54) M (cid:54) N 1. For M < N, the maximum
−
likelihood estimator is unique. For M (cid:62) N, we have more parameters

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

9.2Parameter Estimation 299

| Trainingdata
MLE |
| --- |
|  |


4 Trainingdata4 Trainingdata4 Trainingdata
MLE MLE MLEMaximum
2 2 2 likelihoodfitsfor

y0 y0 y0 differentpolynomial

−2 −2 −2 degrees M.
4 4 4
− − −
4 2 0 2 4 4 2 0 2 4 4 2 0 2 4
− − x − − x − − x

(a) M =0 (b) M =1 (c) M =3

| col_0 | Trainingdata
MLE |
| --- | --- |
|  |  |


4 Trainingdata4 Trainingdata4 Trainingdata
MLE MLE MLE
2 2 2

2 2 2
− − −
4 4 4
− − −
4 2 0 2 4 4 2 0 2 4 4 2 0 2 4
− − x − − x − − x

(d) M =4 (e) M =6 (f) M =9

thandatapoints,andwouldneedtosolveanunderdeterminedsystemof
linear equations (Φ(cid:62)Φ in (9.19) would also no longer be invertible) so
thatthereareinfinitelymanypossiblemaximumlikelihoodestimators.
Figure9.5showsanumberofpolynomialfitsdeterminedbymaximum
likelihood for the dataset from Figure 9.4(a) with N = 10 observations.
We notice that polynomials of low degree (e.g., constants (M = 0) or
linear (M = 1)) fit the data poorly and, hence, are poor representations
of the true underlying function. For degrees M = 3,...,5, the fits look
plausibleandsmoothlyinterpolatethedata.Whenwegotohigher-degree Thecaseof
polynomials, we notice that they fit the data better and better. In the ex- M = N − 1 is
tremecaseof M = N 1 = 9,thefunctionwillpassthrougheverysingle extremeinthesense
− thatotherwisethe
data point. However, these high-degree polynomials oscillate wildly and

are a poor representation of the underlying function that generated the corresponding
data,suchthatwesufferfromoverfitting. systemoflinear
Remember that the goal is to achieve good generalization by making equationswouldbe

non-trivial,andwe

accurate predictions for new (unseen) data. We obtain some quantita-

tiveinsightintothedependenceofthegeneralizationperformanceonthe infinitelymany
polynomialofdegree M byconsideringaseparatetestsetcomprising 200 optimalsolutionsto
data points generated using exactly the same procedure used to generate thelinearregression

thetrainingset.Astestinputs,wechosealineargridof 200 pointsinthe

intervalof [ 5, 5].Foreachchoiceof M,weevaluatethe RMSE(9.23)for
− Notethatthenoise
boththetrainingdataandthetestdata.

variance σ2 > 0.

Looking now at the test error, which is a qualitive measure of the gen-
eralizationpropertiesofthecorrespondingpolynomial,wenoticethatini-
tially the test error decreases; see Figure 9.6 (orange). For fourth-order
polynomials,thetesterrorisrelativelylowandstaysrelativelyconstantup
todegree 5.However,fromdegree 6 onwardthetesterrorincreasessignif-
icantly, and high-order polynomials have very bad generalization proper-
ties.Inthisparticularexample,thisalsoisevidentfromthecorresponding

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

300 Linear Regression

Figure9.6Training 10

andtesterror. Trainingerror
8 Testerror
6

2
0
0 2 4 6 8 10
Degreeofpolynomial

trainingerror maximum likelihood fits in Figure 9.5. Note that the training error (blue
curvein Figure9.6)neverincreaseswhenthedegreeofthepolynomialin-
creases.Inourexample,thebestgeneralization(thepointofthesmallest
testerror testerror)isobtainedforapolynomialofdegree M = 4.

9.2.3 Maximum A Posteriori Estimation

We just saw that maximum likelihood estimation is prone to overfitting.
We often observe that the magnitude of the parameter values becomes
relativelylargeifwerunintooverfitting(Bishop,2006).
To mitigate the effect of huge parameter values, we can place a prior
distribution p(θ) on the parameters. The prior distribution explicitly en-
codeswhatparametervaluesareplausible(beforehavingseenanydata).
(cid:0) (cid:1)
For example, a Gaussian prior p(θ) = 0, 1 on a single parameter
N
θ encodes that parameter values are expected lie in the interval [ 2,2]
−
(two standard deviations around the mean value). Once a dataset ,
X Y
isavailable,insteadofmaximizingthelikelihoodweseekparametersthat
maximize the posterior distribution p(θ , ). This procedure is called
|X Y
maximuma maximumaposteriori (MAP)estimation.
posteriori The posterior over the parameters θ, given the training data , , is
X Y
MAP obtainedbyapplying Bayes’theorem(Section6.3)as
p( , θ)p(θ)
p(θ , )= Y|X . (9.24)
|XY p( )
Y|X
Since the posterior explicitly depends on the parameter prior p(θ), the
priorwillhaveaneffectontheparametervectorwefindasthemaximizer
of the posterior. We will see this more explicitly in the following. The
parameter vector θ that maximizes the posterior (9.24) is the MAP

estimate.
To find the MAP estimate, we follow steps that are similar in flavor
to maximum likelihood estimation. We start with the log-transform and
computethelog-posterioras
log p(θ , ) = log p( , θ)+log p(θ)+ const , (9.25)
|XY Y|X

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

9.2Parameter Estimation 301
wheretheconstantcomprisesthetermsthatareindependentof θ.Wesee
thatthelog-posteriorin(9.25)isthesumofthelog-likelihood p( , θ)
Y|X
andthelog-prior log p(θ) sothatthe MAPestimatewillbea“compromise”
between the prior (our suggestion for plausible parameter values before
observingdata)andthedata-dependentlikelihood.
Tofindthe MAPestimateθ ,weminimizethenegativelog-posterior

distributionwithrespectto θ,i.e.,wesolve
θ argmin logp( ,θ) logp(θ) . (9.26)

∈ θ{− Y|X − }
Thegradientofthenegativelog-posteriorwithrespectto θ is
dlog p(θ , ) dlog p( , θ) dlog p(θ)
|XY= Y|X , (9.27)
− dθ − dθ − dθ
where we identify the first term on the right-hand side as the gradient of
thenegativelog-likelihoodfrom(9.11c).
(cid:0) (cid:1)
Witha(conjugate)Gaussianprior p(θ) = 0, b2I ontheparameters
N
θ, the negative log-posterior for the linear regression setting (9.13), we
obtainthenegativelogposterior
1 1
log p(θ , ) = (y Φθ)(cid:62)(y Φθ)+ θ(cid:62)θ + const . (9.28)
− |XY 2σ2 − − 2b2
Here,thefirsttermcorrespondstothecontributionfromthelog-likelihood,
andthesecondtermoriginatesfromthelog-prior.Thegradientofthelog-
posteriorwithrespecttotheparameters θ isthen
dlogp(θ , ) 1 1
|X Y = (θ(cid:62)Φ(cid:62)Φ y(cid:62)Φ)+ θ(cid:62) . (9.29)
− dθ σ2 − b2
We will find the MAP estimate θ by setting this gradient to 0(cid:62) and

solvingforθ .Weobtain

1 1
(θ(cid:62)Φ(cid:62)Φ y(cid:62)Φ)+ θ(cid:62) = 0(cid:62) (9.30a)
σ2 − b2
(cid:18) (cid:19)
1 1 1
θ(cid:62) Φ(cid:62)Φ + I y(cid:62)Φ = 0(cid:62) (9.30b)
⇐⇒ σ2 b2 −σ2
(cid:18) σ2 (cid:19)
θ(cid:62) Φ(cid:62)Φ + I = y(cid:62)Φ (9.30c)
⇐⇒ b2

$$
(cid:18) \sigma_{2} (cid:19)−1
$$

θ(cid:62) = y(cid:62)Φ Φ(cid:62)Φ + I (9.30d)
⇐⇒ b2

sothatthe MAPestimateis(bytransposingbothsidesofthelastequality) Φ(cid:62)Φ issymmetric,
positivesemi
(cid:18) σ2 (cid:19)−1

θ = Φ(cid:62)Φ+ I Φ(cid:62)y. (9.31) definite.The
MAPb2 additionalterm

in(9.31)isstrictly

Comparing the MAP estimate in (9.31) with the maximum likelihood es- positivedefiniteso
timate in (9.19), we see that the only difference between both solutions thattheinverse
is the additional term σ2I in the inverse matrix. This term ensures that exists.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

302 Linear Regression
Φ(cid:62)Φ + σ2I is symmetric and strictly positive definite (i.e., its inverse

exists and the MAP estimate is the unique solution of a system of linear
equations).Moreover,itreflectstheimpactoftheregularizer.

**Definition (Example 9):**
Example 9.6 (MAP Estimation for Polynomial Regression)

Inthepolynomialregressionexamplefrom Section9.2.1,weplacea Gaus-
(cid:0) (cid:1)
sian prior p(θ) = 0, I on the parameters θ and determine the MAP
N
estimatesaccordingto(9.31).In Figure9.7,weshowboththemaximum
likelihood and the MAP estimates for polynomials of degree 6 (left) and
degree 8 (right). The prior (regularizer) does not play a significant role
for the low-degree polynomial, but keeps the function relatively smooth
for higher-degree polynomials. Although the MAP estimate can push the
boundaries of overfitting, it is not a general solution to this problem, so
weneedamoreprincipledapproachtotackleoverfitting.

Polynomial
4 4 Trainingdata
regression: MLE
maximumlikelihood2 2 MAP
and MAPestimates.

(a)Polynomialsof y0 y0

degree 6;
2Trainingdata 2
(b)polynomialsof− −
MLE
degree 8.
4MAP 4
− −
4 2 0 2 4 4 2 0 2 4
− − x − − x
(a)Polynomialsofdegree 6. (b)Polynomialsofdegree 8.

9.2.4 MAP Estimation as Regularization

Instead of placing a prior distribution on the parameters θ, it is also pos-
sible to mitigate the effect of overfitting by penalizing the amplitude of
regularization the parameter by means of regularization. In regularized least squares, we
regularizedleast considerthelossfunction

y Φθ 2 +λ θ 2 , (9.32)
(cid:107) − (cid:107) (cid:107) (cid:107)2
which we minimize with respect to θ (see Section 8.2.3). Here, the first
data-fitterm term is a data-fit term (also called misfit term), which is proportional to
misfitterm the negative log-likelihood; see (9.10b). The second term is called the
regularizer regularizer, and the regularization parameter λ (cid:62) 0 controls the “strict-
regularization ness”oftheregularization.

Remark. Instead of the Euclidean norm , we can choose any p-norm
(cid:107)·(cid:107)2
in (9.32). In practice, smaller values for p lead to sparser solutions.
(cid:107)·(cid:107)p
Here, “sparse” means that many parameter values θ = 0, which is also

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

9.3Bayesian Linear Regression 303
useful for variable selection. For p = 1, the regularizer is called LASSO LASSO
(leastabsoluteshrinkageandselectionoperator)andwasproposedby Tib-
shirani(1996).
♦
The regularizer λ θ 2 in (9.32) can be interpreted as a negative log-
(cid:107) (cid:107)2
Gaussianprior,whichweusein MAPestimation;see(9.26).Morespecif-
(cid:0) (cid:1)
ically, with a Gaussian prior p(θ) = 0, b2I , we obtain the negative
N
log-Gaussianprior
1
log p(θ) = θ 2 + const (9.33)
− 2b2 (cid:107) (cid:107)2
so that for λ = 1 the regularization term and the negative log-Gaussian

$$
2b_{2}
$$

priorareidentical.
Giventhattheregularizedleast-squareslossfunctionin(9.32)consists
oftermsthatarecloselyrelatedtothenegativelog-likelihoodplusaneg-
ative log-prior, it is not surprising that, when we minimize this loss, we
obtainasolutionthatcloselyresemblesthe MAPestimatein(9.31).More
specifically,minimizingtheregularizedleast-squareslossfunctionyields
θ = (Φ(cid:62)Φ + λ I)−1Φ(cid:62)y , (9.34)

which is identical to the MAP estimate in (9.31) for λ = σ2 , where σ2 is

the noise variance and b2 the variance of the (isotropic) Gaussian prior
(cid:0) (cid:1)
p(θ) = 0, b2I . Apointestimateisa
N
So far, we have covered parameter estimation using maximum likeli- singlespecific
hood and MAP estimation where we found point estimates θ∗ that op- parametervalue,

unlikeadistribution

timize an objective function (likelihood or posterior). We saw that both

maximum likelihood and MAP estimation can lead to overfitting. In the parametersettings.
next section, we will discuss Bayesian linear regression, where we use
Bayesian inference (Section 8.4) to find a posterior distribution over the
unknown parameters, which we subsequently use to make predictions.
Morespecifically,forpredictionswewillaverageoverallplausiblesetsof
parametersinsteadoffocusingonapointestimate.

9.3 Bayesian Linear Regression

Previously,welookedatlinearregressionmodelswhereweestimatedthe
model parameters θ, e.g., by means of maximum likelihood or MAP esti-
mation.Wediscoveredthat MLEcanleadtosevereoverfitting,inparticu-
lar, in the small-data regime. MAP addresses this issue by placing a prior
ontheparametersthatplaystheroleofaregularizer. Bayesianlinear
Bayesian linear regression pushes the idea of the parameter prior a step regression
further and does not even attempt to compute a point estimate of the
parameters,butinsteadthefullposteriordistributionovertheparameters
is taken into account when making predictions. This means we do not fit
any parameters, but we compute a mean over all plausible parameters
settings(accordingtotheposterior).

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

304 Linear Regression

9.3.1 Model

In Bayesianlinearregression,weconsiderthemodel
(cid:0) (cid:1)
prior p(θ) = m , S ,

$$
0 0
$$

N (9.35)
likelihood p(y x, θ) = (cid:0)y φ(cid:62)(x)θ, σ2(cid:1) ,
| N|
(cid:0) (cid:1)

Figure9.8 wherewenowexplicitlyplacea Gaussianprior p(θ) = m0, S0 on θ,

N
Graphicalmodelfor which turns the parameter vector into a random variable. This allows us

towritedownthecorrespondinggraphicalmodelin Figure9.8,wherewe

made the parameters of the Gaussian prior on θ explicit. The full proba-
m0 S0 bilistic model, i.e., the joint distribution of observed and unobserved ran-
domvariables, y and θ,respectively,is
θ
p(y, θ x) = p(y x, θ)p(θ) . (9.36)
σ
| |
x y

9.3.2 Prior Predictions

Inpractice,weareusuallynotsomuchinterestedintheparametervalues
θ themselves. Instead, our focus often lies in the predictions we make
withthoseparametervalues.Ina Bayesiansetting,wetaketheparameter
distribution and average over all plausible parameter settings when we
make predictions. More specifically, to make predictions at an input x ,

weintegrateout θ andobtain
(cid:90)
p(y x ) = p(y x , θ)p(θ)dθ = E [p(y x , θ)] , (9.37)

∗ ∗ ∗ ∗ θ ∗ ∗

| | |
which we can interpret as the average prediction of y x , θ for all plau-

∗ ∗

|
sibleparameters θ accordingtothepriordistribution p(θ).Notethatpre-
dictions using the prior distribution only require us to specify the input
x ,butnotrainingdata.

In our model (9.35), we chose a conjugate (Gaussian) prior on θ so
that the predictive distribution is Gaussian as well (and can be computed
(cid:0) (cid:1)
inclosedform):Withthepriordistribution p(θ) = m , S ,weobtain

$$
0 0
$$

N
thepredictivedistributionas
p(y x ) = (cid:0)φ(cid:62)(x )m , φ(cid:62)(x )S φ(x )+ σ2(cid:1) , (9.38)

$$
∗ ∗ ∗ 0 ∗ 0 ∗
$$

| N
where we exploited that (i) the prediction is Gaussian due to conjugacy
(see Section6.6)andthemarginalizationpropertyof Gaussians(see Sec-
tion6.5),(ii)the Gaussiannoiseisindependentsothat
V[y ] = V [φ(cid:62)(x )θ]+ V [(cid:15)] , (9.39)

∗ θ ∗ (cid:15)

and (iii) y is a linear transformation of θ so that we can apply the rules

for computing the mean and covariance of the prediction analytically by
using(6.50)and(6.51),respectively.In(9.38),theterm φ(cid:62)(x )S φ(x )

$$
∗ 0 ∗
$$

inthepredictivevarianceexplicitlyaccountsfortheuncertaintyassociated

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

9.3Bayesian Linear Regression 305
with the parameters θ, whereas σ2 is the uncertainty contribution due to
themeasurementnoise.
If we are interested in predicting noise-free function values f(x ) =

φ(cid:62)(x )θ insteadofthenoise-corruptedtargets y weobtain

∗ ∗

p(f(x )) = (cid:0)φ(cid:62)(x )m , φ(cid:62)(x )S φ(x )(cid:1) , (9.40)

$$
∗ ∗ 0 ∗ 0 ∗
$$

N
whichonlydiffersfrom(9.38)intheomissionofthenoisevariance σ2 in
thepredictivevariance.
Remark (Distribution over Functions). Since we can represent the distri- Theparameter
bution p(θ) using a set of samples θ and every sample θ gives rise to a distribution p(θ)

function f ( ) = θ(cid:62)φ( ), it follows that the parameter distribution p(θ) inducesa
i· i · distributionover
inducesadistribution p(f( )) overfunctions.Hereweusethenotation ( )
· ·functions.
toexplicitlydenoteafunctionalrelationship.
♦

| Exam
4
2
0 y
2
−
4
−
(
Let
of de
visua
gray:
byth
A
θ
i
∼
catio
uncer
thep
distri | ple 9.7 (Prior over Function | s)
4
2
0 y
2
−
4
−
(b) Sa
functio
regres
er prior
tionov
gray:9
omefu
by first
( ) =
·
apply
dedar
wecon | col_3 | er
ls
9
k
d
.
r
o-
e
o
e |
| --- | --- | --- | --- | --- |
|  |  |  |  |  |
|  |  |  |  |  |
|  | 4 2 0 2 4
− − x
a)Priordistributionoverfunctions.
us consider a Bayesian linear
gree 5. We choose a paramet
lizestheinducedpriordistribu
67%confidencebound;light
isparameterprior,includings
function sample is obtained
p(θ) and then computing f
i
ns x [ 5,5] to which we
∗
∈ −
tainty(representedbythesha
arameteruncertaintybecause
bution(9.40). |  | 4 2 0 2 4
− − x
mples from the prior distribution ov
ns.
sion problem with polynomia
p(θ) = (cid:0) 0, 1I (cid:1) . Figure 9.
N 4
erfunctions(shadedarea:dar
5%confidencebound)induce
nctionsamplesfromthisprior
sampling a parameter vecto
θ(cid:62)φ( ). We used 200 input l
i ·
the feature function φ( ). Th
·
ea)inFigure9.9issolelyduet
sideredthenoise-freepredictiv |  |


Figure9.9 Prior

So far, we looked at computing predictions using the parameter prior
p(θ). However, when we have a parameter posterior (given some train-
ing data , ), the same principles for prediction and inference hold
X Y
as in (9.37) – we just need to replace the prior p(θ) with the posterior

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

306 Linear Regression
p(θ , ). In the following, we will derive the posterior distribution in
|X Y
detailbeforeusingittomakepredictions.

9.3.3 Posterior Distribution

Given a training set of inputs x RD and corresponding observations

y R, n = 1,...,N, we compute∈ the posterior over the parameters

∈
using Bayes’theoremas
p( , θ)p(θ)
p(θ , )= Y|X , (9.41)
|XY p( )
Y|X
where is the set of training inputs and the collection of correspond-
X Y
ing training targets. Furthermore, p( ,θ) is the likelihood, p(θ) the
Y|X
parameterprior,and
(cid:90)
p( ) = p( , θ)p(θ)dθ = E [p( , θ)] (9.42)

Y|XY|X Y|X
marginallikelihood the marginal likelihood/evidence, which is independent of the parameters
evidence θ and ensures that the posterior is normalized, i.e., it integrates to 1. We
Themarginal can think of the marginal likelihood as the likelihood averaged over all
likelihoodisthe possibleparametersettings(withrespecttothepriordistribution p(θ)).

expectedlikelihood

undertheparameter Theorem 9.1 (Parameter Posterior). In our model (9.35), the parameter

posterior (9.41) canbecomputedinclosedformas
(cid:0) (cid:1)
p(θ , )= θ m ,S , (9.43a)

|XY N |
S = (S−1 + σ−2Φ(cid:62)Φ)−1 , (9.43b)

$$
N 0
$$

m = S (S−1m + σ−2Φ(cid:62)y) , (9.43c)

$$
N N 0 0
$$

wherethesubscript N indicatesthesizeofthetrainingset.
Proof Bayes’ theorem tells us that the posterior p(θ , ) is propor-
|X Y
tionaltotheproductofthelikelihood p( , θ) andtheprior p(θ):
Y|X
p( , θ)p(θ)
Posterior p(θ , )= Y|X (9.44a)
|XY p( )
Y|X
Likelihood p( , θ) = (cid:0)y Φθ, σ2I(cid:1) (9.44b)
Y|X N|
(cid:0) (cid:1)
Prior p(θ)= θ m , S . (9.44c)

$$
0 0
$$

N |
Instead of looking at the product of the prior and the likelihood, we
can transform the problem into log-space and solve for the mean and
covarianceoftheposteriorbycompletingthesquares.
Thesumofthelog-priorandthelog-likelihoodis
log (cid:0)y Φθ, σ2I(cid:1) +log (cid:0)θ m , S (cid:1) (9.45a)

$$
0 0
$$

N | N |
= 1(cid:0)σ−2(y Φθ)(cid:62)(y Φθ)+(θ m )(cid:62)S−1(θ m )(cid:1) + const
−2 − − − 0 0 − 0
(9.45b)

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

9.3Bayesian Linear Regression 307
where the constant contains terms independent of θ. We will ignore the
constantinthefollowing.Wenowfactorize(9.45b),whichyields
1(cid:0)σ−2y(cid:62)y 2σ−2y(cid:62)Φθ + θ(cid:62)σ−2Φ(cid:62)Φθ + θ(cid:62)S−1θ
−2 − 0 (9.46a)
2m(cid:62)S−1θ + m(cid:62)S−1m (cid:1)

$$
− 0 0 0 0 0
$$

= 1(cid:0)θ(cid:62)(σ−2Φ(cid:62)Φ + S−1)θ 2(σ−2Φ(cid:62)y + S−1m )(cid:62)θ(cid:1) + const ,

$$
−2 0 − 0 0
$$

(9.46b)
where the constant contains the black terms in (9.46a), which are inde-
pendent of θ. The orange terms are terms that are linear in θ, and the
blue terms are the ones that are quadratic in θ. Inspecting (9.46b), we
find that this equation is quadratic in θ. The fact that the unnormalized
log-posterior distribution is a (negative) quadratic form implies that the
posterioris Gaussian,i.e.,
p(θ , ) = exp(log p(θ , )) exp(log p( , θ)+log p(θ))
|X Y |X Y ∝ Y|X
(9.47a)
exp (cid:16) 1(cid:0)θ(cid:62)(σ−2Φ(cid:62)Φ + S−1)θ 2(σ−2Φ(cid:62)y + S−1m )(cid:62)θ(cid:1)(cid:17) ,
∝ −2 0 − 0 0
(9.47b)
whereweused(9.46b)inthelastexpression.
Theremainingtaskisittobringthis(unnormalized)Gaussianintothe
(cid:0) (cid:1)
form that is proportional to θ m , S , i.e., we need to identify the

N |
mean m and the covariance matrix S . To do this, we use the concept

ofcompletingthesquares.Thedesiredlog-posterioris completingthe

log (cid:0)θ m , S (cid:1)= 1(θ m )(cid:62)S−1(θ m )+const (9.48a)
N | N N −2 − N N − N
= 1(cid:0)θ(cid:62)S−1θ 2m(cid:62)S−1θ + m(cid:62)S−1m (cid:1) . (9.48b)

−2 N − NNNNN

Here, we factorized the quadratic form (θ − m N)(cid:62)S−N1(θ − m N) into a Since(cid:0) p(θ |X,(cid:1)Y)=

termthatisquadraticin θ alone(blue),atermthatislinearin θ (orange), N m N, SN ,it
holdsthat

and a constant term (black). This allows us now to find S and m by

N N
matchingthecoloredexpressionsin(9.46b)and(9.48b),whichyields θ MAP = m N.

S−1 = Φ(cid:62)σ−2IΦ + S−1 (9.49a)

$$
N 0
$$

S = (σ−2Φ(cid:62)Φ + S−1)−1 (9.49b)

$$
⇐\RightarrowN 0
$$

and
m(cid:62)S−1 = (σ−2Φ(cid:62)y + S−1m )(cid:62) (9.50a)

$$
N N 0 0
$$

$$
m = S (\sigma−2\Phi(cid:62)y + S−1m ) . (9.50b)
$$

$$
⇐\Rightarrow N N 0 0
$$

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

308 Linear Regression
Remark (General Approach to Completing the Squares). If we are given
anequation
x(cid:62)Ax 2a(cid:62)x + const , (9.51)

$$
1
$$

−
where A is symmetric and positive definite, which we wish to bring into
theform
(x µ)(cid:62)Σ(x µ)+const, (9.52)

$$
2
$$

− −
wecandothisbysetting
Σ := A , (9.53)
µ := Σ−1a (9.54)
andconst =const µ(cid:62)Σµ.

$$
2 1
$$

− ♦
We can see that the terms inside the exponential in (9.47b) are of the
form(9.51)with
A := σ−2Φ(cid:62)Φ + S−1 , (9.55)

$$
0
$$

a := σ−2Φ(cid:62)y + S−1m . (9.56)

$$
0 0
$$

Since A,a can be difficult to identify in equations like (9.46a), it is of-
ten helpful to bring these equations into the form (9.51) that decouples
quadratic term, linear terms, and constants, which simplifies finding the
desiredsolution.

9.3.4 Posterior Predictions

In (9.37), we computed the predictive distribution of y at a test input

x using the parameter prior p(θ). In principle, predicting with the pa-

rameter posterior p(θ , ) is not fundamentally different given that
|X Y
in our conjugate model the prior and posterior are both Gaussian (with
different parameters). Therefore, by following the same reasoning as in
Section9.3.2,weobtainthe(posterior)predictivedistribution
(cid:90)
p(y , ,x ) = p(y x ,θ)p(θ , )dθ (9.57a)

∗ ∗ ∗∗

|XY | |XY
(cid:90)
= (cid:0)y φ(cid:62)(x )θ, σ2(cid:1) (cid:0)θ m , S (cid:1)dθ (9.57b)

∗ ∗ NN

N | N |
= (cid:0)y φ(cid:62)(x )m , φ(cid:62)(x )S φ(x )+ σ2(cid:1) . (9.57c)

∗ ∗ N ∗ N ∗

N |

E[y∗ |X,Y,x∗]= The term φ(cid:62)(x∗)SNφ(x∗) reflects the posterior uncertainty associated

φ(cid:62)(x∗)m N = with the parameters θ. Note that SN depends on the training inputs
φ(cid:62)(x∗)θ MAP. through Φ; see (9.43b). The predictive mean φ(cid:62)(x )m coincides with

∗ N

thepredictionsmadewiththe MAPestimateθ .

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

9.3Bayesian Linear Regression 309
Remark (Marginal Likelihood and Posterior Predictive Distribution). By
replacingtheintegralin(9.57a),thepredictivedistributioncanbeequiv-
alently written as the expectation E [p(y x , θ)], where the expec-

θ|X,Y ∗ ∗

|
tationistakenwithrespecttotheparameterposterior p(θ , ).
|X Y
Writing the posterior predictive distribution in this way highlights a
close resemblance to the marginal likelihood (9.42). The key difference
between the marginal likelihood and the posterior predictive distribution
are (i) the marginal likelihood can be thought of predicting the training
targets y and not the test targets y , and (ii) the marginal likelihood av-

erages with respect to the parameter prior and not the parameter poste-
rior.
♦
Remark (Mean and Variance of Noise-Free Function Values). In many
cases, we are not interested in the predictive distribution p(y , , x )

∗ ∗

|X Y
of a (noisy) observation y . Instead, we would like to obtain the distribu-

tion of the (noise-free) function values f(x ) = φ(cid:62)(x )θ. We determine

∗ ∗

the corresponding moments by exploiting the properties of means and
variances,whichyields
E[f(x ) , ] = E [φ(cid:62)(x )θ , ] = φ(cid:62)(x )E [θ , ]

∗ θ ∗ ∗θ

|XY |XY |XY (9.58)
= φ(cid:62)(x )m = m(cid:62)φ(x ) ,

∗ N N ∗

V [f(x ) , ] = V [φ(cid:62)(x )θ , ]

θ ∗ θ ∗

|X Y |X Y
= φ(cid:62)(x )V [θ , ]φ(x ) (9.59)

∗θ ∗

|X Y
= φ(cid:62)(x )S φ(x ) .

∗ N ∗

We see that the predictive mean is the same as the predictive mean for
noisy observations as the noise has mean 0, and the predictive variance
onlydiffersby σ2,whichisthevarianceofthemeasurementnoise:When
we predict noisy function values, we need to include σ2 as a source of
uncertainty, but this term is not needed for noise-free predictions. Here,
theonlyremaininguncertaintystemsfromtheparameterposterior.
♦ Integratingout
Remark (Distribution over Functions). The fact that we integrate out the parametersinduces
parameters θ induces a distribution over functions: If we sample θ adistributionover

p(θ , ) from the parameter posterior, we obtain a single function re-∼ functions.
alization|X Yθ(cid:62)φ( ). The mean function, i.e., the set of all expected function meanfunction
i ·
values E [f( ) θ, , ], of this distribution over functions is m(cid:62)φ( ).
θ ·| XY N ·
The(marginal)variance,i.e.,thevarianceofthefunction f( ),isgivenby
φ(cid:62)( )S φ( ). ·

·· ♦

**Definition (Example 9):**
Example 9.8 (Posterior over Functions)

Let us revisit the Bayesian linear regression problem with polynomials
of degree 5. We choose a parameter prior p(θ) = (cid:0)0, 1I(cid:1). Figure 9.9
N 4
visualizes the prior over functions induced by the parameter prior and
samplefunctionsfromthisprior.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

310 Linear Regression

Figure 9.10 shows the posterior over functions that we obtain via
Bayesian linear regression. The training dataset is shown in panel (a);
panel (b) shows the posterior distribution over functions, including the
functions we would obtain via maximum likelihood and MAP estimation.
The function we obtain using the MAP estimate also corresponds to the
posteriormeanfunctioninthe Bayesianlinearregressionsetting.Panel(c)
shows some plausible realizations (samples) of functions under that pos-
terioroverfunctions.

Bayesianlinear4 4 4

functions. y0 y0 Trainingdata y0
(a)trainingdata; −2 −2 MLE MAP −2
(b)posterior 4 4BLR 4
− − −
distributionover 4 2 0 2 4 4 2 0 2 4 4 2 0 2 4
− − x − − x − − x

functions;
(a)Trainingdata. (b)Posterioroverfunctionsrep-(c)Samplesfromtheposterior
(c)Samplesfrom
resentedbythemarginaluncer- over functions, which are in-
theposteriorover
tainties (shaded) showing the ducedbythesamplesfromthe
functions.
67% and 95% predictive con- parameterposterior.
fidence bounds, the maximum
likelihood estimate (MLE) and
the MAP estimate (MAP), the
latter of which is identical to
theposteriormeanfunction.

Figure 9.11 shows some posterior distributions over functions induced
by the parameter posterior. For different polynomial degrees M, the left
panels show the maximum likelihood function θ(cid:62) φ( ), the MAP func-
tion θ(cid:62) φ( ) (whichisidenticaltotheposteriormeanfunction),andthe ML ·
MAP ·
67% and 95% predictive confidence bounds obtained by Bayesian linear
regression,representedbytheshadedareas.
Therightpanelsshowsamplesfromtheposterioroverfunctions:Here,
we sampled parameters θ from the parameter posterior and computed

the function φ(cid:62)(x )θ , which is a single realization of a function under

∗ i

the posterior distribution over functions. For low-order polynomials, the
parameter posterior does not allow the parameters to vary much: The
sampled functions are nearly identical. When we make the model more
flexible by adding more parameters (i.e., we end up with a higher-order
polynomial),theseparametersarenotsufficientlyconstrainedbythepos-
terior,andthesampledfunctionscanbeeasilyvisuallyseparated.Wealso
seeinthecorrespondingpanelsonthelefthowtheuncertaintyincreases,
especiallyattheboundaries.
Althoughforaseventh-orderpolynomialthe MAPestimateyieldsarea-
sonablefit,the Bayesianlinearregressionmodeladditionallytellsusthat

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

9.3Bayesian Linear Regression 311

| Trainingdata
MLE
MAP
BLR | col_1 |
| --- | --- |
| 4 2 0 2 4
− − x
teriordistributionforpolynomialsof
overfunctions(right). |  |
| Trainingdata
MLE
MAP
BLR |  |
| 4 2 0 2 4
− − x
sterior distribution for polynomials o
oroverfunctions(right). |  |
|  | Trainingdata
MLE
MAP
BLR |


| col_0 |
| --- |
| 4 2 0 2 4
− − x
M =3(left)andsamplesfromthepo |
|  |
| 4 2 0 2 4
− − x
e M = 5 (left) and samples from th |
|  |


2 2
− −
4 4
− −
4 2 0 2 4 4 2 0 2 4
− − x − − x
(c)Posteriordistributionforpolynomialsofdegree M =7 (left)andsamplesfromthepos-
terioroverfunctions(right).

the posterior uncertainty is huge. This information can be critical when
we use these predictions in a decision-making system, where bad deci-
sions can have significant consequences (e.g., in reinforcement learning
orrobotics).

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

312 Linear Regression

9.3.5 Computing the Marginal Likelihood

In Section8.6.2,wehighlightedtheimportanceofthemarginallikelihood
for Bayesian model selection. In the following, we compute the marginal
likelihood for Bayesian linear regression with a conjugate Gaussian prior
ontheparameters,i.e.,exactlythesettingwehavebeendiscussinginthis
chapter.
Justtorecap,weconsiderthefollowinggenerativeprocess:
(cid:0) (cid:1)
θ m,S (9.60a)

$$
0 0
$$

∼ N
y x , θ (cid:0)x(cid:62)θ, σ2(cid:1) , (9.60b)
n| n ∼N n
Themarginal n = 1,...,N.Themarginallikelihoodisgivenby
likelihoodcanbe (cid:90)
interpretedasthe p( )= p( ,θ)p(θ)dθ (9.61a)
expectedlikelihood Y|X Y|X
undertheprior,i.e., (cid:90)
Eθ[p(Y|X,θ)]. = N (cid:0)y | Xθ, σ2I(cid:1)N (cid:0)θ | m0, S0(cid:1)dθ , (9.61b)
whereweintegrateoutthemodelparameters θ.Wecomputethemarginal
likelihood in two steps: First, we show that the marginal likelihood is
Gaussian (as a distribution in y); second, we compute the mean and co-
varianceofthis Gaussian.
1. Themarginallikelihoodis Gaussian:From Section6.5.2,weknowthat
(i)theproductoftwo Gaussianrandomvariablesisan(unnormalized)
Gaussian distribution, and (ii) a linear transformation of a Gaussian
randomvariableis Gaussiandistributed.In(9.61b),werequirealinear
(cid:0) (cid:1) (cid:0) (cid:1)
transformationtobring y Xθ, σ2I intotheform θ µ, Σ for
N | N |
some µ, Σ.Oncethisisdone,theintegralcanbesolvedinclosedform.
The result is the normalizing constant of the product of the two Gaus-
sians.Thenormalizingconstantitselfhas Gaussianshape;see(6.76).
2. Mean and covariance. We compute the mean and covariance matrix
ofthemarginallikelihoodbyexploitingthestandardresultsformeans
andcovariancesofaffinetransformationsofrandomvariables;see Sec-
tion6.4.4.Themeanofthemarginallikelihoodiscomputedas
E[ ] = E [Xθ + (cid:15)] = XE [θ] = Xm . (9.62)

$$
\theta,(cid:15) \theta 0
$$

Y|X
(cid:0) (cid:1)
Note that (cid:15) 0, σ2I is a vector of i.i.d. random variables. The
∼ N
covariancematrixisgivenas
Cov[ ] = Cov [Xθ + (cid:15)] = Cov [Xθ]+ σ2I (9.63a)

θ,(cid:15) θ

Y|X
= X Cov [θ]X(cid:62) + σ2I = XS X(cid:62) + σ2I . (9.63b)

$$
\theta 0
$$

Hence,themarginallikelihoodis

$$
N 1
$$

p( ) = (2π)− 2 det(XS0X(cid:62) + σ2I)−2 (9.64a)
Y|X
exp (cid:0) 1(y Xm )(cid:62)(XS X(cid:62) + σ2I)−1(y Xm )(cid:1)
· −2 − 0 0 − 0

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

9.4Maximum Likelihoodas Orthogonal Projection 313

4 4 Figure9.12

Geometric
interpretationof
2 2
leastsquares.
(a)Dataset;

(b)maximum
Projection likelihoodsolution
2 2
− − Observations interpretedasa
Maximumlikelihoodestimate
projection.
4 4
−4 2 0 2 4 −4 2 0 2 4
− − x − − x
(a) Regression dataset consisting of noisy ob- (b) The orange dots are the projections of
servations yn (blue)offunctionvalues f(xn) the noisy observations (blue dots) onto the
atinputlocations xn. line θ MLx.Themaximumlikelihoodsolutionto
a linear regression problem finds a subspace
(line) onto which the overall projection er-
ror(orangelines)oftheobservationsismini-
mized.

= (cid:0)y Xm , XS X(cid:62) + σ2I(cid:1) . (9.64b)

$$
0 0
$$

N |
Given the close connection with the posterior predictive distribution (see
Remark on Marginal Likelihood and Posterior Predictive Distribution ear-
lierinthissection),thefunctionalformofthemarginallikelihoodshould
notbetoosurprising.

9.4 Maximum Likelihood as Orthogonal Projection

Having crunched through much algebra to derive maximum likelihood
and MAP estimates, we will now provide a geometric interpretation of
maximumlikelihoodestimation.Letusconsiderasimplelinearregression
setting
y = xθ + (cid:15), (cid:15) (cid:0)0, σ2(cid:1) , (9.65)
∼ N
in which we consider linear functions f : R R that go through the
→
origin(weomitfeatureshereforclarity).Theparameter θ determinesthe
slopeoftheline.Figure9.12(a)showsaone-dimensionaldataset.
With a training data set (x ,y ),...,(x ,y ) we recall the results

$$
1 1 N N
$$

{ }
from Section 9.2.1 and obtain the maximum likelihood estimator for the
slopeparameteras
X(cid:62)y
θ = (X(cid:62)X)−1X(cid:62)y = R , (9.66)
ML X(cid:62)X ∈
where X = [x ,...,x ](cid:62) RN, y = [y ,...,y ](cid:62) RN.

$$
1 N 1 N
$$

∈ ∈
Thismeansforthetraininginputs X weobtaintheoptimal(maximum
likelihood)reconstructionofthetrainingtargetsas
X(cid:62)y XX(cid:62)
Xθ =X = y, (9.67)
ML X(cid:62)X X(cid:62)X

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

314 Linear Regression
i.e., we obtain the approximation with the minimum least-squares error
between y and Xθ.
As we are looking for a solution of y = Xθ, we can think of linear
Linearregression regression as a problem for solving systems of linear equations. There-
canbethoughtofas fore,wecanrelatetoconceptsfromlinearalgebraandanalyticgeometry

amethodforsolving

that we discussed in Chapters 2 and 3. In particular, looking carefully

systemsoflinear

at (9.67) we see that the maximum likelihood estimator θ in our ex-

equations. ML

ample from (9.65) effectively does an orthogonal projection of y onto
Maximum theone-dimensionalsubspacespannedby X.Recallingtheresultsonor-
likelihoodlinear thogonalprojectionsfrom Section3.8,weidentify XX(cid:62) astheprojection

regressionperforms X(cid:62)X

matrix,θ asthecoordinatesoftheprojectionontotheone-dimensional

anorthogonal ML

subspace of RN spanned by X and Xθ as the orthogonal projection of

projection. ML

y ontothissubspace.
Therefore, the maximum likelihood solution provides also a geometri-
cally optimal solution by finding the vectors in the subspace spanned by
X that are “closest” to the corresponding observations y, where “clos-
est” means the smallest (squared) distance of the function values y to

x θ.Thisisachievedbyorthogonalprojections.Figure9.12(b)showsthe

projectionofthenoisyobservationsontothesubspacethatminimizesthe
squareddistancebetweentheoriginaldatasetanditsprojection(notethat
the x-coordinate is fixed), which corresponds to the maximum likelihood
solution.
Inthegenerallinearregressioncasewhere
y = φ(cid:62)(x)θ + (cid:15), (cid:15) (cid:0)0, σ2(cid:1) (9.68)
∼ N
withvector-valuedfeatures φ(x) RK,weagaincaninterpretthemaxi-
∈
mumlikelihoodresult
y Φθ , (9.69)

≈
θ = (Φ(cid:62)Φ)−1Φ(cid:62)y (9.70)

as a projection onto a K-dimensional subspace of RN, which is spanned
bythecolumnsofthefeaturematrix Φ;see Section3.8.2.
If the feature functions φ that we use to construct the feature ma-

trix Φ are orthonormal (see Section 3.7), we obtain a special case where
the columns of Φ form an orthonormal basis (see Section 3.5), such that
Φ(cid:62)Φ = I.Thiswillthenleadtotheprojection
(cid:32) (cid:33)

(cid:88)
Φ(Φ(cid:62)Φ)−1Φ(cid:62)y = ΦΦ(cid:62)y = φ φ(cid:62) y (9.71)

$$
k k k=1
$$

so that the coupling between different features has disappeared and the
maximumlikelihoodprojectionissimplythesumofprojectionsof y onto
theindividualbasisvectors φ ,i.e.,thecolumnsof Φ.Manypopularbasis

functions in signal processing, such as wavelets and Fourier bases, are
orthogonal basis functions. When the basis is not orthogonal, one can

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

9.5Further Reading 315
convertasetoflinearlyindependentbasisfunctionstoanorthogonalbasis
byusingthe Gram-Schmidtprocess(Strang,2003).

9.5 Further Reading

In this chapter, we discussed linear regression for Gaussian likelihoods
and conjugate Gaussian priors on the parameters of the model. This al-
lowed for closed-form Bayesian inference. However, in some applications
we may want to choose a different likelihood function. For example, in
a binary classification setting, we observe only two possible (categorical) classification
outcomes, and a Gaussian likelihood is inappropriate in this setting. In-
stead,wecanchoosea Bernoullilikelihoodthatwillreturnaprobabilityof
thepredictedlabeltobe 1 (or 0).Werefertothebooksby Barber(2012),
Bishop(2006),and Murphy(2012)foranin-depthintroductiontoclassifi-
cationproblems.Adifferentexamplewherenon-Gaussianlikelihoodsare
importantiscountdata.Countsarenon-negativeintegers,andinthiscase
a Binomialor Poissonlikelihoodwouldbeabetterchoicethana Gaussian.
Alltheseexamplesfallintothecategoryofgeneralizedlinearmodels,aflex- generalizedlinear
ible generalization of linear regression that allows for response variables model
thathaveerrordistributionsotherthana Gaussiandistribution.The GLM Generalizedlinear
generalizes linear regression by allowing the linear model to be related modelsarethe
totheobservedvaluesviaasmoothandinvertiblefunction σ( ) thatmay buildingblocksof
be nonlinear so that y = σ(f(x)), where f(x) = θ(cid:62)φ(x) is· the linear deepneural

regression model from (9.13). We can therefore think of a generalized
linear model in terms of function composition y = σ f, where f is a
◦
linearregressionmodeland σ theactivationfunction.Notethatalthough
we are talking about “generalized linear models”, the outputs y are no
longer linear in the parameters θ. In logistic regression, we choose the logisticregression
logistic sigmoid σ(f) = 1 [0, 1], which can be interpreted as the logisticsigmoid

$$
1+exp(−f) \in
$$

probability of observing y = 1 of a Bernoulli random variable y 0, 1 .
∈{ }
The function σ( ) is called transfer function or activation function, and its transferfunction
·
inverse is called the canonical link function. From this perspective, it is activationfunction
alsoclearthatgeneralizedlinearmodelsarethebuildingblocksof(deep) canonicallink

feedforward neural networks: If we consider a generalized linear model

Forordinarylinear

y = σ(Ax + b),where A isaweightmatrixand b abiasvector,weiden-

tify this generalized linear model as a single-layer neural network with activationfunction
activationfunction σ( ).Wecannowrecursivelycomposethesefunctions wouldsimplybethe
· identity.
via

Agreatpostonthe

x =f (x )

k+1 k k relationbetween

(9.72)
f (x ) = σ (A x +b ) GLMsanddeep

kkkkkk networksis

for k = 0,...,K 1, where x are the input features and x = y are availableat

$$
0 K
$$

−
the observed outputs, such that f f is a K-layer deep neural https://tinyurl.

K−1 ◦···◦ 0 com/glm-dnn.

network. Therefore, the building blocks of this deep neural network are
thegeneralizedlinearmodelsdefinedin(9.72).Neuralnetworks(Bishop,

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

316 Linear Regression
1995;Goodfellowetal.,2016)aresignificantlymoreexpressiveandflexi-
blethanlinearregressionmodels.However,maximumlikelihoodparame-
terestimationisanon-convexoptimizationproblem,andmarginalization
oftheparametersinafully Bayesiansettingisanalyticallyintractable.
We briefly hinted at the fact that a distribution over parameters in-
Gaussianprocess duces a distribution over regression functions. Gaussian processes (Ras-
mussen and Williams, 2006) are regression models where the concept of
a distribution over function is central. Instead of placing a distribution
over parameters, a Gaussian process places a distribution directly on the
space of functions without the “detour” via the parameters. To do so, the
kerneltrick Gaussian process exploits the kernel trick (Scho¨lkopf and Smola, 2002),
which allows us to compute inner products between two function values
f(x ),f(x ) only by looking at the corresponding input x ,x . A Gaus-

i j ij

sian process is closely related to both Bayesian linear regression and sup-
port vector regression but can also be interpreted as a Bayesian neural
network with a single hidden layer where the number of units tends to
infinity(Neal,1996;Williams,1997).Excellentintroductionsto Gaussian
processes can be found in Mac Kay (1998) and Rasmussen and Williams
(2006).
Wefocusedon Gaussianparameterpriorsinthediscussionsinthischap-
ter,becausetheyallowforclosed-forminferenceinlinearregressionmod-
els. However, even in a regression setting with Gaussian likelihoods, we
maychooseanon-Gaussianprior.Considerasetting,wheretheinputsare
x RD andourtrainingsetissmallandofsize N D.Thismeansthat
∈ (cid:28)
the regression problem is underdetermined. In this case, we can choose
a parameter prior that enforces sparsity, i.e., a prior that tries to set as
variableselection many parameters to 0 as possible (variable selection). This prior provides
astrongerregularizerthanthe Gaussianprior,whichoftenleadstoanin-
creasedpredictionaccuracyandinterpretabilityofthemodel.The Laplace
prior is one example that is frequently used for this purpose. A linear re-
gression model with the Laplace prior on the parameters is equivalent to
LASSO linear regression with L1 regularization (LASSO) (Tibshirani, 1996). The
Laplacedistributionissharplypeakedatzero(itsfirstderivativeisdiscon-
tinuous) and it concentrates its probability mass closer to zero than the
Gaussian distribution, which encourages parameters to be 0. Therefore,
the nonzero parameters are relevant for the regression problem, which is
thereasonwhywealsospeakof“variableselection”.

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

## 10 Dimensionality Reduction with Principal Component Analysis

### Original

number of principal
components on
reconstruction.

### PCs: 1

### PCs: 10

### PCs: 100

### PCs: 500

For illustration purposes, we apply PCA to a subset of the MNIST digits,
and we focus on the digit “8”. We used 5,389 training images of the digit
“8” and determined the principal subspace as detailed in this chapter. We
then used the learned projection matrix to reconstruct a set of test im￾
ages, which is illustrated in Figure 10.12. The first row of Figure 10.12
shows a set of four original digits from the test set. The following rows
show reconstructions of exactly these digits when using a principal sub￾
space of dimensions 1, 10, 100, and 500, respectively. We see that even
with a single-dimensional principal subspace we get a halfway decent re￾
construction of the original digits, which, however, is blurry and generic.
With an increasing number of principal components (PCs), the reconstruc￾
tions become sharper and more details are accounted for. With 500 prin￾

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

10.7Latent Variable Perspective 339

cipal components, we effectively obtain a near-perfect reconstruction. If
weweretochoose 784 PCs,wewouldrecovertheexactdigitwithoutany
compressionloss.
Figure10.13showstheaveragesquaredreconstructionerror,whichis

$$
1 (cid:88) x x˜ 2= (cid:88) \lambda , N (cid:107) n− n(cid:107) i
$$ ((10.62))

$$
n=1 i=M+1
$$

as a function of the number M of principal components. We can see that
the importance of the principal components drops off rapidly, and only
marginalgainscanbeachievedbyaddingmore PCs.Thismatchesexactly
our observation in Figure 10.5, where we discovered that the most of the
variance of the projected data is captured by only a few principal compo-
nents.Withabout 550 PCs,wecanessentiallyfullyreconstructthetraining
datathatcontainsthedigit“8”(somepixelsaroundtheboundariesshow
novariationacrossthedatasetastheyarealwaysblack).

ro Figure10.13

| col_0 |
| --- |
|  |


A 0 200 400 600 800 complementofthe
Numberof PCs principalsubspace.

10.7 Latent Variable Perspective

In the previous sections, we derived PCA without any notion of a prob-
abilistic model using the maximum-variance and the projection perspec-
tives. On the one hand, this approach may be appealing as it allows us to
sidestep all the mathematical difficulties that come with probability the-
ory,butontheotherhand,aprobabilisticmodelwouldofferusmoreflex-
ibilityandusefulinsights.Morespecifically,aprobabilisticmodelwould
Come with a likelihood function, and we can explicitly deal with noisy
observations(whichwedidnotevendiscussearlier)
Allow us to do Bayesian model comparison via the marginal likelihood
asdiscussedin Section8.6
View PCAasagenerativemodel,whichallowsustosimulatenewdata

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

340 Dimensionality Reductionwith Principal Component Analysis
Allowustomakestraightforwardconnectionstorelatedalgorithms
Deal with data dimensions that are missing at random by applying
Bayes’theorem
Giveusanotionofthenoveltyofanewdatapoint
Giveusaprincipledwaytoextendthemodel,e.g.,toamixtureof PCA
models
Havethe PCAwederivedinearliersectionsasaspecialcase
Allow for a fully Bayesian treatment by marginalizing out the model
parameters
By introducing a continuous-valued latent variable z RM it is possible
∈
tophrase PCAasaprobabilisticlatent-variablemodel.Tippingand Bishop
probabilistic PCA (1999) proposed this latent-variable model as probabilistic PCA (PPCA).
PPCA PPCA addresses most of the aforementioned issues, and the PCA solution
that we obtained by maximizing the variance in the projected space or
by minimizing the reconstruction error is obtained as the special case of
maximumlikelihoodestimationinanoise-freesetting.

10.7.1 Generative Process and Probabilistic Model

In PPCA, we explicitly write down the probabilistic model for linear di-
mensionality reduction. For this we assume a continuous latent variable
z RM with a standard-normal prior p(z) = (cid:0)0, I(cid:1) and a linear rela-
∈ N
tionshipbetweenthelatentvariablesandtheobserved x datawhere
x = Bz + µ + (cid:15) RD , (10.63)
∈
where (cid:15) (cid:0)0, σ2I(cid:1) is Gaussian observation noise and B RD×M
∼N ∈
and µ RD describe the linear/affine mapping from latent to observed
∈
variables.Therefore,PPCAlinkslatentandobservedvariablesvia
p(x z, B, µ,σ2) = (cid:0)x Bz + µ, σ2I(cid:1) . (10.64)
| N|
Overall,PPCAinducesthefollowinggenerativeprocess:
(cid:0) (cid:1)
z z0,I (10.65)

∼N |
x z (cid:0)x Bz + µ, σ2I(cid:1) (10.66)

nn n

| ∼N |
To generate a data point that is typical given the model parameters, we
ancestralsampling follow an ancestral sampling scheme: We first sample a latent variable zn
from p(z).Thenweuse z in(10.64)tosampleadatapointconditioned

onthesampled z ,i.e., x p(x z , B, µ,σ2).

∼ |
Thisgenerativeprocessallowsustowritedowntheprobabilisticmodel
(i.e.,thejointdistributionofallrandomvariables;see Section8.4)as
p(x, z B, µ,σ2) = p(x z, B, µ,σ2)p(z) , (10.67)
| |
whichimmediatelygivesrisetothegraphicalmodelin Figure10.14using
theresultsfrom Section8.5.

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

10.7Latent Variable Perspective 341

zn Graphicalmodelfor
probabilistic PCA.
Theobservations xn

B µ explicitlydependon

corresponding
latentvariables
xn σ zn ∼N(cid:0)0, I(cid:1).The
modelparameters
n =1,...,N
B,µ andthe
likelihood
parameter σ are

Remark.Notethedirectionofthearrowthatconnectsthelatentvariables sharedacrossthe
z and the observed data x: The arrow points from z to x, which means dataset.
thatthe PPCAmodelassumesalower-dimensionallatentcause z forhigh-
dimensional observations x. In the end, we are obviously interested in
finding something out about z given some observations. To get there we
willapply Bayesianinferenceto“invert”thearrowimplicitlyandgofrom
observationstolatentvariables.
♦

**Definition (Example 10):**
Example 10.5 (Generating New Data Using Latent Variables)

Generatingnew
MNISTdigits.The
latentvariables z
canbeusedto
generatenewdata
x˜ = Bz.Thecloser
westaytothe
trainingdata,the
morerealisticthe
generateddata.

Figure10.15showsthelatentcoordinatesofthe MNISTdigits“8”found
by PCA when using a two-dimensional principal subspace (blue dots).
We can query any vector z in this latent space and generate an image

x˜ = Bz that resembles the digit “8”. We show eight of such generated

∗ ∗

images with their corresponding latent space representation. Depending
on where we query the latent space, the generated images look different
(shape, rotation, size, etc.). If we query away from the training data, we
seemoreanmoreartifacts,e.g.,thetop-leftandtop-rightdigits.Notethat
theintrinsicdimensionalityofthesegeneratedimagesisonlytwo.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

342 Dimensionality Reductionwith Principal Component Analysis

10.7.2 Likelihood and Joint Distribution

Thelikelihooddoes

notdependonthe Using the results from Chapter 6, we obtain the likelihood of this proba-
latentvariables z. bilistic model by integrating out the latent variable z (see Section 8.4.3)
sothat
(cid:90)
p(x B, µ,σ2) = p(x z, µ,σ2)p(z)dz (10.68a)
| |
(cid:90)
= (cid:0)x Bz + µ, σ2I(cid:1) (cid:0)z 0, I(cid:1)dz . (10.68b)
N | N |
From Section6.5,weknowthatthesolutiontothisintegralisa Gaussian
distributionwithmean
E [x] = E [Bz + µ]+ E [(cid:15)] = µ (10.69)

x z (cid:15)

andwithcovariancematrix
V[x] = V [Bz + µ]+ V [(cid:15)] = V [Bz]+ σ2I (10.70a)

z (cid:15) z

= BV [z]B(cid:62) + σ2I = BB(cid:62) + σ2I . (10.70b)

The likelihood in (10.68b) can be used for maximum likelihood or MAP
estimationofthemodelparameters.
Remark. We cannot use the conditional distribution in (10.64) for maxi-
mum likelihood estimation as it still depends on the latent variables. The
likelihood function we require for maximum likelihood (or MAP) estima-
tion should only be a function of the data x and the model parameters,
butmustnotdependonthelatentvariables.
♦
From Section 6.5, we know that a Gaussian random variable z and
a linear/affine transformation x = Bz of it are jointly Gaussian dis-
(cid:0) (cid:1)
tributed. We already know the marginals p(z) = z 0, I and p(x) =
(cid:0)x µ, BB(cid:62) + σ2I(cid:1).Themissingcross-covarianceisgivenas N |
N |
Cov[x, z] = Cov [Bz + µ] = B Cov [z, z] = B . (10.71)

Therefore, the probabilistic model of PPCA, i.e., the joint distribution of
latentandobservedrandomvariablesisexplicitlygivenby
(cid:18)(cid:20)x(cid:21) (cid:12)(cid:20)(cid:12) µ(cid:21) (cid:20)BB(cid:62) + σ2I B(cid:21)(cid:19)
p(x, z B, µ,σ2) = (cid:12) , , (10.72)
| N z (cid:12)0 B(cid:62) I
with a mean vector of length D + M and a covariance matrix of size
(D + M) (D + M).
×

10.7.3 Posterior Distribution

The joint Gaussian distribution p(x,z B,µ,σ2) in (10.72) allows us to
|
determine the posterior distribution p(z x) immediately by applying the
|

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

10.8Further Reading 343
rules of Gaussian conditioning from Section 6.5.1. The posterior distribu-
tionofthelatentvariablegivenanobservation x isthen
(cid:0) (cid:1)
p(z x)= z m, C , (10.73)
| N |
m = B(cid:62)(BB(cid:62) + σ2I)−1(x µ) , (10.74)
−
C = I B(cid:62)(BB(cid:62) + σ2I)−1B . (10.75)
−
Note that the posterior covariance does not depend on the observed data
x. For a new observation x in data space, we use (10.73) to determine

the posteriordistribution of the correspondinglatent variable z . The co-

variance matrix C allows us to assess how confident the embedding is. A
covariancematrix C withasmalldeterminant(whichmeasuresvolumes)
tells us that the latent embedding z is fairly certain. If we obtain a pos-

terior distribution p(z x ) with much variance, we may be faced with

∗ ∗

|
an outlier. However, we can explore this posterior distribution to under-
stand what other data points x are plausible under this posterior. To do
this, we exploit the generative process underlying PPCA, which allows us
to explore the posterior distribution on the latent variables by generating
newdatathatisplausibleunderthisposterior:
1. Samplealatentvariable z p(z x ) fromtheposteriordistribution

∗ ∗

∼ |
overthelatentvariables(10.73).
2. Sampleareconstructedvector x˜ p(x z , B, µ,σ2)from(10.64).

∗ ∗

∼ |
If we repeat this process many times, we can explore the posterior dis-
tribution (10.73) on the latent variables z and its implications on the

observeddata.Thesamplingprocesseffectivelyhypothesizesdata,which
isplausibleundertheposteriordistribution.

10.8 Further Reading

Wederived PCAfromtwoperspectives:(a)maximizingthevarianceinthe
projected space; (b) minimizing the average reconstruction error. How-
ever,PCAcanalsobeinterpretedfromdifferentperspectives.Letusrecap
what we have done: We took high-dimensional data x RD and used
a matrix B(cid:62) to find a lower-dimensional representation∈z RM. The
∈
columnsof B aretheeigenvectorsofthedatacovariancematrix S thatare
associated with the largest eigenvalues. Once we have a low-dimensional
representation z,wecangetahigh-dimensionalversionofit(intheorig-
inal data space) as x x˜ = Bz = BB(cid:62)x RD, where BB(cid:62) is a
≈ ∈
projectionmatrix.
We can also think of PCA as a linear auto-encoder as illustrated in Fig- auto-encoder
ure10.16.Anauto-encoderencodesthedata xn RD toa code zn RM code
∈ ∈
and decodes it to a x˜ similar to x . The mapping from the data to the

codeiscalledthe encoder,andthemappingfromthecodebacktotheorig- encoder
inaldataspaceiscalledthe decoder.Ifweconsiderlinearmappingswhere decoder

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

344 Dimensionality Reductionwith Principal Component Analysis

Figure10.16PCA Original

canbeviewedasa
RD RD
linearauto-encoder.
Code
Itencodesthe
high-dimensional RM

data x intoa (cid:62)

lower-dimensional x z x˜

representation
(code) z ∈ RM and
decodes z usinga
decoder.The
decodedvector x˜ is
theorthogonal Encoder Decoder
projectionofthe
originaldata x onto
the M-dimensional

principalsubspace. thecodeisgivenby z = B(cid:62)x RM andweareinterestedinminimiz-

∈
ingtheaveragesquarederrorbetweenthedatax anditsreconstruction

x˜ = Bz , n = 1,...,N,weobtain

1 (cid:88)N 1 (cid:88)N (cid:13) (cid:13)2
x x˜ 2= (cid:13)x B(cid:62)Bx(cid:13) . (10.76)
N (cid:107) n− n(cid:107) N (cid:13) n− n(cid:13)

$$
n=1 n=1
$$

Thismeansweendupwiththesameobjectivefunctionasin(10.29)that
wediscussedin Section10.3sothatweobtainthe PCAsolutionwhenwe
minimize the squared auto-encoding loss. If we replace the linear map-
ping of PCA with a nonlinear mapping, we get a nonlinear auto-encoder.
Aprominentexampleofthisisadeepauto-encoderwherethelinearfunc-
tionsarereplacedwithdeepneuralnetworks.Inthiscontext,theencoder
recognitionnetwork is also known as a recognition network or inference network, whereas the
inferencenetwork decoderisalsocalleda generator.
generator Another interpretation of PCA is related to information theory. We can
think of the code as a smaller or compressed version of the original data
point. When we reconstruct our original data using the code, we do not
get the exact data point back, but a slightly distorted or noisy version
Thecodeisa of it. This means that our compression is “lossy”. Intuitively, we want
compressedversion to maximize the correlation between the original data and the lower-

oftheoriginaldata.

dimensionalcode.Moreformally,thisisrelatedtothemutualinformation.
Wewouldthengetthesamesolutionto PCAwediscussedin Section10.3
bymaximizingthemutualinformation,acoreconceptininformationthe-
ory(Mac Kay,2003).
In our discussion on PPCA, we assumed that the parameters of the
model, i.e., B,µ, and the likelihood parameter σ2, are known. Tipping
and Bishop(1999)describehowtoderivemaximumlikelihoodestimates
for these parameters in the PPCA setting (note that we use a different
notationinthischapter).Themaximumlikelihoodparameters,whenpro-

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

10.8Further Reading 345
jecting D-dimensionaldataontoan M-dimensionalsubspace,are

1 (cid:88)
µ= x, (10.77)
ML N n

$$
n=1
$$

$$
BML = T (\Lambda \sigma_{2}I)12 R , −
$$ ((10.78))

$$
1 (cid:88) \sigma_{2} = \lambda , ML D M j
$$ ((10.79))

− j=M+1
where T RD×M contains M eigenvectorsofthedatacovariancematrix, Thematrix Λ − σ2I

Λ = diag(∈λ ,...,λ ) RM×M isadiagonalmatrixwiththeeigenvalues in(10.78)is

$$
1 M
$$

associated with the principal∈ axes on its diagonal, and R RM×M is guaranteedtobe
∈ positivesemidefinite
an arbitrary orthogonal matrix. The maximum likelihood solution B is

ML asthesmallest

unique up to an arbitrary orthogonal transformation, e.g., we can right- eigenvalueofthe
multiply B with any rotation matrix R so that (10.78) essentially is a datacovariance

singularvaluedecomposition(see Section4.5).Anoutlineoftheproofis matrixisbounded

givenby Tippingand Bishop(1999).

noisevariance σ2.

The maximum likelihood estimate for µ given in (10.77) is the sample
mean of the data. The maximum likelihood estimator for the observation
noise variance σ2 given in (10.79) is the average variance in the orthog-
onalcomplementoftheprincipalsubspace,i.e.,theaverageleftovervari-
ance that we cannot capture with the first M principal components is
treatedasobservationnoise.
In the noise-free limit where σ 0, PPCA and PCA provide identical
→
solutions: Since the data covariance matrix S is symmetric, it can be di-
agonalized (see Section 4.4), i.e., there exists a matrix T of eigenvectors
of S sothat
S = T ΛT −1 . (10.80)
Inthe PPCAmodel,thedatacovariancematrixisthecovariancematrixof
the Gaussianlikelihood p(x B, µ,σ2),whichis BB(cid:62)+σ2I,see(10.70b).
For σ 0, we obtain BB(cid:62)| so that this data covariance must equal the
→
PCAdatacovariance(anditsfactorizationgivenin(10.80))sothat
Cov[ ] = T ΛT −1 = BB(cid:62) B = T Λ12 R , (10.81)
X ⇐⇒
i.e., we obtain the maximum likelihood estimate in (10.78) for σ = 0.
From (10.78) and (10.80), it becomes clear that (P)PCA performs a de-
compositionofthedatacovariancematrix.
In a streaming setting, where data arrives sequentially, it is recom-
mendedtousetheiterativeexpectationmaximization(EM)algorithmfor
maximumlikelihoodestimation(Roweis,1998).
To determine the dimensionality of the latent variables (the length of
thecode,thedimensionalityofthelower-dimensionalsubspaceontowhich
we project the data), Gavish and Donoho (2014) suggest the heuristic
that, if we can estimate the noise variance σ2 of the data, we should

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

346 Dimensionality Reductionwith Principal Component Analysis

discard all singular values smaller than 4σ√ D. Alternatively, we can use

$$
3
$$

(nested) cross-validation (Section 8.6.1) or Bayesian model selection cri-
teria (discussed in Section 8.6.2) to determine a good estimate of the
intrinsicdimensionalityofthedata(Minka,2001b).
Similartoourdiscussiononlinearregressionin Chapter9,wecanplace
a prior distribution on the parameters of the model and integrate them
out. By doing so, we (a) avoid point estimates of the parameters and the
issues that come with these point estimates (see Section 8.6) and (b) al-
lowforanautomaticselectionoftheappropriatedimensionality M ofthe
Bayesian PCA latentspace.Inthis Bayesian PCA,whichwasproposedby Bishop(1999),
a prior p(µ,B,σ2) is placed on the model parameters. The generative
processallowsustointegratethemodelparametersoutinsteadofcondi-
tioningonthem,whichaddressesoverfittingissues.Sincethisintegration
isanalyticallyintractable,Bishop(1999)proposestouseapproximatein-
ference methods, such as MCMC or variational inference. We refer to the
workby Gilksetal.(1996)and Bleietal.(2017)formoredetailsonthese
approximateinferencetechniques.
(cid:0)
In PPCA, we considered the linear model p(x z ) = x Bz +

(cid:1) (cid:0) (cid:1) | N |
µ, σ2I with prior p(z ) = 0, I , where all observation dimensions

N
are affected by the same amount of noise. If we allow each observation
factoranalysis dimension d to have a different variance σ2, we obtain factor analysis

(FA) (Spearman, 1904; Bartholomew et al., 2011). This means that FA
gives the likelihood some more flexibility than PPCA, but still forces the
Anoverlyflexible data to be explained by the model parameters B, µ.However, FA no
likelihoodwouldbe longer allows for a closed-form maximum likelihood solution so that we

abletoexplainmore

need to use an iterative scheme, such as the expectation maximization

thanjustthenoise.

algorithm, to estimate the model parameters. While in PPCA all station-
ary points are global optima, this no longer holds for FA. Compared to
PPCA,FAdoesnotchangeifwescalethedata,butitdoesreturndifferent
solutionsifwerotatethedata.
independent An algorithm that is also closely related to PCA is independent com-
componentanalysis ponent analysis (ICA (Hyvarinen et al., 2001)). Starting again with the
(cid:0) (cid:1)
ICA latent-variable perspective p(x z ) = x Bz + µ, σ2I we now

| N |
change the prior on z to non-Gaussian distributions. ICA can be used

blind-source for blind-source separation. Imagine you are in a busy train station with
separation many people talking. Your ears play the role of microphones, and they
linearlymixdifferentspeechsignalsinthetrainstation.Thegoalofblind-
sourceseparationistoidentifytheconstituentpartsofthemixedsignals.
As discussed previously in the context of maximum likelihood estimation
for PPCA,theoriginal PCAsolutionisinvarianttoanyrotation.Therefore,
PCA can identify the best lower-dimensional subspace in which the sig-
nals live, but not the signals themselves (Murphy, 2012). ICA addresses
this issue by modifying the prior distribution p(z) on the latent sources

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

10.8Further Reading 347
to require non-Gaussian priors p(z). We refer to the books by Hyvarinen
etal.(2001)and Murphy(2012)formoredetailson ICA.
PCA,factoranalysis,and ICAarethreeexamplesfordimensionalityre-
ductionwithlinearmodels.Cunninghamand Ghahramani(2015)provide
abroadersurveyoflineardimensionalityreduction.
The (P)PCA model we discussed here allows for several important ex-
tensions. In Section 10.5, we explained how to do PCA when the in-
put dimensionality D is significantly greater than the number N of data
points.Byexploitingtheinsightthat PCAcanbeperformedbycomputing
(many)innerproducts,thisideacanbepushedtotheextremebyconsid-
ering infinite-dimensional features. The kernel trick is the basis of kernel kerneltrick
PCA and allows us to implicitly compute inner products between infinite- kernel PCA
dimensionalfeatures(Scho¨lkopfetal.,1998;Scho¨lkopfand Smola,2002).
There are nonlinear dimensionality reduction techniques that are de-
rived from PCA (Burges (2010) provides a good overview). The auto-
encoder perspective of PCA that we discussed previously in this section
can be used to render PCA as a special case of a deep auto-encoder. In the deepauto-encoder
deep auto-encoder, both the encoder and the decoder are represented by
multilayer feedforward neural networks, which themselves are nonlinear
mappings.Ifwesettheactivationfunctionsintheseneuralnetworkstobe
theidentity,themodelbecomesequivalentto PCA.Adifferentapproachto
nonlinear dimensionality reduction is the Gaussian process latent-variable Gaussianprocess
model (GP-LVM)proposedby Lawrence(2005).The GP-LVMstartsoffwith latent-variable

the latent-variable perspective that we used to derive PPCA and replaces

GP-LVM

thelinearrelationshipbetweenthelatentvariables z andtheobservations
x with a Gaussian process (GP). Instead of estimating the parameters of
themapping(aswedoin PPCA),the GP-LVMmarginalizesoutthemodel
parameters and makes point estimates of the latent variables z. Similar
to Bayesian PCA, the Bayesian GP-LVM proposed by Titsias and Lawrence Bayesian GP-LVM
(2010)maintainsadistributiononthelatentvariables z andusesapprox-
imateinferencetointegratethemoutaswell.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

## 11 Density Estimation with Gaussian Mixture Models

### 0.20 before updating the p(x)0.20 p(x) 0.15

$$
mixtureweights; 0.15 (b)GMMafter 0.10 0.10
$$

### updatingthe 0.05 0.05 mixtureweights 0.00 0.00 whileretainingthe −4 −2 0 2 4 6 8 −4 −2 0 2 4 6 8 x x

means and
(a) GMM density and individual components (b) GMM density and individual components
variances. Note the
prior to updating the mixture weights. after updating the mixture weights.
different scales of

the vertical axes. In our running example from Figure 11.3, the mixture weights are up￾
dated as follows:
π1 : 1 → 0.29 (11.50)

$$
3
$$

$$
\pi_{2} : 1 \rightarrow 0.29
$$ ((11.51))

$$
3
$$

$$
\pi_{3} : 1 \rightarrow 0.42
$$ ((11.52))

$$
3
$$

Here we see that the third component gets more weight/importance,
while the other components become slightly less important. Figure 11.7
illustrates the effect of updating the mixture weights. Figure 11.7(a) is
identical to Figure 11.6(b) and shows the GMM density and its individual
components prior to updating the mixture weights. Figure 11.7(b) shows
the GMM density after updating the mixture weights.
Overall, having updated the means, the variances, and the weights
once, we obtain the GMM shown in Figure 11.7(b). Compared with the
initialization shown in Figure 11.3, we can see that the parameter updates
caused the GMM density to shift some of its mass toward the data points.
After updating the means, variances, and weights once, the GMM fit
in Figure 11.7(b) is already remarkably better than its initialization from
Figure 11.3. This is also evidenced by the log-likelihood values, which in￾
creased from 28.3 (initialization) to 14.4 after one complete update cycle.

11.3 EM Algorithm

Unfortunately, the updates in (11.20), (11.30), and (11.42) do not consti￾
tute a closed-form solution for the updates of the parameters µk Σk, πk
,
of the mixture model because the responsibilities rnk depend on those pa￾
rameters in a complex way. However, the results suggest a simple iterative
scheme for finding a solution to the parameters estimation problem via
EM algorithm maximum likelihood. The expectation maximization algorithm (EM algo￾

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

11.3EMAlgorithm 361
rithm) was proposed by Dempster et al. (1977) and is a general iterative
schemeforlearningparameters(maximumlikelihoodor MAP)inmixture
modelsand,moregenerally,latent-variablemodels.
Inourexampleofthe Gaussianmixturemodel,wechooseinitialvalues
for µ ,Σ ,π andalternateuntilconvergencebetween

E-step: Evaluate the responsibilities r (posterior probability of data

point n belongingtomixturecomponent k).
M-step: Use the updated responsibilities to reestimate the parameters
µ ,Σ ,π .

Everystepinthe EMalgorithmincreasesthelog-likelihoodfunction(Neal
and Hinton, 1999). For convergence, we can check the log-likelihood or
the parameters directly. A concrete instantiation of the EM algorithm for
estimatingtheparametersofa GMMisasfollows:
1. Initialize µ ,Σ ,π .

2. E-step: Evaluate responsibilities r for every data point x using cur-

nk n

rentparameters π ,µ ,Σ :

(cid:0) (cid:1)
π x µ,Σ
r = k N n| k k . (11.53)
nk (cid:80) (cid:0) (cid:1)
π x µ,Σ

jjN n| jj

3. M-step: Reestimate parameters π ,µ ,Σ using the current responsi-

bilitiesr (from E-step):

1 (cid:88)
µ = r x , (11.54)

kN nkn k n=1 N

1 (cid:88)
Σ = r (x µ)(x µ)(cid:62), (11.55)

kN nk n− k n− kk n=1

Nπ = k. (11.56) kN

**Definition (Example 11):**
Example 11.6 (GMM Fit)

Figure11.8 EM

0.30 π1N(x|µ1,σ12) 28 algorithmappliedto
0.25 ππ GMMdensity23NN((xx||µµ23,σ,σ2322)) doohil2624 the GMMfrom Figure11.2.(a)
)x(p000...201510 ekil-golevitag222018 Final GMMfit;(b)negativelog-likelihoodasa
0.05 e N16 functionofthe EM

$$
0.00 14 −5 0 x_{5} 10 15 0 1 2Iteration_{3} 4 5
$$

(a)Final GMMfit.Afterfiveiterations,the EM (b)Negativelog-likelihoodasafunctionofthe
algorithmconvergesandreturnsthis GMM. EMiterations.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

362 Density Estimationwith Gaussian Mixture Models

Figure11.9 10

Illustrationofthe 104
d
EMalgorithmfor5 oo
h
fittinga Gaussian ilek
il
mixturemodelwith x20 -go

threecomponentsto lev6×103

atwo-dimensional itag

dataset.(a)Dataset; −5 e N
(b)negative 10 4×103
log-likelihood −−10 −5 x01 5 10 0 20EMiteration40 60
(lowerisbetter)as
(a)Dataset. (b)Negativelog-likelihood.
afunctionofthe EM
iterations.Thered
10 10
dotsindicatethe
iterationsforwhich
5 5
themixture
componentsofthe

corresponding GMM x2 0 x2 0

fitsareshownin(c)
through(f).The −5 −5
yellowdiscsindicate
themeansofthe −1010 5 0 5 10 −1010 5 0 5 10
Gaussianmixture − − x1 − − x1
components. (c)EMinitialization. (d)EMafteroneiteration.
Figure11.10(a)
showsthefinal10 10
GMMfit.
5 5

x2 0 x2 0

5 5
− −
10 10
−10 5 0 5 10 −10 5 0 5 10
− − x1 − − x1
(e)EMafter 10 iterations. (f)EMafter 62 iterations.

Whenwerun EMonourexamplefrom Figure11.3,weobtainthefinal
result shown in Figure 11.8(a) after five iterations, and Figure 11.8(b)
shows how the negative log-likelihood evolves as a function of the EM
iterations.Thefinal GMMisgivenas
(cid:0) (cid:1) (cid:0) (cid:1)
p(x) = 0.29 x 2.75, 0.06 +0.28 x 0.50, 0.25
N |− N |− (11.57)
(cid:0) (cid:1)
+0.43 x 3.64, 1.63 .
N |

We applied the EM algorithm to the two-dimensional dataset shown
in Figure 11.1 with K = 3 mixture components. Figure 11.9 illustrates
some steps of the EM algorithm and shows the negative log-likelihood as
a function of the EM iteration (Figure 11.9(b)). Figure 11.10(a) shows

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

11.4Latent-Variable Perspective 363

6 6 Figure11.10GMM

fitand
4 4
responsibilities
2 2 when EMconverges.

x20 x20 (a)GMMfitwhen

EMconverges;
2 2
− − (b)eachdatapoint
4 4 iscoloredaccording
− −
tothe
6 6
− −5 x01 5 − −5 x01 5 responsibilitiesof
themixture
(a)GMMfitafter 62 iterations. (b)Datasetcoloredaccordingtotherespon-
components.
sibilitiesofthemixturecomponents.

the corresponding final GMM fit. Figure 11.10(b) visualizes the final re-
sponsibilitiesofthemixturecomponentsforthedatapoints.Thedatasetis
coloredaccordingtotheresponsibilitiesofthemixturecomponentswhen
EM converges. While a single mixture component is clearly responsible
for the data on the left, the overlap of the two data clusters on the right
could have been generated by two mixture components. It becomes clear
that there are data points that cannot be uniquely assigned to a single
component (either blue or yellow), such that the responsibilities of these
twoclustersforthosepointsarearound 0.5.

11.4 Latent-Variable Perspective

Wecanlookatthe GMMfromtheperspectiveofadiscretelatent-variable
model, i.e., where the latent variable z can attain only a finite set of val-
ues.Thisisincontrastto PCA,wherethelatentvariableswerecontinuous-
valuednumbersin RM.
The advantages of the probabilistic perspective are that (i) it will jus-
tifysomeadhocdecisionswemadeintheprevioussections,(ii)itallows
for a concrete interpretation of the responsibilities as posterior probabil-
ities, and (iii) the iterative algorithm for updating the model parameters
can be derived in a principled manner as the EM algorithm for maximum
likelihoodparameterestimationinlatent-variablemodels.

11.4.1 Generative Process and Probabilistic Model

Toderivetheprobabilisticmodelfor GMMs,itisusefultothinkaboutthe
generativeprocess,i.e.,theprocessthatallowsustogeneratedata,using
aprobabilisticmodel.
We assume a mixture model with K components and that a data point
x can be generated by exactly one mixture component. We introduce a
binaryindicatorvariable z 0, 1 withtwostates(see Section6.2)that

∈{ }
indicates whether the kth mixture component generated that data point

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

364 Density Estimationwith Gaussian Mixture Models
sothat
(cid:0) (cid:1)
p(x z =1)= x µ , Σ . (11.58)
|k N | k k
We define z := [z ,...,z ](cid:62) RK as a probability vector consisting of

$$
1 K
$$

∈
K 1 many 0sandexactlyone 1.Forexample,for K = 3,avalid z would
−
be z = [z ,z ,z ](cid:62) = [0,1,0](cid:62), which would select the second mixture

$$
1 2 3
$$

componentsince z = 1.

$$
2
$$

Remark. Sometimes this kind of probability distribution is called “multi-
noulli”, a generalization of the Bernoulli distribution to more than two
values(Murphy,2012).
♦
one-hotencoding The properties of z imply that (cid:80)Kk=1 zk = 1. Therefore, z is a one-hot
1-of-K encoding (also: 1-of-K representation).
representation Thus far, we assumed that the indicator variables z are known. How-

ever,inpractice,thisisnotthecase,andweplaceapriordistribution

(cid:88)
p(z) = π = [π ,...,π ](cid:62) , π = 1 , (11.59)

$$
1 K k k=1
$$

onthelatentvariable z.Thenthe kthentry
π =p(z =1) (11.60)

of this probability vector describes the probability that the kth mixture

Figure11.11 componentgenerateddatapointx.

Graphicalmodelfor

Remark (Samplingfroma GMM). Theconstructionofthislatent-variable

a GMMwithasingle

model (see the corresponding graphical model in Figure 11.11) lends it-

selftoaverysimplesamplingprocedure(generativeprocess)togenerate
π
data:
z 1. Sample z(i) p(z).
∼
2. Sample x(i) p(x z(i) = 1).
∼ |
µ
k In the first step, we select a mixture component i (via the one-hot encod-
Σk x ing z) at random according to p(z) = π; in the second step we draw a

k =1,...,K samplefromthecorrespondingmixturecomponent.Whenwediscardthe

samples of the latent variable so that we are left with the x(i), we have
valid samples from the GMM. This kind of sampling, where samples of
random variables depend on samples from the variable’s parents in the
ancestralsampling graphicalmodel,iscalledancestralsampling.
♦
Generally, a probabilistic model is defined by the joint distribution of
the data and the latent variables (see Section 8.4). With the prior p(z)
definedin(11.59)and(11.60)andtheconditional p(x z) from(11.58),
|
weobtainall K componentsofthisjointdistributionvia
(cid:0) (cid:1)
p(x,z = 1) = p(x z = 1)p(z = 1) = π x µ , Σ (11.61)

k |k kkN | kk

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

11.4Latent-Variable Perspective 365
for k = 1,...,K,sothat
   (cid:0) (cid:1)
p(x,z =1) π x µ , Σ

$$
1 1N | 1 1
$$

. .
p(x, z) =  ..  =  ..  , (11.62)
(cid:0) (cid:1)
p(x,z =1) π x µ ,Σ

K KN | KK

whichfullyspecifiestheprobabilisticmodel.

11.4.2 Likelihood

To obtain the likelihood p(x θ) in a latent-variable model, we need to
|
marginalize out the latent variables (see Section 8.4.3). In our case, this
can be done by summing out all latent variables from the joint p(x,z)
in(11.62)sothat
(cid:88)
p(x θ) = p(x θ, z)p(z θ) , θ := µ , Σ ,π : k = 1,...,K .
| | | {kkk }

(11.63)
Wenowexplicitlyconditionontheparameters θ oftheprobabilisticmodel,
whichwepreviouslyomitted.In(11.63),wesumoverall K possibleone-
(cid:80)
hot encodings of z, which is denoted by . Since there is only a single

nonzero single entry in each z there are only K possible configurations/
settingsof z.Forexample,if K = 3,then z canhavetheconfigurations
     
1 0 0
0, 1, 0 . (11.64)
0 0 1
Summing over all possible configurations of z in (11.63) is equivalent to
lookingatthenonzeroentryofthe z-vectorandwriting
(cid:88)
p(x θ) = p(x θ, z)p(z θ) (11.65a)
| | |

(cid:88)
= p(x θ,z =1)p(z =1 θ) (11.65b)

| |

$$
k=1
$$

sothatthedesiredmarginaldistributionisgivenas

p(x θ) (11.65b)= (cid:88) p(x θ,z = 1)p(z = 1 θ) (11.66a)

| | |

$$
k=1 K
$$

(cid:88)(cid:0) (cid:1)
= π x µ,Σ , (11.66b)

$$
kN | kk k=1
$$

whichweidentifyasthe GMMmodelfrom(11.3).Givenadataset ,we
X
immediatelyobtainthelikelihood

N NK

p( θ) = (cid:89) p(x θ) (11.66b)= (cid:89) (cid:88) π (cid:0)x µ , Σ (cid:1) , (11.67)
X| n| k N n| k k

$$
n=1 n=1 k=1
$$

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

366 Density Estimationwith Gaussian Mixture Models
π

Graphicalmodelfor
a GMMwith N data
points.
z

k Σk xn k =1,...,K n =1,...,N

which is exactly the GMM likelihood from (11.9). Therefore, the latent-
variable model with latent indicators z is an equivalent way of thinking

abouta Gaussianmixturemodel.

11.4.3 Posterior Distribution

Letushaveabrieflookattheposteriordistributiononthelatentvariable
z.Accordingto Bayes’theorem,theposteriorofthe kthcomponenthaving
generateddatapoint x
p(z = 1)p(x z = 1)
p(z =1 x)= k | k , (11.68)
k | p(x)
where the marginal p(x) is given in (11.66b). This yields the posterior
distributionforthe kthindicatorvariable z

(cid:0) (cid:1)
p(z =1)p(x z =1) π x µ , Σ
p(z =1 x)= k | k = k N | k k ,
k | (cid:80)K p(z =1)p(x z =1) (cid:80)K π (cid:0)x µ , Σ (cid:1)

j=1 j | j j=1 jN | jj

(11.69)
which we identify as the responsibility of the kth mixture component for
datapoint x.Notethatweomittedtheexplicitconditioningonthe GMM
parameters π , µ , Σ where k = 1,...,K.

11.4.4 Extension to a Full Dataset

Thus far, we have only discussed the case where the dataset consists only
of a single data point x. However, the concepts of the prior and posterior
canbedirectlyextendedtothecaseof N datapoints := x ,...,x .

$$
1 N
$$

X{ }
Intheprobabilisticinterpretationofthe GMM,everydatapointx pos-

sessesitsownlatentvariable
z =[z ,...,z ](cid:62) RK. (11.70)

$$
n n_{1} n K
$$

∈
Previously (when we only considered a single data point x), we omitted
theindex n,butnowthisbecomesimportant.

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

11.4Latent-Variable Perspective 367
We share the same prior distribution π across all latent variables z .

The corresponding graphical model is shown in Figure 11.12, where we
usetheplatenotation.
The conditional distribution p(x ,..., x z ,..., z ) factorizes over

$$
1 N_{1} N
$$

|
thedatapointsandisgivenas

(cid:89)
p(x ,...,x z ,...,z ) = p(x z ). (11.71)

$$
1 N_{1} N nn
$$

| |

$$
n=1
$$

To obtain the posterior distribution p(z = 1 x ), we follow the same

nk n

|
reasoningasin Section11.4.3andapply Bayes’theoremtoobtain
p(x z = 1)p(z = 1)
p(z =1 x )= n| nk nk (11.72a)
nk | n (cid:80)K p(x z =1)p(z =1)

$$
j=1 n| nj nj
$$

(cid:0) (cid:1)
π x µ,Σ
= k N n| k k =r . (11.72b)
(cid:80)K π (cid:0)x µ,Σ(cid:1) nk

$$
j=1 jN n| jj
$$

This means that p(z = 1 x ) is the (posterior) probability that the kth

|
mixture component generated data point x and corresponds to the re-

sponsibility r we introduced in (11.17). Now the responsibilities also

have not only an intuitive but also a mathematically justified interpreta-
tionasposteriorprobabilities.

11.4.5 EM Algorithm Revisited

The EMalgorithmthatweintroducedasaniterativeschemeformaximum
likelihood estimation can be derived in a principled way from the latent-

$$
variableperspective.Givenacurrentsetting \theta(t) ofmodelparameters,the
$$

E-stepcalculatestheexpectedlog-likelihood
Q(θ θ(t)) = E [log p(x, z θ)] (11.73a)

| z |x,θ(t) |

(cid:90)
= log p(x, z θ)p(z x, θ(t))dz , (11.73b)
| |
wheretheexpectationof log p(x, z θ) istakenwithrespecttotheposte-
|
rior p(z x, θ(t)) ofthelatentvariables.The M-stepselectsanupdatedset
|

$$
ofmodelparameters \theta(t+1) bymaximizing(11.73b).
$$

Although an EM iteration does increase the log-likelihood, there are
no guarantees that EM converges to the maximum likelihood solution.
It is possible that the EM algorithm converges to a local maximum of
the log-likelihood. Different initializations of the parameters θ could be
used in multiple EM runs to reduce the risk of ending up in a bad local
optimum.Wedonotgointofurtherdetailshere,butrefertotheexcellent
expositionsby Rogersand Girolami(2016)and Bishop(2006).

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

368 Density Estimationwith Gaussian Mixture Models

11.5 Further Reading

The GMM can be considered a generative model in the sense that it is
straightforward to generate new data using ancestral sampling (Bishop,
2006). For given GMM parameters π , µ , Σ , k = 1,...,K, we sample

an index k from the probability vector [π ,...,π ](cid:62) and then sample a

$$
1 K
$$

(cid:0) (cid:1)
datapoint x µ , Σ .Ifwerepeatthis N times,weobtainadataset
∼N k k
thathasbeengeneratedbya GMM.Figure11.1wasgeneratedusingthis
procedure.
Throughout this chapter, we assumed that the number of components
K isknown.Inpractice,thisisoftennotthecase.However,wecoulduse
nestedcross-validation,asdiscussedin Section8.6.1,tofindgoodmodels.
Gaussianmixturemodelsarecloselyrelatedtothe K-meansclustering
algorithm. K-means also uses the EM algorithm to assign data points to
clusters. If we treat the means in the GMM as cluster centers and ignore
the covariances (or set them to I), we arrive at K-means. As also nicely
describedby Mac Kay(2003), K-meansmakesa“hard”assignmentofdata
points to cluster centers µ , whereas a GMM makes a “soft” assignment

viatheresponsibilities.
Weonlytoucheduponthelatent-variableperspectiveof GMMsandthe
EMalgorithm.Notethat EMcanbeusedforparameterlearningingeneral
latent-variable models, e.g., nonlinear state-space models (Ghahramani
and Roweis,1999;Roweisand Ghahramani,1999)andforreinforcement
learningasdiscussedby Barber(2012).Therefore,thelatent-variableper-
spective of a GMM is useful to derive the corresponding EM algorithm in
aprincipledway(Bishop,2006;Barber,2012;Murphy,2012).
We only discussed maximum likelihood estimation (via the EM algo-
rithm)forfinding GMMparameters.Thestandardcriticismsofmaximum
likelihoodalsoapplyhere:
As in linear regression, maximum likelihood can suffer from severe
overfitting. In the GMM case, this happens when the mean of a mix-
turecomponentisidenticaltoadatapointandthecovariancetendsto
0. Then, the likelihood approaches infinity. Bishop (2006) and Barber
(2012)discussthisissueindetail.
We only obtain a point estimate of the parameters π , µ , Σ for k =

1,...,K, which does not give any indication of uncertainty in the pa-
rametervalues.ABayesianapproachwouldplaceapriorontheparam-
eters,whichcanbeusedtoobtainaposteriordistributionontheparam-
eters.Thisposteriorallowsustocomputethemodelevidence(marginal
likelihood),whichcanbeusedformodelcomparison,whichgivesusa
principled way to determine the number of mixture components. Un-
fortunately,closed-forminferenceisnotpossibleinthissettingbecause
there is no conjugate prior for this model. However, approximations,
such as variational inference, can be used to obtain an approximate
posterior(Bishop,2006).

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

11.5Further Reading 369

$$
0.30 Figure_{11}.13
$$

| col_0 | col_1 | col_2 | col_3 | col_4 | col_5 | col_6 | col_7 | col_8 | col_9 | col_10 | col_11 | col_12 | col_13 | col_14 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |


In this chapter, we discussed mixture models for density estimation. singlebin.
Thereisaplethoraofdensityestimationtechniquesavailable.Inpractice,
weoftenusehistogramsandkerneldensityestimation. histogram
Histograms provide a nonparametric way to represent continuous den-
sities and have been proposed by Pearson (1895). A histogram is con-
structedby“binning”thedataspaceandcount,howmanydatapointsfall
intoeachbin.Thenabarisdrawnatthecenterofeachbin,andtheheight
ofthebarisproportionaltothenumberofdatapointswithinthatbin.The
bin size is a critical hyperparameter, and a bad choice can lead to overfit-
ting and underfitting. Cross-validation, as discussed in Section 8.2.4, can
beusedtodetermineagoodbinsize. kerneldensity
Kerneldensityestimation,independentlyproposedby Rosenblatt(1956) estimation
and Parzen (1962), is a nonparametric way for density estimation. Given
N i.i.d. samples, the kernel density estimator represents the underlying
distributionas
N(cid:18) (cid:19)
p(x) = 1 (cid:88) k x − xn , (11.74)
Nh h

$$
n=1
$$

where k isakernelfunction,i.e.,anonnegativefunctionthatintegratesto
1 and h > 0 is a smoothing/bandwidth parameter, which plays a similar
role as the bin size in histograms. Note that we place a kernel on every
single data point x in the dataset. Commonly used kernel functions are

theuniformdistributionandthe Gaussiandistribution.Kerneldensityesti-
matesarecloselyrelatedtohistograms,butbychoosingasuitablekernel,
we can guarantee smoothness of the density estimate. Figure 11.13 illus-
trates the difference between a histogram and a kernel density estimator
(witha Gaussian-shapedkernel)foragivendatasetof 250 datapoints.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

## 12 Classification with Support Vector Machines

### .

theequationin3D.
Positive
(b)Foreaseof

### . .

drawing,welookat
0Negative thehyperplaneedge
on.
(a)Separatinghyperplanein3D (b)Projectionofthesettingin(a)onto
aplane

where the second line is obtained by the linearity of the inner product
(Section 3.2). Since we have chosen x and x to be on the hyperplane,

this implies that f(x ) = 0 and f(x ) = 0 and hence w, x x = 0.

a b ab

(cid:104) −(cid:105)
Recall that two vectors are orthogonal when their inner product is zero. w isorthogonalto
Therefore,weobtainthat w isorthogonaltoanyvectoronthehyperplane. anyvectoronthe

Remark. Recall from Chapter 2 that we can think of vectors in different
ways. In this chapter, we think of the parameter vector w as an arrow
indicating a direction, i.e., we consider w to be a geometric vector. In
contrast, we think of the example vector x as a data point (as indicated
by its coordinates), i.e., we consider x to be the coordinates of a vector
withrespecttothestandardbasis.
♦
When presented with a test example, we classify the example as pos-
itive or negative depending on the side of the hyperplane on which it
occurs.Notethat(12.3)notonlydefinesahyperplane;itadditionallyde-
fines a direction. In other words, it defines the positive and negative side
of the hyperplane. Therefore, to classify a test example x , we calcu-

$$
test
$$

late the value of the function f(x ) and classify the example as +1 if

$$
test
$$

f(x ) (cid:62) 0 and 1 otherwise. Thinking geometrically, the positive ex-

$$
test
$$

−
ampleslie“above”thehyperplaneandthenegativeexamples“below”the
hyperplane.
When training the classifier, we want to ensure that the examples with
positivelabelsareonthepositivesideofthehyperplane,i.e.,
w, x + b (cid:62) 0 when y = +1 (12.5)

(cid:104) (cid:105)
andtheexampleswithnegativelabelsareonthenegativeside,i.e.,
w,x +b<0 when y = 1. (12.6)

(cid:104)(cid:105) −
Refer to Figure 12.2 for a geometric intuition of positive and negative
examples.Thesetwoconditionsareoftenpresentedinasingleequation
y ( w, x + b) (cid:62) 0 . (12.7)

(cid:104) (cid:105)
Equation(12.7)isequivalentto(12.5)and(12.6)whenwemultiplyboth
sidesof(12.5)and(12.6)with y = 1 and y = 1,respectively.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

374 Classificationwith Support Vector Machines

Possibleseparating
hyperplanes.There
aremanylinear
classifiers(green
lines)thatseparate

orangecrossesfrom )2(x

x(1)

12.2 Primal Support Vector Machine

Based on the concept of distances from points to a hyperplane, we now
are in a position to discuss the support vector machine. For a dataset
(x ,y ),...,(x ,y ) thatislinearlyseparable,wehaveinfinitelymany

$$
1 1 N N
$$

{ }
candidate hyperplanes (refer to Figure 12.3), and therefore classifiers,
thatsolveourclassificationproblemwithoutany(training)errors.Tofind
a unique solution, one idea is to choose the separating hyperplane that
maximizes the margin between the positive and negative examples. In
otherwords,wewantthepositiveandnegativeexamplestobeseparated
Aclassifierwith byalargemargin(Section12.2.1).Inthefollowing,wecomputethedis-
largemarginturns tance between an example and a hyperplane to derive the margin. Recall

outtogeneralize

that the closest point on the hyperplane to a given point (example x ) is

n
well(Steinwartand

obtainedbytheorthogonalprojection(Section3.8).

Christmann,2008).

12.2.1 Concept of the Margin

margin The concept of the margin is intuitively simple: It is the distance of the
Therecouldbetwo separating hyperplane to the closest examples in the dataset, assuming
ormoreclosest that the dataset is linearly separable. However, when trying to formalize

thisdistance,thereisatechnicalwrinklethatmaybeconfusing.Thetech-

nical wrinkle is that we need to define a scale at which to measure the
distance.Apotentialscaleistoconsiderthescaleofthedata,i.e.,theraw
values of x . There are problems with this, as we could change the units

of measurement of x and change the values in x , and, hence, change

thedistancetothehyperplane.Aswewillseeshortly,wedefinethescale
basedontheequationofthehyperplane(12.3)itself.
Consider a hyperplane w, x + b, and an example x as illustrated in

(cid:104) (cid:105)
Figure 12.4. Without loss of generality, we can consider the example x

to be on the positive side of the hyperplane, i.e., w,x + b > 0. We

(cid:104) (cid:105)
would like to compute the distance r > 0 of x from the hyperplane. We

do so by considering the orthogonal projection (Section 3.8) of x onto

the hyperplane, which we denote by x(cid:48) . Since w is orthogonal to the

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

12.2Primal Support Vector Machine 375

. Figure12.4Vector

r additiontoexpress
w

. distanceto

(cid:48)a hyperplane:
xa = x(cid:48)a + r(cid:107)ww(cid:107).

### .

0

hyperplane,weknowthatthedistance r isjustascalingofthisvector w.
If the length of w is known, then we can use this scaling factor r factor
to work out the absolute distance between x and x(cid:48) . For convenience,

we choose to use a vector of unit length (its norm is 1) and obtain this
by dividing w by its norm, w . Using vector addition (Section 2.4), we

(cid:107)w(cid:107)

obtain
w
x =x(cid:48) +r . (12.8)

(cid:107) (cid:107)
Another way of thinking about r is that it is the coordinate of x in the

subspacespannedby w/ w .Wehavenowexpressedthedistanceof x

(cid:107) (cid:107)
from the hyperplane as r, and if we choose x to be the point closest to

thehyperplane,thisdistance r isthemargin.
Recall that we would like the positive examples to be further than r
from the hyperplane, and the negative examples to be further than dis-
tance r (in the negative direction) from the hyperplane. Analogously to
the combination of (12.5) and (12.6) into (12.7), we formulate this ob-
jectiveas
y ( w, x + b) (cid:62) r. (12.9)

(cid:104) (cid:105)
In other words, we combine the requirements that examples are at least
r away from the hyperplane (in the positive and negative direction) into
onesingleinequality.
Since we are interested only in the direction, we add an assumption to
our model that the parameter vector w is of unit length, i.e., w = 1,
(cid:107) (cid:107)
where we use the Euclidean norm w = √w(cid:62)w (Section 3.1). This Wewillseeother
(cid:107) (cid:107)
assumption also allows a more intuitive interpretation of the distance r choicesofinner

(12.8)sinceitisthescalingfactorofavectoroflength 1.

(Section3.2)in

Remark. A reader familiar with other presentations of the margin would Section12.4.
notice that our definition of w = 1 is different from the standard
(cid:107) (cid:107)
presentation if the SVM was the one provided by Scho¨lkopf and Smola
(2002), for example. In Section 12.2.3, we will show the equivalence of
bothapproaches.
♦
Collectingthethreerequirementsintoasingleconstrainedoptimization

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

376 Classificationwith Support Vector Machines

Figure12.5 .

Derivationofthe r
w

margin:r= 1 . .
(cid:107)w(cid:107) x
(cid:48)a

(cid:104)w
,
(cid:104)w x
,x (cid:105)+
(cid:105)+ b

=

b
= 1
0

problem,weobtaintheobjective
max r

w,b,r (cid:124)(cid:123)(cid:122)(cid:125)
margin

(12.10)
subjectto y ( w, x + b) (cid:62) r , w = 1 , r > 0 ,

(cid:104) (cid:105) (cid:107)(cid:107)
(cid:124) (cid:123)(cid:122) (cid:125) (cid:124) (cid:123)(cid:122) (cid:125)

datafitting normalization

which says that we want to maximize the margin r while ensuring that
thedataliesonthecorrectsideofthehyperplane.
Remark. Theconceptofthemarginturnsouttobehighlypervasiveinma-
chine learning. It was used by Vladimir Vapnik and Alexey Chervonenkis
to show that when the margin is large, the “complexity” of the function
class is low, and hence learning is possible (Vapnik, 2000). It turns out
that the concept is useful for various different approaches for theoret-
ically analyzing generalization error (Steinwart and Christmann, 2008;
Shalev-Shwartzand Ben-David,2014).
♦

12.2.2 Traditional Derivation of the Margin

Intheprevioussection,wederived(12.10)bymakingtheobservationthat
we are only interested in the direction of w and not its length, leading to
the assumption that w = 1. In this section, we derive the margin max-
(cid:107) (cid:107)
imizationproblembymakingadifferentassumption.Insteadofchoosing
that the parameter vector is normalized, we choose a scale for the data.
Wechoosethisscalesuchthatthevalueofthepredictor w, x + b is 1 at
(cid:104) (cid:105)
Recallthatwe the closest example. Let us also denote the example in the dataset that is
currentlyconsider closesttothehyperplaneby x .

a
linearlyseparable

Figure12.5isidenticalto Figure12.4,exceptthatnowwerescaledthe

axes, such that the example x lies exactly on the margin, i.e., w, x +

(cid:104) (cid:105)
b = 1. Since x(cid:48) is the orthogonal projection of x onto the hyperplane, it

mustbydefinitionlieonthehyperplane,i.e.,
w, x(cid:48) + b = 0 . (12.11)
(cid:104) a(cid:105)

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

12.2Primal Support Vector Machine 377
Bysubstituting(12.8)into(12.11),weobtain
(cid:28) (cid:29)
w
w, x r + b = 0 . (12.12)

− w
(cid:107) (cid:107)
Exploitingthebilinearityoftheinnerproduct(see Section3.2),weget
w, w
w, x + b r(cid:104) (cid:105) = 0 . (12.13)

(cid:104) (cid:105) − w
(cid:107) (cid:107)
Observethatthefirsttermis 1 byourassumptionofscale,i.e., w, x +

(cid:104) (cid:105)
b = 1. From (3.16) in Section 3.1, we know that w, w = w 2. Hence,
(cid:104) (cid:105) (cid:107) (cid:107)
thesecondtermreducesto r w .Usingthesesimplifications,weobtain
(cid:107) (cid:107)
1
r= . (12.14)
w
(cid:107) (cid:107)
This means we derived the distance r in terms of the normal vector w
of the hyperplane. At first glance, this equation is counterintuitive as we Wecanalsothinkof
seem to have derived the distance from the hyperplane in terms of the thedistanceasthe

projectionerrorthat

length of the vector w, but we do not yet know this vector. One way to

think about it is to consider the distance r to be a temporary variable

projecting xa onto

that we only use for this derivation. Therefore, for the rest of this section thehyperplane.
we will denote the distance to the hyperplane by 1 . In Section 12.2.3,

(cid:107)w(cid:107)

we will see that the choice that the margin equals 1 is equivalent to our
previousassumptionof w =1in Section12.2.1.
(cid:107) (cid:107)
Similar to the argument to obtain (12.9), we want the positive and
negativeexamplestobeatleast 1 awayfromthehyperplane,whichyields
thecondition
y ( w,x + b) (cid:62) 1 . (12.15)

(cid:104) (cid:105)
Combining the margin maximization with the fact that examples need to
beonthecorrectsideofthehyperplane(basedontheirlabels)givesus
1
max (12.16)

w,b w

(cid:107) (cid:107)
subjectto y ( w, x + b) (cid:62) 1 forall n = 1,...,N. (12.17)

(cid:104) (cid:105)
Instead of maximizing the reciprocal of the norm as in (12.16), we often
minimize thesquared norm. Wealso often includea constant 1 that does Thesquarednorm

$$
2
$$

not affect the optimal w,b but yields a tidier form when we compute the resultsinaconvex

gradient.Then,ourobjectivebecomes

1 problemforthe
min w2 (12.18)

SVM(Section12.5).

w,b 2(cid:107) (cid:107)
subjectto y ( w, x + b) (cid:62) 1 forall n = 1,...,N . (12.19)

(cid:104) (cid:105)
Equation (12.18) is known as the hard margin SVM. The reason for the hardmargin SVM
expression “hard” is because the formulation does not allow for any vi-
olations of the margin condition. We will see in Section 12.2.4 that this

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

378 Classificationwith Support Vector Machines
“hard” condition can be relaxed to accommodate violations if the data is
notlinearlyseparable.

12.2.3 Why We Can Set the Margin to 1

In Section 12.2.1, we argued that we would like to maximize some value
r,whichrepresentsthedistanceoftheclosestexampletothehyperplane.
In Section 12.2.2, we scaled the data such that the closest example is of
distance 1 tothehyperplane.Inthissection,werelatethetwoderivations,
andshowthattheyareequivalent.

**Theorem (Theorem 12):**
Theorem 12.1. Maximizing the margin r, where we consider normalized

weightsasin (12.10),
max r

w,b,r (cid:124)(cid:123)(cid:122)(cid:125)
margin

(12.20)
subjectto y ( w, x + b) (cid:62) r , w = 1 , r > 0 ,

(cid:104) (cid:105) (cid:107)(cid:107)
(cid:124) (cid:123)(cid:122) (cid:125) (cid:124) (cid:123)(cid:122) (cid:125)

datafitting normalization

isequivalenttoscalingthedata,suchthatthemarginisunity:
1

$$
2
$$

min w
w,b 2(cid:107) (cid:107)
(cid:124) (cid:123)(cid:122) (cid:125)
margin (12.21)
subjectto y ( w,x + b) (cid:62) 1 .

(cid:104) (cid:105)
(cid:124) (cid:123)(cid:122) (cid:125)

*Proof.* Proof Consider (12.20). Since the square is a strictly monotonic trans-
formationfornon-negativearguments,themaximumstaysthesameifwe
consider r2 in the objective. Since w = 1 we can reparametrize the
(cid:107) (cid:107)
equationwithanewweightvector w(cid:48) thatisnotnormalizedbyexplicitly
using w(cid:48) .Weobtain

(cid:107)w(cid:48)(cid:107)

$$
max r_{2}
$$

w(cid:48),b,r

(cid:18)(cid:28)w(cid:48) (cid:29) (cid:19) (12.22)
subjectto y , x + b (cid:62) r, r > 0 .

n w(cid:48) n

(cid:107) (cid:107)
Equation(12.22)explicitlystatesthatthedistance r ispositive.Therefore,

Notethat r> 0 wecandividethefirstconstraintby r,whichyields
becausewe

assumedlinear max r2

w(cid:48),b,r
separability,and

 

(cid:42) (cid:43)
issuetodividebyr.  w(cid:48) b (12.23)
subjectto y  ,x + (cid:62)1, r>0
n w(cid:48) r n r 
 
(cid:124)(cid:107) (cid:123)(cid:122)(cid:107) (cid:125) (cid:124)(cid:123)(cid:122)(cid:125)

w(cid:48)(cid:48) b(cid:48)(cid:48)

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

12.2Primal Support Vector Machine 379

(a)Linearly
separableand
(b)non-linearly
separabledata.

)2(x )2(x

x(1) x(1)

(a)Linearlyseparabledata,withalarge (b)Non-linearlyseparabledata
margin

renamingtheparametersto w(cid:48)(cid:48) and b(cid:48)(cid:48).Since w(cid:48)(cid:48) = w(cid:48) ,rearrangingfor

(cid:107)w(cid:48)(cid:107)r

r gives
(cid:13)(cid:13) w(cid:48) (cid:13)(cid:13) 1 (cid:13)(cid:13) w(cid:48) (cid:13)(cid:13) 1
w(cid:48)(cid:48) =(cid:13) (cid:13)= (cid:13) (cid:13)= . (12.24)
(cid:107) (cid:107) (cid:13) w(cid:48) r(cid:13) r ·(cid:13) w(cid:48) (cid:13) r
(cid:107) (cid:107) (cid:107) (cid:107)
Bysubstitutingthisresultinto(12.23),weobtain
1
max

w(cid:48)(cid:48),b(cid:48)(cid:48) w(cid:48)(cid:48) 2 (12.25)

(cid:107) (cid:107)
subjectto y ( w(cid:48)(cid:48), x + b(cid:48)(cid:48)) (cid:62) 1 .

(cid:104) (cid:105)
Thefinalstepistoobservethatmaximizing 1 yieldsthesamesolution

(cid:107)w(cid:48)(cid:48)(cid:107)2
asminimizing 1 w(cid:48)(cid:48) 2,whichconcludestheproofof Theorem12.1.

$$
2(cid:107) (cid:107)
$$

12.2.4 Soft Margin SVM: Geometric View

In the case where data is not linearly separable, we may wish to allow
some examples to fall within the margin region, or even to be on the
wrongsideofthehyperplaneasillustratedin Figure12.6.
The model that allows for some classification errors is called the soft softmargin SVM
margin SVM.Inthissection,wederivetheresultingoptimizationproblem
using geometric arguments. In Section 12.2.5, we will derive an equiv-
alent optimization problem using the idea of a loss function. Using La-
grange multipliers (Section 7.2), we will derive the dual optimization
problem of the SVM in Section 12.3. This dual optimization problem al-
lowsustoobserveathirdinterpretationofthe SVM:asahyperplanethat
bisects the line between convex hulls corresponding to the positive and
negativedataexamples(Section12.3.2).
Thekeygeometricideaistointroducea slackvariable ξn corresponding slackvariable
toeachexample–labelpair (x ,y ) thatallowsaparticularexampletobe

within the margin or even on the wrong side of the hyperplane (refer to

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

380 Classificationwith Support Vector Machines

Figure12.7 Soft

margin SVMallows .
w

examplestobe
withinthemarginor

onthewrongsideof
thehyperplane.The
slackvariableξ . (cid:104)w
measuresthe x+ (cid:104)w,x
distanceofa ,x(cid:105)+
positiveexample
x+tothepositive (cid:105)+ b=

b
marginhyperplane =1

(cid:104)w,x(cid:105) + b =1 0
when x+ isonthe
wrongside.

Figure 12.7). We subtract the value of ξ from the margin, constraining

ξ to be non-negative. To encourage correct classification of the samples,

weaddξ totheobjective

1 (cid:88)
min w2+C ξ (12.26a)

w,b,ξ 2(cid:107) (cid:107)

$$
n=1
$$

subjectto y ( w,x + b) (cid:62) 1 ξ (12.26b)

nn n

(cid:104) (cid:105) −
ξ (cid:62)0 (12.26c)

for n = 1,...,N.In contrasttothe optimizationproblem(12.18) forthe
softmargin SVM hard margin SVM, this one is called the soft margin SVM. The parameter
C > 0 tradesoffthesizeofthemarginandthetotalamountofslackthat
regularization we have. This parameter is called the regularization parameter since, as
parameter wewillseeinthefollowingsection,themargintermintheobjectivefunc-
tion (12.26a) is a regularization term. The margin term w 2 is called
(cid:107) (cid:107)
regularizer the regularizer, and in many books on numerical optimization, the reg-
ularization parameter is multiplied with this term (Section 8.2.3). This
is in contrast to our formulation in this section. Here a large value of C
implies low regularization, as we give the slack variables larger weight,
hence giving more priority to examples that do not lie on the correct side
Thereare ofthemargin.

Remark. In the formulation of the soft margin SVM (12.26a) w is reg-

parametrizationsof

thisregularization, ularized, but b is not regularized. We can see this by observing that the
whichis regularization term does not contain b. The unregularized term b com-
why(12.26a)isalso plicatestheoreticalanalysis(Steinwartand Christmann,2008,chapter1)

oftenreferredtoas

anddecreasescomputationalefficiency(Fanetal.,2008).

the C-SVM. ♦

12.2.5 Soft Margin SVM: Loss Function View

Let us consider a different approach for deriving the SVM, following the
principle of empirical risk minimization (Section 8.2). For the SVM, we

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

12.2Primal Support Vector Machine 381
choosehyperplanesasthehypothesisclass,thatis
f(x) = w, x + b. (12.27)
(cid:104) (cid:105)
We will see in this section that the margin corresponds to the regulariza-
tion term. The remaining question is, what is the loss function? In con- lossfunction
trast to Chapter 9, where we consider regression problems (the output
of the predictor is a real number), in this chapter, we consider binary
classification problems (the output of the predictor is one of two labels
+1, 1 ). Therefore, the error/loss function for each single example–
{ −}
label pair needs to be appropriate for binary classification. For example,
the squared loss that is used for regression (9.10b) is not suitable for bi-
naryclassification.
Remark. Theideallossfunctionbetweenbinarylabelsistocountthenum-
ber of mismatches between the prediction and the label. This means that
forapredictor f appliedtoanexample x ,wecomparetheoutput f(x )

with the label y . We define the loss to be zero if they match, and one if

they do not match. This is denoted by 1(f(x ) = y ) and is called the

(cid:54)
zero-one loss. Unfortunately, the zero-one loss results in a combinatorial zero-oneloss
optimizationproblemforfindingthebestparameters w,b.Combinatorial
optimization problems (in contrast to continuous optimization problems
discussedin Chapter7)areingeneralmorechallengingtosolve.
♦
Whatisthelossfunctioncorrespondingtothe SVM?Considertheerror
between the output of a predictor f(x ) and the label y . The loss de-

scribes the error that is made on the training data. An equivalent way to
derive(12.26a)istousethehingeloss hingeloss
(cid:96)(t) = max 0, 1 t where t = yf(x) = y( w, x + b) . (12.28)
{ −} (cid:104) (cid:105)
If f(x) is on the correct side (based on the corresponding label y) of the
hyperplane, and further than distance 1, this means that t (cid:62) 1 and the
hinge loss returns a value of zero. If f(x) is on the correct side but too
close to the hyperplane (0 < t < 1), the example x is within the margin,
and the hinge loss returns a positive value. When the example is on the
wrongsideofthehyperplane(t < 0),thehingelossreturnsanevenlarger
value,whichincreaseslinearly.Inotherwords,wepayapenaltyoncewe
are closer than the margin to the hyperplane, even if the prediction is
correct, and the penalty increases linearly. An alternative way to express
thehingelossisbyconsideringitastwolinearpieces
(cid:40)
0 if t(cid:62)1
(cid:96)(t) = , (12.29)
1 t if t<1
−
as illustrated in Figure 12.8. The loss corresponding to the hard margin
SVM12.18isdefinedas
(cid:40)
0 if t(cid:62)1
(cid:96)(t) = . (12.30)
if t < 1
∞

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

382 Classificationwith Support Vector Machines

Figure12.8 The

4
hingelossisa Zero-oneloss

convexupperbound t}

− Hingeloss
ofzero-oneloss.

,0 2

{
x
a

0
2 0 2
−
t

This loss can be interpreted as never allowing any examples inside the
margin.
For a given training set (x ,y ),..., (x ,y ) , we seek to minimize

$$
1 1 N N
$$

{ }
the total loss, while regularizing the objective with (cid:96) -regularization (see

$$
2
$$

Section 8.2.3). Using the hinge loss (12.28) gives us the unconstrained
optimizationproblem

1 (cid:88)
min w 2+C max 0,1 y ( w,x +b) . (12.31)

w,b 2(cid:107) (cid:107) { − (cid:104) (cid:105) }
(cid:124) (cid:123)(cid:122) (cid:125) n=1
(cid:124) (cid:123)(cid:122) (cid:125)

regularizer
errorterm

regularizer Thefirsttermin(12.31)iscalledtheregularizationtermortheregularizer
lossterm (see Section9.2.3),andthesecondtermiscalledthe lossterm orthe error
errorterm term.Recallfrom Section12.2.4thattheterm 1 w 2 arisesdirectlyfrom
2(cid:107) (cid:107)
the margin. In other words, margin maximization can be interpreted as
regularization regularization.
In principle, the unconstrained optimization problem in (12.31) can
be directly solved with (sub-)gradient descent methods as described in
Section7.1.Toseethat(12.31)and(12.26a)areequivalent,observethat
thehingeloss(12.28)essentiallyconsistsoftwolinearparts,asexpressed
in(12.29).Considerthehingelossforasingleexample–labelpair(12.28).
We can equivalently replace minimization of the hinge loss over t with a
minimizationofaslackvariable ξ withtwoconstraints.Inequationform,
minmax 0,1 t (12.32)
t { −}
isequivalentto
min ξ
ξ,t (12.33)
subjectto ξ (cid:62) 0 , ξ (cid:62) 1 t.
−
By substituting this expression into (12.31) and rearranging one of the
constraints,weobtainexactlythesoftmargin SVM(12.26a).
Remark. Letuscontrastourchoiceofthelossfunctioninthissectiontothe
loss function for linear regression in Chapter 9. Recall from Section 9.2.1
that for finding maximum likelihood estimators, we usually minimize the

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

12.3Dual Support Vector Machine 383
negative log-likelihood. Furthermore, since the likelihood term for linear
regressionwith Gaussiannoiseis Gaussian,thenegativelog-likelihoodfor
eachexampleisasquarederrorfunction.Thesquarederrorfunctionisthe
lossfunctionthatisminimizedwhenlookingforthemaximumlikelihood
solution.
♦

12.3 Dual Support Vector Machine

The description of the SVM in the previous sections, in terms of the vari-
ables w and b,isknownastheprimal SVM.Recallthatweconsiderinputs
x RD with D features. Since w is of the same dimension as x, this
∈
means that the number of parameters (the dimension of w) of the opti-
mizationproblemgrowslinearlywiththenumberoffeatures.
In the following, we consider an equivalent optimization problem (the
so-called dual view), which is independent of the number of features. In-
stead, the number of parameters increases with the number of examples
inthetrainingset.Wesawasimilarideaappearin Chapter10,wherewe
expressedthelearningprobleminawaythatdoesnotscalewiththenum-
ber of features. This is useful for problems where we have more features
than the number of examples in the training dataset. The dual SVM also
has the additional advantage that it easily allows kernels to be applied,
as we shall see at the end of this chapter. The word “dual” appears often
in mathematical literature, and in this particular case it refers to convex
duality.Thefollowingsubsectionsareessentiallyanapplicationofconvex
duality,whichwediscussedin Section7.2.

12.3.1 Convex Duality via Lagrange Multipliers

Recall the primal soft margin SVM (12.26a). We call the variables w, b,
and ξ correspondingtotheprimal SVMtheprimalvariables.Weuse αn (cid:62) In Chapter7,we

0 asthe Lagrangemultipliercorrespondingtotheconstraint(12.26b)that used λ as Lagrange

the examples are classified correctly and γ (cid:62) 0 as the Lagrange multi- multipliers.Inthis

n
section,wefollow

plier corresponding to the non-negativity constraint of the slack variable;

see(12.26c).The Lagrangianisthengivenby commonlychosenin

SVMliterature,and
use α and γ.
N

1 (cid:88)
L(w,b,ξ,α,γ) = w 2 + C ξ (12.34)

2(cid:107) (cid:107)

$$
n=1 N N
$$

(cid:88) (cid:88)
α (y ( w,x +b) 1+ξ ) γ ξ .

nn n n nn

− (cid:104) (cid:105) − −

$$
n=1 n=1
$$

(cid:124) (cid:123)(cid:122) (cid:125)(cid:124) (cid:123)(cid:122) (cid:125)

constraint(12.26b) constraint(12.26c)

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

384 Classificationwith Support Vector Machines
Bydifferentiatingthe Lagrangian(12.34)withrespecttothethreeprimal
variables w, b,and ξ respectively,weobtain
∂L (cid:88)N
= w(cid:62) α y x (cid:62), (12.35)

$$
\partialw − n n n n=1
$$

∂L (cid:88)N
= αy, (12.36)

$$
\partialb − nn n=1
$$

∂L
=C α γ . (12.37)
∂ξ − n− n

We now find the maximum of the Lagrangian by setting each of these
partialderivativestozero.Bysetting(12.35)tozero,wefind

(cid:88)
w= α y x , (12.38)

$$
n n n n=1
$$

representertheorem which is a particular instance of the representer theorem (Kimeldorf and
Therepresenter Wahba, 1970). Equation (12.38) states that the optimal weight vector in
theoremisactually the primal is a linear combination of the examples x . Recall from Sec-

n
acollectionof

tion 2.6.1 that this means that the solution of the optimization problem

lies in the span of training data. Additionally, the constraint obtained by

thatthesolutionof

minimizing setting (12.36) to zero implies that the optimal weight vector is an affine
empiricalriskliesin combination of the examples. The representer theorem turns out to hold
thesubspace for very general settings of regularized empirical risk minimization (Hof-

(Section2.4.3)

mann et al., 2008; Argyriou and Dinuzzo, 2014). The theorem has more

examples. general versions (Scho¨lkopf et al., 2001), and necessary and sufficient
conditionsonitsexistencecanbefoundin Yuetal.(2013).
Remark. The representer theorem (12.38) also provides an explanation
of the name “support vector machine.” The examples x , for which the

corresponding parameters α = 0, do not contribute to the solution w at

supportvector all. The other examples, where αn > 0, are called support vectors since
they“support”thehyperplane.
♦
By substituting the expression for w into the Lagrangian (12.34), we
obtainthedual
(cid:42) (cid:43)

NN N N

1(cid:88)(cid:88) (cid:88) (cid:88) D(ξ,α,γ) = yyααx ,x yαyαx ,x

2 (cid:104)(cid:105)−

$$
i=1 j=1 i=1 j=1 NNNNN
$$

(cid:88) (cid:88) (cid:88) (cid:88) (cid:88)
+C ξ b yα+ α αξ γξ.

i ii i ii ii

$$
i=1 i=1 i=1 i=1 i=1
$$

(12.39)
Note that there are no longer any terms involving the primal variable w.
Bysetting(12.36)tozero,weobtain(cid:80)N y α = 0.Therefore,theterm

$$
n=1 n n
$$

involving b also vanishes. Recall that inner products are symmetric and

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

12.3Dual Support Vector Machine 385
bilinear (see Section 3.2). Therefore, the first two terms in (12.39) are
over the same objects. These terms (colored blue) can be simplified, and
weobtainthe Lagrangian

NN N N

1(cid:88)(cid:88) (cid:88) (cid:88)
D(ξ,α,γ) = y y α α x ,x + α + (C α γ )ξ .

ij ijijiiii

−2 (cid:104) (cid:105) − −

$$
i=1 j=1 i=1 i=1
$$

(12.40)
Thelastterminthisequationisacollectionofalltermsthatcontainslack
variables ξ .Bysetting(12.37)tozero,weseethatthelasttermin(12.40)

is also zero. Furthermore, by using the same equation and recalling that
the Lagrange multiplers γ are non-negative, we conclude that α (cid:54) C.

We now obtain the dual optimization problem of the SVM, which is ex-
pressed exclusively in terms of the Lagrange multipliers α . Recall from

Lagrangian duality (Definition 7.1) that we maximize the dual problem.
This is equivalent to minimizing the negative dual problem, such that we
endupwiththedual SVM dual SVM

NN N

1 (cid:88) (cid:88) (cid:88)
min y y α α x ,x α

ij ijiji

α 2 (cid:104) (cid:105)−

$$
i=1 j=1 i=1
$$

N (12.41)
(cid:88)
subjectto y α =0

$$
i i i=1
$$

0 (cid:54) α (cid:54) C forall i = 1,...,N .

The equality constraint in (12.41) is obtained from setting (12.36) to
zero. The inequality constraint α (cid:62) 0 is the condition imposed on La-

grange multipliers of inequality constraints (Section 7.2). The inequality
constraint α (cid:54) C isdiscussedinthepreviousparagraph.

Thesetofinequalityconstraintsinthe SVMarecalled“boxconstraints”
because they limit the vector α = [α , ,α ](cid:62) RN of Lagrange mul-

$$
1 N
$$

··· ∈
tipliers to be inside the box defined by 0 and C on each axis. These
axis-aligned boxes are particularly efficient to implement in numerical
solvers(Dosta´l,2009,chapter5). Itturnsoutthat
Once we obtain the dual parameters α, we can recover the primal pa- examplesthatlie

rameters w by using the representer theorem (12.38). Let us call the op-

timal primal parameter w∗. However, there remains the question on how

to obtain the parameter b∗. Consider an example xn that lies exactly on dualparameterslie
themargin’sboundary,i.e., w∗, x + b = y .Recallthat y iseither +1 strictlyinsidethe

or 1.Therefore,theonlyunknownis(cid:104) (cid:105) b,whichcanbecomputedby boxconstraints,

− 0 <αi <C.Thisis

b∗ = y w∗, x . (12.42) derivedusingthe
n−(cid:104) n(cid:105) Karush Kuhn Tucker

Remark. In principle, there may be no examples that lie exactly on the

margin. In this case, we should compute y w∗, x for all support Scho¨lkopfand

|−(cid:104) (cid:105)|
vectors and take the median value of this absolute value difference to be Smola(2002).

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

386 Classificationwith Support Vector Machines

Figure12.9 Convex

hulls.(a)Convex
hullofpoints,some
ofwhichliewithin
theboundary;
(b)convexhulls
aroundpositiveand
negativeexamples.
c

(a)Convexhull. (b) Convex hulls around positive (blue) and
negative (orange) examples. The distance be-
tweenthe twoconvexsetsis thelengthof the
differencevector c − d.

the value of b∗. A derivation of this can be found in http://fouryears.
eu/2012/06/07/the-svm-bias-term-conspiracy/.
♦

12.3.2 Dual SVM: Convex Hull View

Another approach to obtain the dual SVM is to consider an alternative
geometricargument.Considerthesetofexamplesx withthesamelabel.

We would like to build a convex set that contains all the examples such
that it is the smallest possible set. This is called the convex hull and is
illustratedin Figure12.9.
Let us first build some intuition about a convex combination of points.
Consider two points x and x and corresponding non-negative weights

$$
1 2
$$

α ,α (cid:62) 0 suchthat α +α = 1.Theequation α x +α x describeseach

$$
1 2 1 2 11 22
$$

pointonalinebetween x and x .Considerwhathappenswhenweadd

$$
1 2
$$

a third point x along with a weight α (cid:62) 0 such that (cid:80)3 α = 1.

$$
3 3 n=1n
$$

The convex combination of these three points x ,x ,x spans a two-

$$
1 2 3
$$

convexhull dimensional area. The convex hull of this area is the triangle formed by
theedgescorrespondingtoeachpairofofpoints.Asweaddmorepoints,
and the number of points becomes greater than the number of dimen-
sions, some of the points will be inside the convex hull, as we can see in
Figure12.9(a).
In general, building a convex convex hull can be done by introducing
non-negative weights α (cid:62) 0 corresponding to each example x . Then

theconvexhullcanbedescribedastheset
(cid:40) (cid:41)

(cid:88) (cid:88)
conv(X)= α x with α =1 and α (cid:62)0, (12.43)

$$
nn nn n=1 n=1
$$

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

12.3Dual Support Vector Machine 387
for all n = 1,...,N. If the two clouds of points corresponding to the
positive and negative classes are separated, then the convex hulls do not
overlap.Giventhetrainingdata (x ,y ),...,(x ,y ),weformtwocon-

$$
1 1 N N
$$

vex hulls, corresponding to the positive and negative classes respectively.
We pick a point c, which is in the convex hull of the set of positive exam-
ples, and is closest to the negative class distribution. Similarly, we pick a
point d intheconvexhullofthesetofnegativeexamplesandisclosestto
the positive class distribution; see Figure 12.9(b). We define a difference
vectorbetween d and c as
w := c d . (12.44)
−
Picking the points c and d as in the preceding cases, and requiring them
tobeclosesttoeachotherisequivalenttominimizingthelength/normof
w,sothatweendupwiththecorrespondingoptimizationproblem
1
argmin w =argmin w 2 . (12.45)
w (cid:107) (cid:107) w 2(cid:107) (cid:107)
Since c mustbeinthepositiveconvexhull,itcanbeexpressedasaconvex
combination of the positive examples, i.e., for non-negative coefficients
α+

(cid:88)
c= α+x . (12.46)

$$
n n n:yn=+1
$$

In (12.46), we use the notation n : y = +1 to indicate the set of indices

n forwhich y = +1.Similarly,fortheexampleswithnegativelabels,we

obtain
(cid:88)
d= α−x . (12.47)

$$
n n n:yn=−1
$$

Bysubstituting(12.44),(12.46),and(12.47)into(12.45),weobtainthe
objective
(cid:13) (cid:13)2
1(cid:13)(cid:88) (cid:88) (cid:13)
min (cid:13) α+x α−x (cid:13) . (12.48)

α 2(cid:13)(cid:13) n n− n n(cid:13)(cid:13)
n:yn=+1 n:yn=−1

Let α bethesetofallcoefficients,i.e.,theconcatenationof α+ and α−.
Recallthatwerequirethatforeachconvexhullthattheircoefficientssum
toone,
(cid:88) (cid:88)
α+ = 1 and α− = 1 . (12.49)

$$
n n n:yn=+1 n:yn=−1
$$

Thisimpliestheconstraint

(cid:88)
y α = 0. (12.50)

$$
n n n=1
$$

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

388 Classificationwith Support Vector Machines
Thisresultcanbeseenbymultiplyingouttheindividualclasses

(cid:88) (cid:88) (cid:88)
y α = (+1)α++ ( 1)α− (12.51a)

$$
nn n −n n=1 n:yn=+1 n:yn=−1
$$

(cid:88) (cid:88)
= α+ α− = 1 1 = 0 . (12.51b)
n− n −

$$
n:yn=+1 n:yn=−1
$$

Theobjectivefunction(12.48)andtheconstraint(12.50),alongwiththe
assumptionthat α (cid:62) 0,giveusaconstrained(convex)optimizationprob-
lem. This optimization problem can be shown to be the same as that of
thedualhardmargin SVM(Bennettand Bredensteiner,2000a).
Remark. Toobtainthesoftmargindual,weconsiderthereducedhull.The
reducedhull reduced hull is similar to the convex hull but has an upper bound to the
size of the coefficients α. The maximum possible value of the elements
of α restricts the size that the convex hull can take. In other words, the
bound on α shrinks the convex hull to a smaller volume (Bennett and
Bredensteiner,2000b).
♦

12.4 Kernels

Consider the formulation of the dual SVM (12.41). Notice that the in-
ner product in the objective occurs only between examples x and x .

There are no inner products between the examples and the parameters.
Therefore, if we consider a set of features φ(x ) to represent x , the only

change in the dual SVM will be to replace the inner product. This mod-
ularity, where the choice of the classification method (the SVM) and the
choice of the feature representation φ(x) can be considered separately,
provides flexibility for us to explore the two problems independently. In
thissection,wediscusstherepresentation φ(x) andbrieflyintroducethe
ideaofkernels,butdonotgointothetechnicaldetails.
Since φ(x) couldbeanon-linearfunction,wecanusethe SVM(which
assumes a linear classifier) to construct classifiers that are nonlinear in
the examples x . This provides a second avenue, in addition to the soft

margin, for users to deal with a dataset that is not linearly separable. It
turnsoutthattherearemanyalgorithmsandstatisticalmethodsthathave
this property that we observed in the dual SVM: the only inner products
are those that occur between examples. Instead of explicitly defining a
non-linear feature map φ( ) and computing the resulting inner product
·
betweenexamples x and x ,wedefineasimilarityfunction k(x , x ) be-

i j ij

kernel tween xi and xj.Foracertainclassofsimilarityfunctions,called kernels,
the similarity function implicitly defines a non-linear feature map φ( ).
Theinputs X ofthe Kernels are by definition functions k : R for which there exists·
X ×X →
kernelfunctioncan a Hilbertspace andφ: afeaturemapsuchthat
beverygeneraland H X→H
arenotnecessarily k(x , x ) = φ(x ), φ(x ) . (12.52)

restrictedto RD. i j (cid:104) i j(cid:105)H
Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

12.4Kernels 389

Figure12.10 SVM

withdifferent
kernels.Notethat
whilethedecision
boundaryis

er er nonlinear,the uu ta ta underlyingproblem eeff beingsolvedisfora

dn dn oo linearseparating ce ce SS hyperplane(albeit

withanonlinear
kernel).

Firstfeature Firstfeature
(a)SVMwithlinearkernel (b)SVMwith RBFkernel

dn dn oo ce ce SS

Firstfeature Firstfeature
(c)SVMwithpolynomial(degree2)kernel (d)SVMwithpolynomial(degree3)kernel

There is a unique reproducing kernel Hilbert space associated with every
kernel k (Aronszajn, 1950; Berlinet and Thomas-Agnan, 2004). In this
unique association, φ(x) = k( ,x) is called the canonical feature map. canonicalfeature
·
The generalization from an inner product to a kernel function (12.52) is map
knownasthe kerneltrick (Scho¨lkopfand Smola,2002;Shawe-Taylorand kerneltrick
Cristianini,2004),asithidesawaytheexplicitnon-linearfeaturemap.

Thematrix K RN×N,resultingfromtheinnerproductsortheappli-

∈
cation of k( , ) to a dataset, is called the Gram matrix, and is often just Grammatrix
· ·
referred to as the kernel matrix. Kernels must be symmetric and positive kernelmatrix
semidefinite functions so that every kernel matrix K is symmetric and
positivesemidefinite(Section3.2.3):
z RN : z(cid:62)Kz (cid:62) 0 . (12.53)
∀ ∈
Some popular examples of kernels for multivariate real-valued data x

RD are the polynomial kernel, the Gaussian radial basis function kernel,∈
andtherationalquadratickernel(Scho¨lkopfand Smola,2002;Rasmussen

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

390 Classification with Support Vector Machines
and Williams, 2006). Figure 12.10 illustrates the effect of different kernels
on separating hyperplanes on an example dataset. Note that we are still
solving for hyperplanes, that is, the hypothesis class of functions are still
linear. The non-linear surfaces are due to the kernel function.
Remark. Unfortunately for the fledgling machine learner, there are mul￾
tiple meanings of the word “kernel.” In this chapter, the word “kernel”
comes from the idea of the reproducing kernel Hilbert space (RKHS) (Aron￾
szajn, 1950; Saitoh, 1988). We have discussed the idea of the kernel in lin￾
ear algebra (Section 2.7.3), where the kernel is another word for the null
space. The third common use of the word “kernel” in machine learning is
the smoothing kernel in kernel density estimation (Section 11.5). ♦
Since the explicit representation φ(x) is mathematically equivalent to
the kernel representation k(xi xj), a practitioner will often design the
,
kernel function such that it can be computed more efficiently than the
inner product between explicit feature maps. For example, consider the
polynomial kernel (Scholkopf¨ and Smola 2002), where the number of
,
terms in the explicit expansion grows very quickly (even for polynomials
of low degree) when the input dimension is large. The kernel function
only requires one multiplication per input dimension, which can provide
significant computational savings. Another example is the Gaussian ra￾
dial basis function kernel (Scholkopf¨ and Smola 2002; Rasmussen and
,
Williams, 2006), where the corresponding feature space is infinite dimen￾
sional. In this case, we cannot explicitly represent the feature space but
The choice of can still compute similarities between a pair of examples using the kernel.
kernel, as well as Another useful aspect of the kernel trick is that there is no need for
the parameters of the original data to be already represented as multivariate real-valued

the kernel, is often

chosen using nested data. Note that the inner product is defined on the output of the function
cross-validation φ(·), but does not restrict the input to real numbers. Hence, the function
(Section 8.6.1). φ(·) and the kernel function k(·, ·) can be defined on any object, e.g.,
sets, sequences, strings, graphs, and distributions (Ben-Hur et al., 2008;
Gartner¨ 2008; Shi et al., 2009; Sriperumbudur et al., 2010; Vishwanathan
,
et al., 2010).

12.5 Numerical Solution

We conclude our discussion of SVMs by looking at how to express the
problems derived in this chapter in terms of the concepts presented in
Chapter 7. We consider two different approaches for finding the optimal
solution for the SVM. First we consider the loss view of SVM 8.2.2 and ex￾
press this as an unconstrained optimization problem. Then we express the
constrained versions of the primal and dual SVMs as quadratic programs
in standard form 7.3.2.
Consider the loss function view of the SVM (12.31). This is a convex
unconstrained optimization problem, but the hinge loss (12.28) is not dif￾

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

12.5Numerical Solution 391
ferentiable. Therefore, we apply a subgradient approach for solving it.
However, the hinge loss is differentiable almost everywhere, except for
one single point at the hinge t = 1. At this point, the gradient is a set of
possiblevaluesthatliebetween 0 and 1.Therefore,thesubgradient g of
−
thehingelossisgivenby

1 t < 1

−
g(t) = [ 1, 0] t = 1 . (12.54)
 −
0 t > 1
Usingthissubgradient,wecanapplytheoptimizationmethodspresented
in Section7.1.
Both the primal and the dual SVM result in a convex quadratic pro-
grammingproblem(constrainedoptimization).Notethattheprimal SVM
in (12.26a) has optimization variables that have the size of the dimen-
sion D of the input examples. The dual SVM in (12.41) has optimization
variablesthathavethesizeofthenumber N ofexamples.
To express the primal SVM in the standard form (7.45) for quadratic
programming, let us assume that we use the dot product (3.5) as the
inner product. We rearrange the equation for the primal SVM (12.26a), Recallfrom
suchthattheoptimizationvariablesareallontherightandtheinequality Section3.2thatwe

usethephrasedot

oftheconstraintmatchesthestandardform.Thisyieldstheoptimization

producttomeanthe
N innerproducton

1 (cid:88)
min w2+C ξ Euclideanvector

w,b,ξ 2(cid:107) (cid:107) space.

$$
n=1
$$ ((12.55))

y x(cid:62)w y b ξ (cid:54) 1
subjectto −ξn(cid:54)n0 − n − n −

−
n = 1,...,N.Byconcatenatingthevariables w,b, x intoasinglevector,

andcarefullycollectingtheterms,weobtainthefollowingmatrixformof
thesoftmargin SVM:
 (cid:62)    
w(cid:20) (cid:21)w w

wmin,b,ξ 21  ξb  0NI+1D,D 00ND,N+1,N+1+1  ξb  + (cid:2)0D+1,1 C1N,1(cid:3)(cid:62)  ξb 

 
(cid:20) (cid:21)w (cid:20) (cid:21)
YX y I 1
subjectto − − − N b(cid:54) − N,1 .
0 I 0

N,D+1 −N ξ N,1

(12.56)
In the preceding optimization problem, the minimization is over the pa-
rameters [w(cid:62),b,ξ(cid:62)](cid:62) RD+1+N, and we use the notation: I to rep-

∈
resent the identity matrix of size m m, 0 to represent the matrix

×
of zeros of size m n, and 1 to represent the matrix of ones of size

×
m n. In addition, y is the vector of labels [y , ,y ](cid:62), Y = diag(y)

$$
1 N
$$

× ···

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

392 Classificationwith Support Vector Machines
is an N by N matrix where the elements of the diagonal are from y, and

X RN×D isthematrixobtainedbyconcatenatingalltheexamples.

∈
Wecansimilarlyperformacollectionoftermsforthedualversionofthe
SVM (12.41). To express the dual SVM in standard form, we first have to
expressthekernelmatrix K suchthateachentryis K = k(x , x ).Ifwe

ij ij

have an explicit feature representation x then we define K = x , x .

i ij ij

(cid:104) (cid:105)
Forconvenienceofnotationweintroduceamatrixwithzeroseverywhere
except on the diagonal, where we store the labels, that is, Y = diag(y).
Thedual SVMcanbewrittenas
1
min α(cid:62)YKYα 1(cid:62) α

$$
\alpha 2 −N,1
$$

 y(cid:62) 
subjectto −y(cid:62) α (cid:54) (cid:20)0N+2,1(cid:21) . (12.57)
 IN C1N,1
−
I

Remark. In Sections 7.3.1 and 7.3.2, we introduced the standard forms
of the constraints to be inequality constraints. We will express the dual
SVM’sequalityconstraintastwoinequalityconstraints,i.e.,
Ax = b isreplacedby Ax (cid:54) b and Ax (cid:62) b . (12.58)
Particularsoftwareimplementationsofconvexoptimizationmethodsmay
providetheabilitytoexpressequalityconstraints.
♦
Since there are many different possible views of the SVM, there are
many approaches for solving the resulting optimization problem. The ap-
proach presented here, expressing the SVM problem in standard convex
optimizationform,isnotoftenusedinpractice.Thetwomainimplemen-
tations of SVM solvers are Chang and Lin (2011) (which is open source)
and Joachims(1999).Since SVMshaveaclearandwell-definedoptimiza-
tion problem, many approaches based on numerical optimization tech-
niques (Nocedal and Wright, 2006) can be applied (Shawe-Taylor and
Sun,2011).

12.6 Further Reading

The SVM is one of many approaches for studying binary classification.
Other approaches include the perceptron, logistic regression, Fisher dis-
criminant,nearestneighbor,naive Bayes,andrandomforest(Bishop,2006;
Murphy, 2012). A short tutorial on SVMs and kernels on discrete se-
quencescanbefoundin Ben-Huretal.(2008).Thedevelopmentof SVMs
is closely linked to empirical risk minimization, discussed in Section 8.2.
Hence, the SVM has strong theoretical properties (Vapnik, 2000; Stein-
wart and Christmann, 2008). The book about kernel methods (Scho¨lkopf
and Smola, 2002) includes many details of support vector machines and

Draft(2019-12-11)of“Mathematicsfor Machine Learning”.Feedback: https://mml-book.com.

12.6Further Reading 393
how to optimize them. A broader book about kernel methods (Shawe-
Taylorand Cristianini,2004)alsoincludesmanylinearalgebraapproaches
fordifferentmachinelearningproblems.
An alternative derivation of the dual SVM can be obtained using the
idea of the Legendre–Fenchel transform (Section 7.3.3). The derivation
considerseachtermoftheunconstrainedformulationofthe SVM(12.31)
separately and calculates their convex conjugates (Rifkin and Lippert,
2007). Readers interested in the functional analysis view (also the reg-
ularization methods view) of SVMs are referred to the work by Wahba
(1990). Theoretical exposition of kernels (Aronszajn, 1950; Schwartz,
1964;Saitoh,1988;Mantonand Amblard,2015)requiresabasicground-
inginlinearoperators(Akhiezerand Glazman,1993).Theideaofkernels
have been generalized to Banach spaces (Zhang et al., 2009) and Kre˘ın
spaces(Ongetal.,2004;Looslietal.,2016).
Observe that the hinge loss has three equivalent representations, as
shown in (12.28) and (12.29), as well as the constrained optimization
problemin(12.33).Theformulation(12.28)isoftenusedwhencompar-
ing the SVM loss function with other loss functions (Steinwart, 2007).
The two-piece formulation (12.29) is convenient for computing subgra-
dients, as each piece is linear. The third formulation (12.33), as seen
in Section 12.5, enables the use of convex quadratic programming (Sec-
tion7.3.2)tools.
Since binary classification is a well-studied task in machine learning,
other words are also sometimes used, such as discrimination, separation,
anddecision.Furthermore,therearethreequantitiesthatcanbetheout-
put of a binary classifier. First is the output of the linear function itself
(oftencalledthescore),whichcantakeanyrealvalue.Thisoutputcanbe
used for ranking the examples, and binary classification can be thought
ofaspickingathresholdontherankedexamples(Shawe-Taylorand Cris-
tianini, 2004). The second quantity that is often considered the output
of a binary classifier is the output determined after it is passed through
a non-linear function to constrain its value to a bounded range, for ex-
ample in the interval [0, 1]. A common non-linear function is the sigmoid
function(Bishop,2006).Whenthenon-linearityresultsinwell-calibrated
probabilities (Gneiting and Raftery, 2007; Reid and Williamson, 2011),
this is called class probability estimation. The third output of a binary
classifieristhefinalbinarydecision +1, 1 ,whichistheonemostcom-
{ −}
monlyassumedtobetheoutputoftheclassifier.
The SVM is a binary classifier that does not naturally lend itself to a
probabilistic interpretation. There are several approaches for converting
the raw output of the linear function (the score) into a calibrated class
probability estimate (P(Y = 1 X = x)) that involve an additional cal-
|
ibration step (Platt, 2000; Zadrozny and Elkan, 2001; Lin et al., 2007).
From the training perspective, there are many related probabilistic ap-
proches. We mentioned at the end of Section 12.2.5 that there is a re-

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

394 Classification with Support Vector Machines
lationship between loss function and the likelihood (also compare Sec￾
tions 8.2 and 8.3). The maximum likelihood approach corresponding to
a well-calibrated transformation during training is called logistic regres￾
sion, which comes from a class of methods called generalized linear mod￾
els. Details of logistic regression from this point of view can be found in
Agresti (2002, chapter 5) and Mc Cullagh and Nelder (1989, chapter 4).
Naturally, one could take a more Bayesian view of the classifier output by
estimating a posterior distribution using Bayesian logistic regression. The
Bayesian view also includes the specification of the prior, which includes
design choices such as conjugacy (Section 6.6.1) with the likelihood. Ad￾
ditionally, one could consider latent functions as priors, which results in
Gaussian process classification (Rasmussen and Williams, 2006, chapter
3).

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

Abel, Niels H. 1826. D´emonstration de l’Impossibilit´e de la R´esolution Alg´ebrique des
E´quations G´en´eralesqui Passentle Quatri`eme Degr´e. Grøndahland Søn.
Adhikari,Ani,and De Nero,John.2018. Computationaland Inferential Thinking:The
Foundationsof Data Science. Gitbooks.
Agarwal, Arvind, and Daum´e III, Hal. 2010. A Geometric View of Conjugate Priors.

Machine Learning, 81(1),99–113.

Agresti,A.2002. Categorical Data Analysis. Wiley.
Akaike, Hirotugu. 1974. A New Look at the Statistical Model Identification. IEEE

Transactionson Automatic Control, 19(6),716–723.

Akhiezer,Naum I.,and Glazman,Izrail M.1993. Theoryof Linear Operatorsin Hilbert
Space. Dover Publications.
Alpaydin,Ethem.2010. Introductionto Machine Learning. MITPress.
Amari,Shun-ichi.2016. Information Geometryand Its Applications. Springer.
Argyriou, Andreas, and Dinuzzo, Francesco. 2014. A Unifying View of Representer
Theorems. In: Proceedingsofthe International Conferenceon Machine Learning.
Aronszajn,Nachman.1950. Theoryof Reproducing Kernels. Transactionsofthe Amer-

ican Mathematical Society, 68,337–404.

Axler,Sheldon.2015. Linear Algebra Done Right. Springer.
Bakir,Go¨khan,Hofmann,Thomas,Scho¨lkopf,Bernhard,Smola,Alexander J.,Taskar,
Ben,and Vishwanathan,S.V.N.(eds).2007. Predicting Structured Data.MITPress.
Barber,David.2012. Bayesian Reasoningand Machine Learning. Cambridge University
Press.
Barndorff-Nielsen,Ole.2014. Informationand Exponential Families:In Statistical The-
ory. Wiley.
Bartholomew,David,Knott,Martin,and Moustaki,Irini.2011. Latent Variable Models
and Factor Analysis:AUnified Approach. Wiley.
Baydin, Atılım G., Pearlmutter, Barak A., Radul, Alexey A., and Siskind, Jeffrey M.
2018.Automatic Differentiationin Machine Learning:ASurvey. Journalof Machine

Learning Research, 18,1–43.

Beck,Amir,and Teboulle,Marc.2003.Mirror Descentand Nonlinear Projected Subgra-

dient Methods for Convex Optimization. Operations Research Letters, 31(3), 167–

175.
Belabbas, Mohamed-Ali, and Wolfe, Patrick J. 2009. Spectral Methods in Machine
Learning and New Strategies for Very Large Datasets. Proceedings of the National
Academyof Sciences,0810600105.
Belkin, Mikhail, and Niyogi, Partha. 2003. Laplacian Eigenmaps for Dimensionality

Reductionand Data Representation. Neural Computation, 15(6),1373–1396.

Ben-Hur,Asa,Ong,Cheng Soon,Sonnenburg,So¨ren,Scho¨lkopf,Bernhard,and Ra¨tsch,
Gunnar. 2008. Support Vector Machines and Kernels for Computational Biology.

PLo SComputational Biology, 4(10),e1000173.

395
Thismaterialwillbepublishedby Cambridge University Pressas Mathematicsfor Machine Learn-
ing by Marc Peter Deisenroth,A.Aldo Faisal,and Cheng Soon Ong.Thispre-publicationversionis
freetoviewanddownloadforpersonaluseonly.Notforre-distribution,re-saleoruseinderiva-
tiveworks. (cid:13)c by M.P.Deisenroth,A.A.Faisal,and C.S.Ong,2019. https://mml-book.com.

396 References
Bennett, Kristin P., and Bredensteiner, Erin J. 2000a. Duality and Geometry in SVM
Classifiers. In: Proceedings of the International Conference on Machine Learning.
Bennett, Kristin P., and Bredensteiner, Erin J. 2000b. Geometry in Learning. Pages
132–145 of: Geometry at Work. Mathematical Association of America.
Berlinet, Alain, and Thomas-Agnan, Christine. 2004. Reproducing Kernel Hilbert Spaces
in Probability and Statistics. Springer.
Bertsekas, Dimitri P. 1999. Nonlinear Programming. Athena Scientific.
Bertsekas, Dimitri P. 2009. Convex Optimization Theory. Athena Scientific.
Bickel, Peter J., and Doksum, Kjell. 2006. Mathematical Statistics, Basic Ideas and
Selected Topics. Vol. 1. Prentice Hall.
Bickson, Danny, Dolev, Danny, Shental, Ori, Siegel, Paul H., and Wolf, Jack K. 2007.
Linear Detection via Belief Propagation. In: Proceedings of the Annual Allerton Con￾
ference on Communication, Control, and Computing.
Billingsley, Patrick. 1995. Probability and Measure. Wiley.
Bishop, Christopher M. 1995. Neural Networks for Pattern Recognition. Clarendon
Press.
Bishop, Christopher M. 1999. Bayesian PCA. In: Advances in Neural Information Pro￾
cessing Systems.
Bishop, Christopher M. 2006. Pattern Recognition and Machine Learning. Springer.
Blei, David M., Kucukelbir, Alp, and Mc Auliffe, Jon D. 2017. Variational Inference: A

Review for Statisticians. Journal of the American Statistical Association, 112(518),

859–877.
Blum, Arvim, and Hardt, Moritz. 2015. The Ladder: A Reliable Leaderboard for Ma￾
chine Learning Competitions. In: International Conference on Machine Learning.
Bonnans, J. Fr´ed´eric, Gilbert, J. Charles, Lemar´echal, Claude, and Sagastizabal,´ Clau-
dia A. 2006. Numerical Optimization: Theoretical and Practical Aspects. Springer.
Borwein, Jonathan M., and Lewis, Adrian S. 2006. Convex Analysis and Nonlinear
Optimization. 2nd edn. Canadian Mathematical Society.
Bottou, L´eon. 1998. Online Algorithms and Stochastic Approximations. Pages 9–42
of: Online Learning and Neural Networks. Cambridge University Press.
Bottou, L´eon, Curtis, Frank E., and Nocedal, Jorge. 2018. Optimization Methods for

Large-Scale Machine Learning. SIAM Review, 60(2), 223–311.

Boucheron, Stephane, Lugosi, Gabor, and Massart, Pascal. 2013. Concentration In￾
equalities: A Nonasymptotic Theory of Independence. Oxford University Press.
Boyd, Stephen, and Vandenberghe, Lieven. 2004. Convex Optimization. Cambridge
University Press.
Boyd, Stephen, and Vandenberghe, Lieven. 2018. Introduction to Applied Linear Alge￾
bra. Cambridge University Press.
Brochu, Eric, Cora, Vlad M., and de Freitas, Nando. 2009. A Tutorial on Bayesian
Optimization of Expensive Cost Functions, with Application to Active User Modeling
and Hierarchical Reinforcement Learning. Tech. rept. TR-2009-023. Department of
Computer Science, University of British Columbia.
Brooks, Steve, Gelman, Andrew, Jones, Galin L., and Meng, Xiao-Li (eds). 2011. Hand￾
book of Markov Chain Monte Carlo. Chapman and Hall/CRC.
Brown, Lawrence D. 1986. Fundamentals of Statistical Exponential Families: With Ap￾
plications in Statistical Decision Theory. Institute of Mathematical Statistics.
Bryson, Arthur E. 1961. A Gradient Method for Optimizing Multi-Stage Allocation
Processes. In: Proceedings of the Harvard University Symposium on Digital Computers
and Their Applications.
Bubeck, S´ebastien. 2015. Convex Optimization: Algorithms and Complexity. Founda￾

tions and Trends in Machine Learning, 8(3-4), 231–357.

Buhlmann,¨ Peter, and Van De Geer, Sara. 2011. Statistics for High-Dimensional Data.
Springer.

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

References 397
Burges, Christopher. 2010. Dimension Reduction: A Guided Tour. Foundations and

Trendsin Machine Learning, 2(4),275–365.

Carroll, J Douglas, and Chang, Jih-Jie. 1970. Analysis of Individual Differences in
Multidimensional Scaling via an N-Way Generalization of “Eckart-Young” Decom-

position. Psychometrika, 35(3),283–319.

Casella,George,and Berger,Roger L.2002. Statistical Inference. Duxbury.
C¸inlar,Erhan.2011. Probabilityand Stochastics. Springer.
Chang,Chih-Chung,and Lin,Chih-Jen.2011. LIB SVM:ALibraryfor Support Vector

Machines. ACMTransactionson Intelligent Systemsand Technology, 2,27:1–27:27.

Cheeseman,Peter.1985. In Defenseof Probability. In: Proceedingsofthe International
Joint Conferenceon Artificial Intelligence.
Chollet,Francois,and Allaire,J.J.2018. Deep Learningwith R. Manning Publications.
Codd,Edgar F.1990. The Relational Modelfor Database Management. Addison-Wesley
Longman Publishing.
Cunningham,John P.,and Ghahramani,Zoubin.2015. Linear Dimensionality Reduc-
tion: Survey, Insights, and Generalizations. Journal of Machine Learning Research,

Datta,Biswa N.2010. Numerical Linear Algebraand Applications. SIAM.
Davidson,Anthony C.,and Hinkley,David V.1997. Bootstrap Methodsand Their Appli-
cation. Cambridge University Press.
Dean, Jeffrey, Corrado, Greg S., Monga, Rajat, and Chen, et al. 2012. Large Scale
Distributed Deep Networks. In: Advancesin Neural Information Processing Systems.
Deisenroth,Marc P.,and Mohamed,Shakir. 2012. Expectation Propagation in Gaus-
sian Process Dynamical Systems. Pages2618–2626of: Advancesin Neural Informa-
tion Processing Systems.
Deisenroth, Marc P., and Ohlsson, Henrik. 2011. A General Perspective on Gaussian
Filtering and Smoothing: Explaining Current and Deriving New Algorithms. In:
Proceedingsofthe American Control Conference.
Deisenroth, Marc P., Fox, Dieter, and Rasmussen, Carl E. 2015. Gaussian Processes
for Data-Efficient Learning in Robotics and Control. IEEE Transactions on Pattern

Analysisand Machine Intelligence, 37(2),408–423.

Dempster,Arthur P.,Laird,Nan M.,and Rubin,Donald B.1977. Maximum Likelihood
from Incomplete Dataviathe EMAlgorithm. Journalofthe Royal Statistical Society,

39(1),1–38.

Deng, Li, Seltzer, Michael L., Yu, Dong, Acero, Alex, Mohamed, Abdel-rahman, and
Hinton, Geoffrey E. 2010. Binary Coding of Speech Spectrograms Using a Deep
Auto-Encoder. In: Proceedingsof Interspeech.
Devroye,Luc.1986. Non-Uniform Random Variate Generation. Springer.
Donoho, David L., and Grimes, Carrie. 2003. Hessian Eigenmaps: Locally Linear
Embedding Techniques for High-Dimensional Data. Proceedings of the National

Academyof Sciences, 100(10),5591–5596.

Dosta´l,Zden˘ek.2009. Optimal Quadratic Programming Algorithms:With Applications
to Variational Inequalities. Springer.
Douven, Igor. 2017. Abduction. In: The Stanford Encyclopedia of Philosophy. Meta-
physics Research Lab,Stanford University.
Downey, Allen B. 2014. Think Stats: Exploratory Data Analysis. 2nd edn. O’Reilly
Media.
Dreyfus, Stuart. 1962. The Numerical Solution of Variational Problems. Journal of

Mathematical Analysisand Applications, 5(1),30–45.

Drumm,Volker,and Weil,Wolfgang.2001. Lineare Algebraund Analytische Geometrie.
Lecture Notes,Universita¨t Karlsruhe(TH).
Dudley,Richard M.2002. Real Analysisand Probability. Cambridge University Press.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

398 References
Eaton, Morris L. 2007. Multivariate Statistics: A Vector Space Approach. Institute of
Mathematical Statistics Lecture Notes.
Eckart, Carl, and Young, Gale. 1936. The Approximation of One Matrix by Another of

Lower Rank. Psychometrika, 1(3), 211–218.

Efron, Bradley, and Hastie, Trevor. 2016. Computer Age Statistical Inference: Algorithms,
Evidence and Data Science. Cambridge University Press.
Efron, Bradley, and Tibshirani, Robert J. 1993. An Introduction to the Bootstrap. Chap￾
man and Hall/CRC.
Elliott, Conal. 2009. Beautiful Differentiation. In: International Conference on Func￾
tional Programming.
Evgeniou, Theodoros, Pontil, Massimiliano, and Poggio, Tomaso. 2000. Statistical

Learning Theory: A Primer. International Journal of Computer Vision, 38(1), 9–13.

Fan, Rong-En, Chang, Kai-Wei, Hsieh, Cho-Jui, Wang, Xiang-Rui, and Lin, Chih-Jen.
2008. LIB L I N EAR: A Library for Large Linear Classification. Journal of Machine

Learning Research, 9, 1871–1874.

Gal, Yarin, van der Wilk, Mark, and Rasmussen, Carl E. 2014. Distributed Variational
Inference in Sparse Gaussian Process Regression and Latent Variable Models. In:
Advances in Neural Information Processing Systems.
Gartner,¨ Thomas. 2008. Kernelsfor Structured Data. World Scientific.
Gavish, Matan, and Donoho, David L. 2014. The Optimal Hard Threshold for Singular

Values is 4√3. IEEE Transactions on Information Theory, 60(8), 5040–5053.

Gelman, Andrew, Carlin, John B., Stern, Hal S., and Rubin, Donald B. 2004. Bayesian
Data Analysis. Chapman and Hall/CRC.
Gentle, James E. 2004. Random Number Generation and Monte Carlo Methods.
Springer.
Ghahramani, Zoubin. 2015. Probabilistic Machine Learning and Artificial Intelligence.

Nature, 521, 452–459.

Ghahramani, Zoubin, and Roweis, Sam T. 1999. Learning Nonlinear Dynamical Sys￾
tems Using an EM Algorithm. In: Advances in Neural Information Processing Systems.
MIT Press.
Gilks, Walter R., Richardson, Sylvia, and Spiegelhalter, David J. 1996. Markov Chain
Monte Carlo in Practice. Chapman and Hall/CRC.
Gneiting, Tilmann, and Raftery, Adrian E. 2007. Strictly Proper Scoring Rules, Pre￾

diction, and Estimation. Journal of the American Statistical Association, 102(477),

359–378.
Goh, Gabriel. 2017. Why Momentum Really Works. Distill.
Gohberg, Israel, Goldberg, Seymour, and Krupnik, Nahum. 2012. Traces and Determi￾
nants of Linear Operators. Birkhauser.¨
Golan, Jonathan S. 2007. The Linear Algebra a Beginning Graduate Student Ought to
Know. Springer.
Golub, Gene H., and Van Loan, Charles F. 2012. Matrix Computations. JHU Press.
Goodfellow, Ian, Bengio, Yoshua, and Courville, Aaron. 2016. Deep Learning. MIT
Press.
Graepel, Thore, Candela, Joaquin Quinonero-Candela,˜ Borchert, Thomas, and Her-
brich, Ralf. 2010. Web-Scale Bayesian Click-through Rate Prediction for Sponsored
Search Advertising in Microsoft’s Bing Search Engine. In: Proceedings of the Interna￾
tional Conference on Machine Learning.
Griewank, Andreas, and Walther, Andrea. 2003. Introduction to Automatic Differenti￾
ation. In: Proceedings in Applied Mathematics and Mechanics.
Griewank, Andreas, and Walther, Andrea. 2008. Evaluating Derivatives, Principles and
Techniques of Algorithmic Differentiation. SIAM.
Grimmett, Geoffrey R., and Welsh, Dominic. 2014. Probability: An Introduction. Oxford
University Press.

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

References 399
Grinstead,Charles M.,and Snell,J.Laurie.1997. Introductionto Probability.American
Mathematical Society.
Hacking,Ian.2001. Probabilityand Inductive Logic. Cambridge University Press.
Hall,Peter.1992. The Bootstrapand Edgeworth Expansion. Springer.
Hallin, Marc, Paindaveine, Davy, and Sˇiman, Miroslav. 2010. Multivariate Quan-
tilesand Multiple-Output Regression Quantiles:From(cid:96) Optimizationto Halfspace

Depth. Annalsof Statistics, 38,635–669.

Hasselblatt, Boris, and Katok, Anatole. 2003. A First Course in Dynamics with a
Panoramaof Recent Developments. Cambridge University Press.
Hastie,Trevor,Tibshirani,Robert,and Friedman,Jerome.2001. The Elementsof Sta-
tistical Learning–Data Mining,Inference,and Prediction. Springer.
Hausman, Karol, Springenberg, Jost T., Wang, Ziyu, Heess, Nicolas, and Riedmiller,
Martin. 2018. Learning an Embedding Space for Transferable Robot Skills. In:
Proceedingsofthe International Conferenceon Learning Representations.
Hazan, Elad. 2015. Introduction to Online Convex Optimization. Foundations and

Trendsin Optimization, 2(3–4),157–325.

Hensman, James, Fusi, Nicolo`, and Lawrence, Neil D. 2013. Gaussian Processes for
Big Data. In: Proceedingsofthe Conferenceon Uncertaintyin Artificial Intelligence.
Herbrich, Ralf, Minka, Tom, and Graepel, Thore. 2007. True Skill(TM): A Bayesian
Skill Rating System. In: Advancesin Neural Information Processing Systems.
Hiriart-Urruty,Jean-Baptiste,and Lemar´echal,Claude.2001. Fundamentalsof Convex
Analysis. Springer.
Hoffman, Matthew D., Blei, David M., and Bach, Francis. 2010. Online Learning for
Latent Dirichlet Allocation. Advancesin Neural Information Processing Systems.
Hoffman,Matthew D.,Blei,David M.,Wang,Chong,and Paisley,John.2013.Stochas-

tic Variational Inference. Journalof Machine Learning Research, 14(1),1303–1347.

Hofmann,Thomas,Scho¨lkopf,Bernhard,and Smola,Alexander J.2008. Kernel Meth-

odsin Machine Learning. Annalsof Statistics, 36(3),1171–1220.

Hogben,Leslie.2013. Handbookof Linear Algebra. Chapmanand Hall/CRC.
Horn,Roger A.,and Johnson,Charles R.2013. Matrix Analysis. Cambridge University
Press.
Hotelling,Harold.1933. Analysisofa Complexof Statistical Variablesinto Principal

Components. Journalof Educational Psychology, 24,417–441.

Hyvarinen,Aapo,Oja,Erkki,and Karhunen,Juha.2001. Independent Component Anal-
ysis. Wiley.
Imbens, Guido W., and Rubin, Donald B. 2015. Causal Inference for Statistics, Social
and Biomedical Sciences. Cambridge University Press.
Jacod,Jean,and Protter,Philip.2004. Probability Essentials. Springer.
Jaynes,Edwin T.2003. Probability Theory:The Logicof Science. Cambridge University
Press.
Jefferys,William H.,and Berger,James O.1992. Ockham’s Razorand Bayesian Anal-

ysis. American Scientist, 80,64–72.

Jeffreys,Harold.1961. Theoryof Probability. Oxford University Press.
Jimenez Rezende,Danilo,and Mohamed,Shakir.2015.Variational Inferencewith Nor-
malizing Flows.In: Proceedingsofthe International Conferenceon Machine Learning.
Jimenez Rezende, Danilo, Mohamed, Shakir, and Wierstra, Daan. 2014. Stochastic
Backpropagation and Approximate Inference in Deep Generative Models. In: Pro-
ceedingsofthe International Conferenceon Machine Learning.
Joachims,Thorsten.1999. Advancesin Kernel Methods–Support Vector Learning. MIT
Press. Chap.Making Large-Scale SVMLearning Practical,pages169–184.
Jordan,Michael I.,Ghahramani,Zoubin,Jaakkola,Tommi S.,and Saul,Lawrence K.
1999.An Introductionto Variational Methodsfor Graphical Models. Machine Learn-

ing, 37,183–233.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

400 References
Julier, Simon J., and Uhlmann, Jeffrey K. 1997. A New Extension of the Kalman Filter
to Nonlinear Systems. In: Proceedings of Aero Sense Symposium on Aerospace/Defense
Sensing, Simulation and Controls.
Kaiser, Marcus, and Hilgetag, Claus C. 2006. Nonoptimal Component Placement, but
Short Processing Paths, Due to Long-Distance Projections in Neural Systems. PLo S

Computational Biology, 2(7), e95.

Kalman, Dan. 1996. A Singularly Valuable Decomposition: The SVD of a Matrix. Col￾

lege Mathematics Journal, 27(1), 2–23.

Kalman, Rudolf E. 1960. A New Approach to Linear Filtering and Prediction Problems.

Transactions of the ASME Journal of Basic Engineering, 82(Series D), 35–45.

–
Kamthe, Sanket, and Deisenroth, Marc P. 2018. Data-Efficient Reinforcement Learning
with Probabilistic Model Predictive Control. In: Proceedings of the International
Conference on Artificial Intelligence and Statistics.
Katz, Victor J. 2004. A History of Mathematics. Pearson/Addison-Wesley.

Kelley, Henry J. 1960. Gradient Theory of Optimal Flight Paths. Ars Journal, 30(10),

947–954.
Kimeldorf, George S., and Wahba, Grace. 1970. A Correspondence between Bayesian
Estimation on Stochastic Processes and Smoothing by Splines. Annals of Mathemat￾

ical Statistics, 41(2), 495–502.

Kingma, Diederik P., and Welling, Max. 2014. Auto-Encoding Variational Bayes. In:
Proceedings of the International Conference on Learning Representations.
Kittler, Josef, and Foglein,¨ Janos. 1984. Contextual Classification of Multispectral Pixel

Data. Image and Vision Computing, 2(1), 13–29.

Kolda, Tamara G., and Bader, Brett W. 2009. Tensor Decompositions and Applications.

SIAM Review, 51(3), 455–500.

Koller, Daphne, and Friedman, Nir. 2009. Probabilistic Graphical Models. MIT Press.
Kong, Linglong, and Mizera, Ivan. 2012. Quantile Tomography: Using Quantiles with

Multivariate Data. Statistica Sinica, 22, 1598–1610.

Lang, Serge. 1987. Linear Algebra. Springer.
Lawrence, Neil D. 2005. Probabilistic Non-Linear Principal Component Analysis with
Gaussian Process Latent Variable Models. Journal of Machine Learning Research,

6(Nov.), 1783–1816.

Leemis, Lawrence M., and Mc Queston, Jacquelyn T. 2008. Univariate Distribution

Relationships. American Statistician, 62(1), 45–53.

Lehmann, Erich L., and Romano, Joseph P. 2005. Testing Statistical Hypotheses.
Springer.
Lehmann, Erich Leo, and Casella, George. 1998. Theory of Point Estimation. Springer.
Liesen, Jorg,¨ and Mehrmann, Volker. 2015. Linear Algebra. Springer.
Lin, Hsuan-Tien, Lin, Chih-Jen, and Weng, Ruby C. 2007. A Note on Platt’s Probabilistic

Outputs for Support Vector Machines. Machine Learning, 68, 267–276.

Ljung, Lennart. 1999. System Identification: Theoryfor the User. Prentice Hall.
Loosli, Ga¨elle, Canu, St´ephane, and Ong, Cheng Soon. 2016. Learning SVM in Kre˘ın

Spaces. IEEE Transactions of Pattern Analysis and Machine Intelligence, 38(6), 1204–

1216.
Luenberger, David G. 1969. Optimization by Vector Space Methods. Wiley.

Mac Kay, David J. C. 1992. Bayesian Interpolation. Neural Computation, 4, 415–447.

Mac Kay, David J. C. 1998. Introduction to Gaussian Processes. Pages 133–165 of:
Bishop, C. M. (ed), Neural Networks and Machine Learning. Springer.
Mac Kay, David J. C. 2003. Information Theory, Inference, and Learning Algorithms.
Cambridge University Press.
Magnus, Jan R., and Neudecker, Heinz. 2007. Matrix Differential Calculus with Appli￾
cations in Statistics and Econometrics. Wiley.

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

References 401
Manton, Jonathan H., and Amblard, Pierre-Olivier. 2015. A Primer on Reproducing

Kernel Hilbert Spaces. Foundationsand Trendsin Signal Processing, 8(1–2),1–126.

Markovsky, Ivan. 2011. Low Rank Approximation: Algorithms, Implementation, Appli-
cations. Springer.
Maybeck,Peter S.1979. Stochastic Models,Estimation,and Control. Academic Press.
Mc Cullagh,Peter,and Nelder,John A.1989. Generalized Linear Models. CRCPress.
Mc Eliece,Robert J.,Mac Kay,David J.C.,and Cheng,Jung-Fu.1998. Turbo Decoding
as an Instance of Pearl’s “Belief Propagation” Algorithm. IEEE Journal on Selected

Areasin Communications, 16(2),140–152.

Mika, Sebastian, Ra¨tsch, Gunnar, Weston, Jason, Scho¨lkopf, Bernhard, and Mu¨ller,
Klaus-Robert. 1999. Fisher Discriminant Analysis with Kernels. Pages 41–48 of:
Proceedingsofthe Workshopon Neural Networksfor Signal Processing.
Minka,Thomas P.2001a. AFamilyof Algorithmsfor Approximate Bayesian Inference.
Ph.D.thesis,Massachusetts Instituteof Technology.
Minka, Tom. 2001b. Automatic Choice of Dimensionality of PCA. In: Advances in
Neural Information Processing Systems.
Mitchell,Tom.1997. Machine Learning. Mc Graw-Hill.
Mnih, Volodymyr, Kavukcuoglu, Koray, and Silver, David, et al. 2015. Human-Level

Controlthrough Deep Reinforcement Learning. Nature, 518,529–533.

Moonen, Marc, and De Moor, Bart. 1995. SVD and Signal Processing, III: Algorithms,
Architecturesand Applications. Elsevier.
Moustaki,Irini,Knott,Martin,and Bartholomew,David J.2015. Latent-Variable Mod-
eling. American Cancer Society. Pages1–10.
Mu¨ller, Andreas C., and Guido, Sarah. 2016. Introduction to Machine Learning with
Python:AGuidefor Data Scientists. O’Reilly Publishing.
Murphy,Kevin P.2012. Machine Learning:AProbabilistic Perspective. MITPress.
Neal,Radford M.1996. Bayesian Learningfor Neural Networks. Ph.D.thesis,Depart-
mentof Computer Science,Universityof Toronto.
Neal, Radford M., and Hinton, Geoffrey E. 1999. A View of the EM Algorithm that
Justifies Incremental, Sparse, and Other Variants. Pages 355–368 of: Learning in
Graphical Models. MITPress.
Nelsen,Roger.2006. An Introductionto Copulas. Springer.
Nesterov,Yuri.2018. Lectureson Convex Optimization. Springer.
Neumaier,Arnold.1998. Solving Ill-Conditionedand Singular Linear Systems:ATu-

torialon Regularization. SIAMReview, 40,636–666.

Nocedal,Jorge,and Wright,Stephen J.2006. Numerical Optimization. Springer.
Nowozin, Sebastian, Gehler, Peter V., Jancsary, Jeremy, and Lampert, Christoph H.
(eds).2014. Advanced Structured Prediction. MITPress.
O’Hagan, Anthony. 1991. Bayes-Hermite Quadrature. Journal of Statistical Planning

and Inference, 29,245–260.

Ong,Cheng Soon,Mary,Xavier,Canu,St´ephane,and Smola,Alexander J.2004.Learn-
ing with Non-Positive Kernels. In: Proceedings of the International Conference on
Machine Learning.
Ormoneit, Dirk, Sidenbladh, Hedvig, Black, Michael J., and Hastie, Trevor. 2001.
Learning and Tracking Cyclic Human Motion. In: Advances in Neural Information
Processing Systems.
Page, Lawrence, Brin, Sergey, Motwani, Rajeev, and Winograd, Terry. 1999. The
Page Rank Citation Ranking: Bringing Order to the Web. Tech. rept. Stanford Info-
Lab.
Paquet,Ulrich.2008. Bayesian Inferencefor Latent Variable Models. Ph.D.thesis,Uni-
versityof Cambridge.
Parzen, Emanuel. 1962. On Estimation of a Probability Density Function and Mode.

Annalsof Mathematical Statistics, 33(3),1065–1076.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

402 References
Pearl, Judea. 1988. Probabilistic Reasoning in Intelligent Systems: Networks of Plausible
Inference. Morgan Kaufmann.
Pearl, Judea. 2009. Causality: Models, Reasoning and Inference. 2nd edn. Cambridge
University Press.
Pearson, Karl. 1895. Contributions to the Mathematical Theory of Evolution. II. Skew
Variation in Homogeneous Material. Philosophical Transactions of the Royal Society

A: Mathematical, Physical and Engineering Sciences, 186, 343–414.

Pearson, Karl. 1901. On Lines and Planes of Closest Fit to Systems of Points in Space.

Philosophical Magazine, 2(11), 559–572.

Peters, Jonas, Janzing, Dominik, and Scholkopf,¨ Bernhard. 2017. Elements of Causal
Inference: Foundations and Learning Algorithms. MIT Press.
Petersen, Kaare B., and Pedersen, Michael S. 2012. The Matrix Cookbook. Tech. rept.
Technical University of Denmark.
Platt, John C. 2000. Probabilistic Outputs for Support Vector Machines and Compar￾
isons to Regularized Likelihood Methods. In: Advances in Large Margin Classifiers.
Pollard, David. 2002. A User’s Guide to Measure Theoretic Probability. Cambridge
University Press.
Polyak, Roman A. 2016. The Legendre Transformation in Modern Optimization. Pages
437–507 of: Goldengorin, B. (ed), Optimization and Its Applications in Control and
Data Sciences. Springer.
Press, William H., Teukolsky, Saul A., Vetterling, William T., and Flannery, Brian P.
2007. Numerical Recipes: The Art of Scientific Computing. Cambridge University
Press.
Proschan, Michael A., and Presnell, Brett. 1998. Expect the Unexpected from Condi￾

tional Expectation. American Statistician, 52(3), 248–252.

Raschka, Sebastian, and Mirjalili, Vahid. 2017. Python Machine Learning: Machine
Learning and Deep Learning with Python, scikit-learn, and Tensor Flow. Packt Publish￾
ing.
Rasmussen, Carl E., and Ghahramani, Zoubin. 2001. Occam’s Razor. In: Advances in
Neural Information Processing Systems.
Rasmussen, Carl E., and Ghahramani, Zoubin. 2003. Bayesian Monte Carlo. In: Ad￾
vances in Neural Information Processing Systems.
Rasmussen, Carl E., and Williams, Christopher K. I. 2006. Gaussian Processesfor Ma￾
chine Learning. MIT Press.
Reid, Mark, and Williamson, Robert C. 2011. Information, Divergence and Risk for

Binary Experiments. Journal of Machine Learning Research, 12, 731–817.

Rifkin, Ryan M., and Lippert, Ross A. 2007. Value Regularization and Fenchel Duality.

Journal of Machine Learning Research, 8, 441–479.

Rockafellar, Ralph T. 1970. Convex Analysis. Princeton University Press.
Rogers, Simon, and Girolami, Mark. 2016. A First Course in Machine Learning. Chap￾
man and Hall/CRC.
Rosenbaum, Paul R. 2017. Observation and Experiment: An Introduction to Causal
Inference. Harvard University Press.
Rosenblatt, Murray. 1956. Remarks on Some Nonparametric Estimates of a Density

Function. Annals of Mathematical Statistics, 27(3), 832–837.

Roweis, Sam T. 1998. EM Algorithms for PCA and SPCA. Pages 626–632 of: Advances
in Neural Information Processing Systems.
Roweis, Sam T., and Ghahramani, Zoubin. 1999. A Unifying Review of Linear Gaussian

Models. Neural Computation, 11(2), 305–345.

Roy, Anindya, and Banerjee, Sudipto. 2014. Linear Algebra and Matrix Analysis for
Statistics. Chapman and Hall/CRC.
Rubinstein, Reuven Y., and Kroese, Dirk P. 2016. Simulation and the Monte Carlo
Method. Wiley.

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

References 403
Ruffini,Paolo.1799. Teoria Generaledelle Equazioni,incuisi Dimostra Impossibilela
Soluzione Algebraicadelle Equazioni Generalidi Grado Superioreal Quarto. Stampe-
riadi S.Tommasod’Aquino.
Rumelhart, David E., Hinton, Geoffrey E., and Williams, Ronald J. 1986. Learning

Representationsby Back-Propagating Errors. Nature, 323(6088),533–536.

Sæmundsson, Steindo´r, Hofmann, Katja, and Deisenroth, Marc P. 2018. Meta Rein-
forcement Learningwith Latent Variable Gaussian Processes. In: Proceedingsofthe
Conferenceon Uncertaintyin Artificial Intelligence.
Saitoh,Saburou. 1988. Theoryof Reproducing Kernelsandits Applications. Longman
Scientificand Technical.
Sa¨rkka¨,Simo.2013. Bayesian Filteringand Smoothing. Cambridge University Press.
Scho¨lkopf,Bernhard,and Smola,Alexander J.2002. Learningwith Kernels–Support
Vector Machines,Regularization,Optimization,and Beyond. MITPress.
Scho¨lkopf, Bernhard, Smola, Alexander J., and Mu¨ller, Klaus-Robert. 1997. Kernel
Principal Component Analysis. In: Proceedings of the International Conference on
Artificial Neural Networks.
Scho¨lkopf,Bernhard,Smola,Alexander J.,and Mu¨ller,Klaus-Robert.1998. Nonlinear

Component Analysisasa Kernel Eigenvalue Problem. Neural Computation, 10(5),

1299–1319.
Scho¨lkopf, Bernhard, Herbrich, Ralf, and Smola, Alexander J. 2001. A Generalized
Representer Theorem. In: Proceedingsofthe International Conferenceon Computa-
tional Learning Theory.
Schwartz,Laurent.1964. Sous Espaces Hilbertiensd’Espaces Vectoriels Topologiques

et Noyaux Associ´es. Journald’Analyse Math´ematique, 13,115–256.

Schwarz,Gideon E.1978. Estimatingthe Dimensionofa Model. Annalsof Statistics,

6(2),461–464.

Shahriari,Bobak,Swersky,Kevin,Wang,Ziyu,Adams,Ryan P.,and De Freitas,Nando.
2016. Taking the Human out of the Loop: A Review of Bayesian Optimization.

Proceedingsofthe IEEE, 104(1),148–175.

Shalev-Shwartz, Shai, and Ben-David, Shai. 2014. Understanding Machine Learning:
From Theoryto Algorithms. Cambridge University Press.
Shawe-Taylor,John,and Cristianini,Nello.2004. Kernel Methodsfor Pattern Analysis.
Cambridge University Press.
Shawe-Taylor,John,and Sun,Shiliang.2011.AReviewof Optimization Methodologies

in Support Vector Machines. Neurocomputing, 74(17),3609–3618.

Shental,Ori,Siegel,Paul H.,Wolf,Jack K.,Bickson,Danny,and Dolev,Danny.2008.
Gaussian Belief Propagation Solver for Systems of Linear Equations. Pages 1863–
1867of: Proceedingsofthe International Symposiumon Information Theory.
Shewchuk,Jonathan R.1994. An Introductiontothe Conjugate Gradient Methodwith-
outthe Agonizing Pain.
Shi, Jianbo, and Malik, Jitendra. 2000. Normalized Cuts and Image Segmentation.

IEEETransactionson Pattern Analysisand Machine Intelligence, 22(8),888–905.

Shi, Qinfeng, Petterson, James, Dror, Gideon, Langford, John, Smola, Alexander J.,
and Vishwanathan, S. V. N. 2009. Hash Kernels for Structured Data. Journal of
Machine Learning Research,2615–2637.
Shiryayev,Albert N.1984. Probability. Springer.
Shor,Naum Z.1985. Minimization Methodsfor Non-Differentiable Functions. Springer.
Shotton, Jamie, Winn, John, Rother, Carsten, and Criminisi, Antonio. 2006. Texton-
Boost:Joint Appearance,Shapeand Context Modelingfor Multi-Class Object Recog-
nition and Segmentation. In: Proceedings of the European Conference on Computer
Vision.
Smith,Adrian F.M.,and Spiegelhalter,David.1980.Bayes Factorsand Choice Criteria

for Linear Models. Journalofthe Royal Statistical Society B, 42(2),213–220.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

404 References
Snoek, Jasper, Larochelle, Hugo, and Adams, Ryan P. 2012. Practical Bayesian Op￾
timization of Machine Learning Algorithms. In: Advances in Neural Information
Processing Systems.
Spearman, Charles. 1904. “General Intelligence,” Objectively Determined and Mea￾

sured. American Journal of Psychology, 15(2), 201–292.

Sriperumbudur, Bharath K., Gretton, Arthur, Fukumizu, Kenji, Scholkopf,¨ Bernhard,
and Lanckriet, Gert R. G. 2010. Hilbert Space Embeddings and Metrics on Proba￾

bility Measures. Journal of Machine Learning Research, 11, 1517–1561.

Steinwart, Ingo. 2007. How to Compare Different Loss Functions and Their Risks.

Constructive Approximation, 26, 225–287.

Steinwart, Ingo, and Christmann, Andreas. 2008. Support Vector Machines. Springer.
Stoer, Josef, and Burlirsch, Roland. 2002. Introduction to Numerical Analysis. Springer.
Strang, Gilbert. 1993. The Fundamental Theorem of Linear Algebra. The American

Mathematical Monthly, 100(9), 848–855.

Strang, Gilbert. 2003. Introduction to Linear Algebra. Wellesley-Cambridge Press.
Stray, Jonathan. 2016. The Curious Journalist’s Guide to Data. Tow Center for Digital
Journalism at Columbia’s Graduate School of Journalism.
Strogatz, Steven. 2014. Writing about Math for the Perplexed and the Traumatized.

Notices of the American Mathematical Society, 61(3), 286–291.

Sucar, Luis E., and Gillies, Duncan F. 1994. Probabilistic Reasoning in High-Level

Vision. Image and Vision Computing, 12(1), 42–60.

Szeliski, Richard, Zabih, Ramin, and Scharstein, Daniel, et al. 2008. A Compar￾
ative Study of Energy Minimization Methods for Markov Random Fields with
Smoothness-Based Priors. IEEE Transactions on Pattern Analysis and Machine In￾

telligence, 30(6), 1068–1080.

Tandra, Haryono. 2014. The Relationship between the Change of Variable Theorem
and the Fundamental Theorem of Calculus for the Lebesgue Integral. Teaching of

Mathematics, 17(2), 76–83.

Tenenbaum, Joshua B., De Silva, Vin, and Langford, John C. 2000. A Global Geometric

Framework for Nonlinear Dimensionality Reduction. Science, 290(5500), 2319–

2323.
Tibshirani, Robert. 1996. Regression Selection and Shrinkage via the Lasso. Journal

of the Royal Statistical Society B, 58(1), 267–288.

Tipping, Michael E., and Bishop, Christopher M. 1999. Probabilistic Principal Compo￾

nent Analysis. Journal of the Royal Statistical Society: Series B, 61(3), 611–622.

Titsias, Michalis K., and Lawrence, Neil D. 2010. Bayesian Gaussian Process Latent
Variable Model. In: Proceedings of the International Conference on Artificial Intelli￾
gence and Statistics.
Toussaint, Marc. 2012. Some Notes on Gradient Descent. https://ipvs.informatik.uni￾
stuttgart.de/mlr/marc/notes/gradient Descent.pdf.
Trefethen, Lloyd N., and Bau III, David. 1997. Numerical Linear Algebra. SIAM.
Tucker, Ledyard R. 1966. Some Mathematical Notes on Three-Mode Factor Analysis.

Psychometrika, 31(3), 279–311.

Vapnik, Vladimir N. 1998. Statistical Learning Theory. Wiley.
Vapnik, Vladimir N. 1999. An Overview of Statistical Learning Theory. IEEE Transac￾

tions on Neural Networks, 10(5), 988–999.

Vapnik, Vladimir N. 2000. The Nature of Statistical Learning Theory. Springer.
Vishwanathan, S. V. N., Schraudolph, Nicol N., Kondor, Risi, and Borgwardt,

Karsten M. 2010. Graph Kernels. Journal of Machine Learning Research, 11, 1201–

1242.
von Luxburg, Ulrike, and Scholkopf,¨ Bernhard. 2011. Statistical Learning Theory:
Models, Concepts, and Results. Pages 651–706 of: D. M. Gabbay, S. Hartmann,
J. Woods (ed), Handbook of the History of Logic, vol. 10. Elsevier.

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

References 405
Wahba,Grace.1990. Spline Modelsfor Observational Data. Societyfor Industrialand
Applied Mathematics.
Walpole, Ronald E., Myers, Raymond H., Myers, Sharon L., and Ye, Keying. 2011.
Probabilityand Statisticsfor Engineersand Scientists. Prentice Hall.
Wasserman,Larry.2004. Allof Statistics. Springer.
Wasserman,Larry.2007. Allof Nonparametric Statistics. Springer.
Whittle,Peter.2000. Probabilityvia Expectation. Springer.

Wickham,Hadley.2014. Tidy Data. Journalof Statistical Software, 59,1–23.

Williams,Christopher K.I.1997. Computingwith Infinite Networks. In: Advancesin
Neural Information Processing Systems.
Yu, Yaoliang, Cheng, Hao, Schuurmans, Dale, and Szepesva´ri, Csaba. 2013. Charac-
terizingthe Representer Theorem. In: Proceedingsofthe International Conferenceon
Machine Learning.
Zadrozny, Bianca, and Elkan, Charles. 2001. Obtaining Calibrated Probability Esti-
mates from Decision Trees and Naive Bayesian Classifiers. In: Proceedings of the
International Conferenceon Machine Learning.
Zhang,Haizhang,Xu,Yuesheng,and Zhang,Jun.2009. Reproducing Kernel Banach

Spacesfor Machine Learning. Journalof Machine Learning Research, 10,2741–2775.

Zia,Royce K.P.,Redish,Edward F.,and Mc Kay,Susan R.2009. Making Senseofthe

Legendre Transform. American Journalof Physics, 77(614),614–622.

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

### Index

1-of-K representation,364 canonicalbasis,45
(cid:96)norm,71 canonicalfeaturemap,389

(cid:96)norm,72 canonicallinkfunction,315

abduction,258 categoricalvariable,180
Abel-Ruffinitheorem,334 Cauchy-Schwarzinequality,75
Abeliangroup,36 change-of-variabletechnique,219
absolutelyhomogeneous,71 characteristicpolynomial,104
activationfunction,315 Choleskydecomposition,114
affinemapping,63 Choleskyfactor,114
affinesubspace,61 Choleskyfactorization,114
Akaikeinformationcriterion,288 class,370
algebra,17 classification,315
algebraicmultiplicity,106 closure,36
analytic,143 code,343
ancestralsampling,340,364 codirected,105
angle,76 codomain,58,139
associativity,24,25,36 collinear,105
attribute,253 column,22
augmentedmatrix,29 columnspace,59
auto-encoder,343 columnvector,22,38
automaticdifferentiation,161 completingthesquares,307
automorphism,49 concavefunction,236
conditionnumber,230
backpropagation,159
conditionalprobability,179
basicvariable,30
conditionallyindependent,195
basis,44
conjugate,208
basisvector,45
conjugateprior,208
Bayesfactor,287
convexconjugate,242
Bayes’law,185
convexfunction,236
Bayes’rule,185
convexhull,386
Bayes’theorem,185
convexoptimizationproblem,236,239
Bayesian GP-LVM,347
convexset,236
Bayesianinference,274
coordinate,50
Bayesianinformationcriterion,288
coordinaterepresentation,50
Bayesianlinearregression,303
coordinatevector,50
Bayesianmodelselection,286
correlation,191
Bayesiannetwork,278,283
covariance,190
Bayesian PCA,346
covariancematrix,190,198
Bernoullidistribution,205
covariate,253
Betadistribution,206
CPdecomposition,136
bilinearmapping,72
cross-covariance,191
bijective,48
cross-validation,258,263
binaryclassification,370
cumulativedistributionfunction,178,
Binomialdistribution,206
181
blind-sourceseparation,346
Borel σ-algebra,180 d-separation,281
407
Thismaterialwillbepublishedby Cambridge University Pressas Mathematicsfor Machine Learn-
ing by Marc Peter Deisenroth,A.Aldo Faisal,and Cheng Soon Ong.Thispre-publicationversionis
freetoviewanddownloadforpersonaluseonly.Notforre-distribution,re-saleoruseinderiva-
tiveworks. (cid:13)c by M.P.Deisenroth,A.A.Faisal,and C.S.Ong,2019. https://mml-book.com.

408 Index
data covariance matrix, 318 feature, 253
data point, 253 feature map, 254
data-fit term, 302 feature matrix, 296
decoder, 343 feature vector, 295
deep auto-encoder, 347 Fisher discriminant analysis, 136
defective, 111 Fisher-Neyman theorem, 210
denominator layout, 151 forward mode, 161
derivative, 141 free variable, 30
design matrix, 294, 296 full rank, 47
determinant, 99 full SVD, 128
diagonal matrix, 115 fundamental theorem of linear
diagonalizable, 116 mappings, 60
diagonalization, 116 Gaussian elimination, 31
difference quotient, 141 Gaussian mixture model, 349
dimension, 45 Gaussian process, 316
dimensionality reduction, 317 Gaussian process latent-variable model,
directed graphical model, 278, 283 347
direction, 61 general linear group, 37
direction space, 61 general solution, 28, 30
distance, 75 generalized linear model, 272, 315
distribution, 177 generating set, 44
distributivity, 24, 26 generative process, 272, 286
domain, 58, 139 generator, 344
dot product, 72 geometric multiplicity, 108
dual SVM, 385 Givens rotation, 94
Eckart-Young theorem, 131, 334 global minimum, 225
eigendecomposition, 116 GP-LVM, 347
eigenspace, 106 gradient, 146
eigenspectrum, 106 Gram matrix, 389
eigenvalue, 105 Gram-Schmidt orthogonalization, 89
eigenvalue equation, 105 graphical model, 278
eigenvector, 105 group, 36
elementary transformations, 28 Hadamard product, 23
EM algorithm, 360 hard margin SVM, 377
embarrassingly parallel, 264 Hessian, 164
empirical covariance, 192 Hessian eigenmaps, 136
empirical mean, 192 Hessian matrix, 165
empirical risk, 260 hinge loss, 381
empirical risk minimization, 257, 260 histogram, 369
encoder, 343 hyperparameter, 258
endomorphism, 49 hyperplane, 61, 62
epigraph, 236 hyperprior, 281
equivalent, 56
i.i.d., 195
error function, 294 ICA, 346
error term, 382 identity automorphism, 49
Euclidean distance, 72, 75
identity mapping, 49
Euclidean norm, 72 identity matrix, 23
Euclidean vector space, 73 image, 58, 139
event space, 175 independent and identically distributed,
evidence, 186, 285, 306
195, 260, 266
example, 253
independent component analysis, 346
expected risk, 261
inference network, 344
expected value, 187
injective, 48
exponential family, 205, 211
inner product, 73
extended Kalman filter, 170 inner product space, 73
factor analysis, 346 intermediate variables, 162
factor graph, 283 inverse, 24

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

Index 409
inverseelement,36 margin,374
invertible,24 marginal,190
Isomap,136 marginallikelihood,186,286,306
isomorphism,49 marginalprobability,179
Jacobian,146,150 marginalizationproperty,184
Jacobiandeterminant,152 Markovrandomfield,283
Jeffreys-Lindleyparadox,287 matrix,22
Jensen’sinequality,239 matrixfactorization,98
jointprobability,178 maximumaposteriori,300
maximumaposterioriestimation,269
Karhunen-Lo`evetransform,318
maximumlikelihood,257
kernel,33,47,58,254,388
maximumlikelihoodestimate,296
kerneldensityestimation,369
maximumlikelihoodestimation,265,
kernelmatrix,389
293
kernel PCA,347
mean,187
kerneltrick,316,347,389
meanfunction,309
label,253 meanvector,198
Lagrangemultiplier,234 measure,180
Lagrangian,234 median,188
Lagrangiandualproblem,234 metric,76
Laplaceapproximation,170 minimal,44
Laplaceexpansion,102 minimaxinequality,234
Laplacianeigenmaps,136
misfitterm,302
LASSO,303,316
mixturemodel,349
latentvariable,275
mixtureweight,349
law,177,181
mode,188
lawoftotalvariance,203
model,251
leadingcoefficient,30
modelevidence,286
least-squaresloss,154
modelselection,258
least-squaresproblem,261
Moore-Penrosepseudo-inverse,35
least-squaressolution,88
multidimensionalscaling,136
left-singularvectors,119
multiplicationbyscalars,37
Legendretransform,242
multivariate,178
Legendre–Fencheltransform,242
multivariate Gaussiandistribution,198
length,71
multivariate Taylorseries,166
likelihood,185,265,269,291
line,61,82 naturalparameters,212
linearcombination,40 negativelog-likelihood,265
linearmanifold,61 nestedcross-validation,258,284
linearmapping,48 neutralelement,36
linearprogram,239 noninvertible,24
linearsubspace,39 nonsingular,24
lineartransformation,48 norm,71
linearlydependent,40 normaldistribution,197
linearlyindependent,40 normalequation,86
linkfunction,272 normalvector,80
loading,322 nullspace,33,47,58
localminimum,225 numeratorlayout,150
log-partitionfunction,211 Occam’srazor,285
logisticregression,315 ONB,79
logisticsigmoid,315 one-hotencoding,364
lossfunction,260,381 orderedbasis,50
lossterm,382 orthogonal,77
lower-triangularmatrix,101 orthogonalbasis,79
Maclaurinseries,143 orthogonalcomplement,79
Manhattannorm,71 orthogonalmatrix,78
MAP,300 orthonormal,77
MAPestimation,269 orthonormalbasis,79

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.

410 Index
outer product, 38 regularization parameter, 263, 302, 380
overfitting, 262, 271, 299 regularized least squares, 302
Page Rank, 114 regularizer, 263, 302, 380, 382
parameters, 61 representer theorem, 384
responsibility, 352
parametric equation, 61
partial derivative, 146 reverse mode, 161
particular solution, 27, 30 right-singular vectors, 119
RMSE, 298
PCA, 317
pdf, 181 root mean square error, 298
penalty term, 263 rotation, 91
rotation matrix, 92
pivot, 30
plane, 62 row, 22
plate, 281 row vector, 22, 38
population mean and covariance, 191 row-echelon form, 30
positive definite, 71, 73, 74, 76 sample mean, 192
posterior, 185, 269 sample space, 175
posterior odds, 287 scalar, 37
power iteration, 334 scalar product, 72
power series representation, 145 sigmoid, 213
PPCA, 340 similar, 56
preconditioner, 230 singular, 24
predictor, 12, 255 singular value decomposition, 119
primal problem, 234 singular value equation, 124
principal component, 322 singular value matrix, 119
principal component analysis, 136, 317 singular values, 119
principal subspace, 327 slack variable, 379
prior, 185, 269 soft margin SVM, 379, 380
prior odds, 287 solution, 20
probabilistic inverse, 186 span, 44
probabilistic PCA, 340 special solution, 27
probabilistic programming, 278 spectral clustering, 136
probability, 175 spectral norm, 131
probability density function, 181 spectral theorem, 111
probability distribution, 172 spectrum, 106
probability integral transform, 217 square matrix, 25
probability mass function, 178 standard basis, 45
product rule, 184 standard deviation, 190
projection, 82 standard normal distribution, 198
projection error, 88 standardization, 336
projection matrix, 82 statistical independence, 194
pseudo-inverse, 86 statistical learning theory, 265
random variable, 172, 175 stochastic gradient descent, 231
range, 58 strong duality, 236
rank, 47 sufficient statistics, 210
rank deficient, 47 sum rule, 184
rank-k approximation, 130 support point, 61
rank-nullity theorem, 60 support vector, 384
raw-score formula for variance, 193 supporting hyperplane, 242
recognition network, 344 surjective, 48
SVD, 119
reconstruction error, 88, 327
reduced hull, 388 SVD theorem, 119
reduced row-echelon form, 31 symmetric, 73, 76
reduced SVD, 129 symmetric matrix, 25
symmetric, positive definite, 74
REF, 30
symmetric, positive semidefinite, 74
regression, 289
regular, 24 system of linear equations, 20
regularization, 262, 302, 382 target space, 175

Draft (2019-12-11) of “Mathematics for Machine Learning”. Feedback: https://mml-book.com.

Index 411
Taylorpolynomial,142,166
Taylorseries,142
testerror,300
testset,262,284
Tikhonovregularization,265
trace,103
training,12
trainingerror,300
trainingset,260,292
transferfunction,315
transformationmatrix,51
translationvector,63
transpose,25,38
triangleinequality,71,76
truncated SVD,129
Tuckerdecomposition,136
underfitting,271
undirectedgraphicalmodel,283
uniformdistribution,182
univariate,178
unscentedtransform,170
upper-triangularmatrix,101
validationset,263,284
variableselection,316
variance,190
vector,37
vectoraddition,37
vectorspace,37
vectorspacehomomorphism,48
vectorspacewithinnerproduct,73
vectorsubspace,39
weakduality,235
zero-oneloss,381

(cid:13)c 2019M.P.Deisenroth,A.A.Faisal,C.S.Ong.Tobepublishedby Cambridge University Press.
