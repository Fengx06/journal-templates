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
\RequirePackage[authoryear]{natbib}
\setcitestyle{open={（},close={）},aysep={，},yysep={；},notesep={：}}
\renewcommand{\refname}{参考文献}

\makeatletter
\renewcommand\NAT@spacechar{ }
\renewcommand\NAT@nmfmt[1]{#1}
\renewcommand\NAT@biblabel[1]{[#1]\hfill}
\renewcommand\NAT@bibsetup[1]{%
  \settowidth\labelwidth{\@biblabel{#1}}%
  \setlength{\leftmargin}{\labelwidth}%
  \addtolength{\leftmargin}{\labelsep}%
  \setlength{\itemsep}{\bibsep}%
  \setlength{\parsep}{\z@}}
\makeatother

\IfFontExistsTF{FangSong}{\setCJKmainfont[AutoFakeBold=2,AutoFakeSlant=0.2]{FangSong}}{\setCJKmainfont[AutoFakeBold=2,AutoFakeSlant=0.2]{SimSun}}
\IfFontExistsTF{KaiTi}{\setCJKsansfont{KaiTi}}{\setCJKsansfont{SimSun}}
\IfFontExistsTF{FangSong}{\setCJKmonofont{FangSong}}{\setCJKmonofont{SimSun}}
\IfFontExistsTF{SimHei}{\newCJKfontfamily\ceqhei{SimHei}}{\newCJKfontfamily\ceqhei{SimSun}[AutoFakeBold=2]}
\IfFontExistsTF{FangSong}{\newCJKfontfamily\ceqfangsong{FangSong}[AutoFakeBold=2,AutoFakeSlant=0.2]}{\newCJKfontfamily\ceqfangsong{SimSun}[AutoFakeBold=2,AutoFakeSlant=0.2]}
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
\setlength{\emergencystretch}{2em}
\linespread{1}
\renewcommand{\arraystretch}{1.15}
\captionsetup{font={normalsize},labelsep=quad}
\DeclareCaptionLabelFormat{ceqsubfigure}{（#2）}
\AtBeginDocument{\captionsetup[subfigure]{labelformat=ceqsubfigure}}
\MakePerPage{footnote}
\newcommand{\ceqcirclefootnote}[1]{%
  {\ceqsymbol\ifcase#1\or ①\or ②\or ③\or ④\or ⑤\or ⑥\or ⑦\or ⑧\or ⑨\or ⑩\else #1\fi}}
\renewcommand{\thefootnote}{\ceqcirclefootnote{\value{footnote}}}

\setcounter{secnumdepth}{4}
\renewcommand{\thesection}{\chinese{section}}
\renewcommand{\thesubsection}{（\chinese{subsection}）}
\renewcommand{\thesubsubsection}{\arabic{subsubsection}.}
\renewcommand{\theparagraph}{（\arabic{paragraph}）}

\makeatletter
\let\ceq@appendix\appendix
\renewcommand{\appendix}{%
  \ceq@appendix
  \setcounter{table}{0}%
  \setcounter{figure}{0}%
  \setcounter{equation}{0}%
  \renewcommand{\thetable}{\Alph{section}.\arabic{table}}%
  \renewcommand{\thefigure}{\Alph{section}.\arabic{figure}}%
  \renewcommand{\theequation}{\Alph{section}.\arabic{equation}}%
}
\makeatother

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
{\rmfamily\ceqfangsong\bfseries\fontsize{9pt}{15pt}\selectfont}
{}{0pt}{}
\titlespacing*{\paragraph}{2em}{0pt}{0.5em}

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
\newcommand{\ceqtitle}[1]{\renewcommand{\articletitle}{#1}}
\newcommand{\ceqauthors}[1]{\renewcommand{\articleauthors}{#1}}
\newcommand{\ceqabstract}[1]{\renewcommand{\articleabstract}{#1}}
\newcommand{\ceqkeywords}[1]{\renewcommand{\articlekeywords}{#1}}
\newcommand{\ceqdoi}[1]{\renewcommand{\articledoi}{#1}}
\newcommand{\ceqthanks}[1]{\renewcommand{\articlethanks}{#1}}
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
\AtBeginEnvironment{thebibliography}{\ceqbibfont}
