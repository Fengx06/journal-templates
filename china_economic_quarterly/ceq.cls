\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ceq}[2026/07/05 China Economic Quarterly visual template]

\newif\ifceqshowhead
\DeclareOption{showhead}{\ceqshowheadtrue}
\ProcessOptions\relax

\LoadClass[fontset=none]{ctexart}

\RequirePackage[
  paperwidth=527.216pt,
  paperheight=739.814pt,
  left=68pt,
  right=68pt,
  top=48pt,
  bottom=54pt,
  includehead=false,
  includefoot=false
]{geometry}
\RequirePackage{fontspec}
\RequirePackage{amsmath}
\RequirePackage{unicode-math}
\RequirePackage{booktabs}
\RequirePackage{graphicx}
\RequirePackage{caption}
\RequirePackage{etoolbox}
\RequirePackage{fancyhdr}
\RequirePackage{indentfirst}
\RequirePackage{perpage}
\RequirePackage{titlesec}
\RequirePackage{hyperref}
\RequirePackage[
  backend=biber,
  bibstyle=chinese-cajhss,
  citestyle=authoryear-comp,
  natbib=true,
  uniquename=init,
  gbnamefmt=familyahead,
  sorting=nyt
]{biblatex}
\renewcommand*{\bibleftparen}{（}
\renewcommand*{\bibrightparen}{）}
\renewcommand*{\bibrangedash}{—}
\AtBeginBibliography{%
  \renewcommand*{\bibrangedash}{—}%
  \renewcommand*{\revsdnamepunct}{，}%
  \DeclareDelimFormat{multinamedelim}{，}%
  \DeclareDelimFormat{finalnamedelim}{，and\space}%
}
\DeclareFieldFormat[article,incollection]{title}{“#1”}
\DeclareFieldFormat{journaltitle}{\iffieldequalstr{userd}{chinese}{《#1》}{\mkbibemph{#1}}}
\DeclareFieldFormat{booktitle}{\iffieldequalstr{userd}{chinese}{《#1》}{\mkbibemph{#1}}}
\DeclareFieldFormat{pages}{#1}
\DeclareBibliographyDriver{article}{%
  \printnames{author}%
  \setunit{，}%
  \printfield[title]{title}%
  \setunit{，}%
  \printfield[journaltitle]{journaltitle}%
  \setunit{，}%
  \iffieldequalstr{userd}{chinese}
    {\printtext{\thefield{year}年\iffieldundef{number}{}{第\thefield{number}期}\iffieldundef{pages}{}{，第\thefield{pages}页}}}
    {\printtext{\thefield{year}}\setunit{，}\printtext{\thefield{volume}\iffieldundef{number}{}{\printtext[parens]{\thefield{number}}}}\iffieldundef{pages}{}{\setunit{，}\printtext{\thefield{pages}}}}%
  \finentry}
\DeclareBibliographyDriver{book}{%
  \printnames{author}%
  \setunit{\iffieldequalstr{userd}{chinese}{：}{，}}%
  \printfield{title}%
  \setunit{，}%
  \printlist{location}%
  \setunit{：}%
  \printlist{publisher}%
  \setunit{，}%
  \printtext{\thefield{year}\iffieldequalstr{userd}{chinese}{年}{}}%
  \finentry}
\DeclareBibliographyDriver{incollection}{%
  \printnames{author}%
  \setunit{，}%
  \printfield[title]{title}%
  \setunit{\iffieldequalstr{userd}{chinese}{，见}{\addcomma\space in\space}}%
  \printnames{editor}%
  \iffieldequalstr{userd}{chinese}{编：}{}%
  \printfield[booktitle]{booktitle}%
  \setunit{，}%
  \printlist{location}%
  \setunit{：}%
  \printlist{publisher}%
  \setunit{，}%
  \printtext{\thefield{year}\iffieldequalstr{userd}{chinese}{年}{}}%
  \finentry}
\defbibenvironment{bibliography}
  {\list{[\arabic{enumi}]}
    {\usecounter{enumi}%
     \setlength{\leftmargin}{2.8em}%
     \setlength{\labelwidth}{2.2em}%
     \setlength{\labelsep}{0.6em}%
     \setlength{\itemsep}{0pt}%
     \setlength{\parsep}{0pt}}}
  {\endlist}
  {\item}

\IfFontExistsTF{FangSong}{\setCJKmainfont{FangSong}}{\setCJKmainfont{SimSun}}
\IfFontExistsTF{KaiTi}{\setCJKsansfont{KaiTi}}{\setCJKsansfont{SimSun}}
\IfFontExistsTF{FangSong}{\setCJKmonofont{FangSong}}{\setCJKmonofont{SimSun}}
\IfFontExistsTF{SimHei}{\newCJKfontfamily\ceqhei{SimHei}}{\newCJKfontfamily\ceqhei{SimSun}[AutoFakeBold=2]}
\IfFontExistsTF{FangSong}{\newCJKfontfamily\ceqfangsong{FangSong}}{\newCJKfontfamily\ceqfangsong{SimSun}}
\IfFontExistsTF{KaiTi}{\newCJKfontfamily\ceqkai{KaiTi}}{\newCJKfontfamily\ceqkai{SimSun}}
\IfFontExistsTF{Segoe UI Symbol}{\newfontfamily\ceqsymbol{Segoe UI Symbol}}{\newfontfamily\ceqsymbol{Arial}}
\let\ceqlabel\ceqkai

\setmainfont{Times New Roman}
\IfFontExistsTF{TeX Gyre Termes Math}{\setmathfont{TeX Gyre Termes Math}}{}
\hypersetup{colorlinks=true,linkcolor=black,citecolor=black,urlcolor=black}
\pagestyle{fancy}
\fancyhf{}
\renewcommand{\headrulewidth}{0pt}
\setlength{\parindent}{2em}
\setlength{\parskip}{0pt}
\linespread{1}
\captionsetup{font={normalsize},labelsep=quad}
\MakePerPage{footnote}
\newcommand{\ceqcirclefootnote}[1]{%
  {\ceqsymbol\ifcase#1\or ①\or ②\or ③\or ④\or ⑤\or ⑥\or ⑦\or ⑧\or ⑨\or ⑩\else #1\fi}}
\renewcommand{\thefootnote}{\ceqcirclefootnote{\value{footnote}}}

\setcounter{secnumdepth}{4}
\renewcommand{\thesection}{\chinese{section}}
\renewcommand{\thesubsection}{（\chinese{subsection}）}
\renewcommand{\thesubsubsection}{\arabic{subsubsection}.}
\renewcommand{\theparagraph}{（\arabic{paragraph}）}

\titleformat{\section}[block]
{\centering\ceqkai\fontsize{14pt}{14pt}\selectfont}
{\thesection、}{0pt}{}
\titlespacing*{\section}{0pt}{15pt}{15pt}
\titleformat{\subsection}[block]
{\ceqfangsong\fontsize{9.7pt}{15pt}\selectfont}
{\thesubsection}{0pt}{}
\titlespacing*{\subsection}{2em}{7.5pt}{7.5pt}
\titleformat{\subsubsection}[block]
{\ceqfangsong\fontsize{9.7pt}{15pt}\selectfont}
{\thesubsubsection}{0.5em}{}
\titlespacing*{\subsubsection}{2em}{0pt}{0pt}
\titleformat{\paragraph}[runin]
{\ceqfangsong\fontsize{9.7pt}{15pt}\selectfont}
{\theparagraph}{0pt}{}
\titlespacing*{\paragraph}{2em}{0pt}{0pt}

\newcommand{\ceqmonthname}[1]{%
  \ifcase#1\or January\or February\or March\or April\or May\or June\or July\or August\or September\or October\or November\or December\fi}
\newcommand{\journalvol}{第 \number\numexpr\year-2000\relax 卷第 \number\numexpr(\month+1)/2\relax 期}
\newcommand{\journaldate}{\number\year 年 \number\month 月}
\newcommand{\journalenvol}{Vol. \number\numexpr\year-2000\relax，No. \number\numexpr(\month+1)/2\relax}
\newcommand{\journalendate}{\ceqmonthname{\month}，\number\year}
\newcommand{\ceqifemptycmd}[3]{\ifdefempty{#1}{#2}{#3}}
\ExplSyntaxOn
\int_new:N \l_ceq_volume_int
\int_new:N \l_ceq_issue_int
\NewDocumentCommand{\ceqsetissue}{mm}
{
  \renewcommand{\journalvol}{第 #1 卷第 #2 期}
  \renewcommand{\journalenvol}{Vol.~#1，No.~#2}
}
\NewDocumentCommand{\ceqsetissuedate}{m}
{
  \seq_set_split:Nnn \l_tmpa_seq { - } { #1 }
  \tl_set:Nx \l_tmpa_tl { \seq_item:Nn \l_tmpa_seq { 1 } }
  \int_set:Nn \l_tmpa_int { \seq_item:Nn \l_tmpa_seq { 2 } }
  \int_set:Nn \l_ceq_volume_int { \l_tmpa_tl - 2000 }
  \int_set:Nn \l_ceq_issue_int { (\l_tmpa_int + 1) / 2 }
  \xdef\journaldate{\tl_use:N \l_tmpa_tl~年~\int_use:N \l_tmpa_int~月}
  \xdef\journalendate{\ceqmonthname{\l_tmpa_int}，\tl_use:N \l_tmpa_tl}
  \xdef\journalvol{第~\int_use:N \l_ceq_volume_int~卷第~\int_use:N \l_ceq_issue_int~期}
  \xdef\journalenvol{Vol.~\int_use:N \l_ceq_volume_int，No.~\int_use:N \l_ceq_issue_int}
}
\ExplSyntaxOff
\newcommand{\articletitle}{}
\newcommand{\articleauthors}{}
\newcommand{\articleabstract}{}
\newcommand{\articlekeywords}{}
\newcommand{\articledoi}{}
\newcommand{\articlethanks}{}
\newcommand{\ceqbodyfont}{\rmfamily\ceqfangsong\fontsize{9.7pt}{15pt}\selectfont}
\newcommand{\ceqbibfont}{\rmfamily\ceqfangsong\fontsize{9.7pt}{15pt}\selectfont}

\newcommand{\ceqfirsthead}{%
  \noindent
  \begin{minipage}[t]{0.25\textwidth}
    \ceqfangsong\fontsize{9.7pt}{15pt}\selectfont \journalvol\\ \journaldate
  \end{minipage}%
  \begin{minipage}[t]{0.50\textwidth}
    \centering\ceqfangsong\fontsize{11.2pt}{15pt}\selectfont 经\quad 济\quad 学（季\quad 刊）\\
    \fontsize{11.2pt}{15pt}\selectfont China Economic Quarterly
  \end{minipage}%
  \begin{minipage}[t]{0.25\textwidth}
    \raggedleft\fontsize{9.7pt}{15pt}\selectfont \journalenvol\\ \journalendate
  \end{minipage}
  \par\vspace{9pt}\hrule\vspace{34pt}
}

\newcommand{\ceqmaketitle}{%
  \thispagestyle{empty}
  \ifceqshowhead\ceqfirsthead\fi
  \ceqifemptycmd{\articletitle}{}{\begin{center}{\ceqfangsong\fontsize{17.4pt}{28pt}\selectfont \articletitle\par}\end{center}}
  \ceqifemptycmd{\articleauthors}{}{\vspace{22pt}\begin{center}{\ceqkai\fontsize{13.1pt}{22pt}\selectfont \articleauthors\par}\end{center}}
  \ceqifemptycmd{\articleabstract}{}{\vspace{18pt}{\ceqlabel\fontsize{9.7pt}{15pt}\selectfont 摘\quad 要：}{\rmfamily\ceqfangsong\mdseries\fontsize{9.7pt}{15pt}\selectfont \articleabstract\par}}
  \ceqifemptycmd{\articlekeywords}{}{\vspace{6pt}{\ceqlabel\fontsize{9.7pt}{15pt}\selectfont 关键词：}{\rmfamily\ceqfangsong\mdseries\fontsize{9.7pt}{15pt}\selectfont \articlekeywords\par}}
  \ceqifemptycmd{\articledoi}{}{\vspace{4pt}{\ceqhei DOI：}{\rmfamily\ceqfangsong \articledoi\par}}
  \ceqifemptycmd{\articlethanks}{}{\begingroup\renewcommand{\thefootnote}{*}\footnotetext{\articlethanks}\endgroup}
  \vspace{34pt}
}

\AtBeginDocument{\ceqbodyfont}
\AtBeginBibliography{\ceqbibfont}
