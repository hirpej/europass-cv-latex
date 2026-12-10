% =====================================================================
%  europasscv.cls  -  Europass "modern" CV template (XeLaTeX)
%  All sizes / spacing / colours live here. main.tex only fills content.
%  Needs in the project: OpenSans-{Regular,Bold,Italic,BoldItalic,SemiBold}.ttf,
%                        fa-{solid-900,regular-400,brands-400}.ttf
% =====================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{europasscv}[2026/12/10 Europass modern CV]
\LoadClass[10pt]{article}

\RequirePackage[paperwidth=595bp,paperheight=841bp,
  left=26.1bp,right=25.2bp,top=28.1bp,bottom=36bp,
  headheight=0bp,headsep=0bp,footskip=0bp]{geometry}
\RequirePackage{fontspec}
\setmainfont{OpenSans}[Path=./,Extension=.ttf,
  UprightFont=*-Regular,BoldFont=*-Bold,ItalicFont=*-Italic,BoldItalicFont=*-BoldItalic]
\newfontfamily\sbfont{OpenSans-SemiBold.ttf}[Path=./]
\newfontfamily\faSolid{fa-solid-900.ttf}[Path=./]
\newfontfamily\faRegular{fa-regular-400.ttf}[Path=./]
\newfontfamily\faBrands{fa-brands-400.ttf}[Path=./]
\IfFontExistsTF{TeX Gyre Heros}{\newfontfamily\pnfont{TeX Gyre Heros}}{\newfontfamily\pnfont{OpenSans-Regular.ttf}[Path=./]}
\RequirePackage{xcolor}
\RequirePackage{tikz}
\RequirePackage{fancyhdr}
\RequirePackage{lastpage}
\RequirePackage{etoolbox}
\RequirePackage[hidelinks]{hyperref}

% ---------------- colours ----------------
\definecolor{cHead}{HTML}{404040}
\definecolor{cBody}{HTML}{565656}
\definecolor{cDate}{HTML}{757575}
\definecolor{cOrg}{HTML}{6B6B6B}
\definecolor{cLink}{HTML}{0C56A5}
\definecolor{cSep}{HTML}{D3D3D3}
\definecolor{cBand}{HTML}{004B80}
\definecolor{cRule}{HTML}{4D9ACB}
\definecolor{cPage}{HTML}{82ACD9}
\definecolor{cMiss}{HTML}{D00000}

% ---------------- layout engine ----------------
\setlength{\parindent}{0bp}\setlength{\parskip}{0bp}\setlength{\topskip}{12.7bp}
\lineskiplimit=-\maxdimen
\AtBeginDocument{\raggedright}\frenchspacing\raggedbottom
\interlinepenalty=10000 \clubpenalty=10000 \widowpenalty=10000
\newcommand{\sz}[1]{\fontsize{#1bp}{12.96bp}\selectfont}
\newcommand{\Ln}[3]{\par\vspace{\dimexpr #1bp-#2bp\relax}{\leavevmode\baselineskip=#2bp #3\par}}


% ---- date range:  from = {..}, to = {..}   (to = 1  ->  "Current")
%      result in \cv@dates ; falls back to the old single "dates" key
\AtBeginDocument{\pgfkeys{/proj/link of project/.code={\csdef{proj@link}{#1}}}}
\AtBeginDocument{\pgfkeys{/pub/link of publication/.code={\csdef{pub@link}{#1}}}}
\AtBeginDocument{\pgfkeys{/rec/link of recommendation/.code={\csdef{rec@link}{#1}}}}
\AtBeginDocument{\pgfkeys{/vol/link of institute/.code={\csdef{vol@link}{#1}}}}
\AtBeginDocument{\pgfkeys{/proj/link to project/.code={\csdef{proj@link}{#1}}}}
\AtBeginDocument{\pgfkeys{/pub/link to publication/.code={\csdef{pub@link}{#1}}}}
\AtBeginDocument{\pgfkeys{/rec/link to recommendation/.code={\csdef{rec@link}{#1}}}}
\AtBeginDocument{\pgfkeys{/vol/link to institute/.code={\csdef{vol@link}{#1}}}}
\newcommand{\cv@builddates}[1]{%
  \def\cv@dates{}%
  \cv@ifb{#1}{from}{}{\letcs\cv@tmpf{#1@from}\expandafter\def\expandafter\cv@dates\expandafter{\cv@tmpf}}%
  \cv@ifb{#1}{to}{}{%
    \ifdefempty{\cv@dates}{}{\appto\cv@dates{ – }}%
    \ifboolexpr{test{\ifcsstring{#1@to}{1}} or test{\ifcsstring{#1@to}{\hr{1}}}}
      {\appto\cv@dates{Current}}
      {\letcs\cv@tmpt{#1@to}\expandafter\appto\expandafter\cv@dates\expandafter{\cv@tmpt}}}%
  \ifdefempty{\cv@dates}{\cv@ifb{#1}{dates}{}{\letcs\cv@dates{#1@dates}}}{}}
\newcommand{\semi}[1]{{\sbfont #1}}
\newcommand{\hr}[1]{{\color{cMiss}#1}}          % red text (placeholder)
\newcommand{\miss}[1]{{\color{cMiss}(#1)}}      % red text in parentheses
\newsavebox{\cv@ulb}
\newcommand{\cv@ul}[2]{\leavevmode\sbox\cv@ulb{#2}\rlap{\raisebox{-1.177bp}{\color{#1}\rule{\wd\cv@ulb}{0.554bp}}}\usebox\cv@ulb}
\newcommand{\lk}[2]{\href{#2}{\color{cLink}\cv@ul{cLink}{#1}}}
\newcommand{\vsep}{\hspace{2.9bp}{\color{cSep}|}\hspace{5.4bp}}
\newcommand{\slsep}{\hspace{5.8bp}/ \hspace{2.7bp}}

% primitive lines
\newcommand{\cv@sect}[2]{\Ln{#1}{12.96}{\sz{10.97}\bfseries\color{cHead}%
  \rlap{\smash{\raisebox{-6.2bp}{\color{cRule}\rule{543.7bp}{0.75bp}}}}#2}\nobreak}
\newcommand{\cv@tl}[2]{\Ln{#1}{12.96}{\sz{9.97}\color{cBody}#2}}
\newcommand{\cv@dl}[2]{\Ln{#1}{12.96}{\sz{9.97}\color{cDate}#2}\nobreak}
\newcommand{\cv@ttl}[2]{\Ln{#1}{14.3}{\sz{10.97}\bfseries\color{cHead}#2}\nobreak}
\newcommand{\cv@org}[3]{\Ln{#1}{14.3}{\sz{10.97}{\bfseries\itshape\color{cOrg}#2} {\sz{9.97}\color{cDate}#3}}\nobreak}
\newcommand{\cv@emp}[3]{\Ln{#1}{14.3}{\sz{10.97}{\faRegular\color{cHead}\char"F1AD}\hspace{2.8bp}{\bfseries\itshape\color{cOrg}#2 }{\color{cHead}– #3 }}\nobreak}
\newcommand{\cv@bl}[2]{\Ln{#1}{12.96}{\sz{9.97}\color{cBody}\leftskip=29.9bp\hspace*{-6.9bp}• #2}}
\newcommand{\cv@subh}[2]{\Ln{#1}{12.96}{\sz{9.97}\bfseries\color{cHead}#2}\nobreak}
\newcommand{\cv@titled}[3]{\Ln{#1}{12.96}{\sz{9.97}\color{cBody}{\bfseries\color{cHead}#2 }#3}}

% ---------------- state (picks the right gaps automatically) ----------------
\newif\ifcv@first      % first entry in the current section
\newif\ifcv@firstsub   % first sub-line (bullet / field / language) in current entry
\def\cv@after{31.1}    % gap before the NEXT section heading
\def\cv@fieldgap{19.3} % gap before a \fields line
\def\cv@moregap{13}    % gap before a \moreline
\def\cv@linkgap{19.3}  % gap before a \link line
\newif\ifcv@started

% ---------------- page frame + page number ----------------
\pagestyle{fancy}\fancyhf{}\renewcommand{\headrulewidth}{0bp}
\fancyhead[L]{\begin{tikzpicture}[remember picture,overlay,x=1bp,y=-1bp,shift={(current page.north west)}]
  \fill[cBand] (0,0) -- (595.3,0) -- (595.3,68) -- (578.3,68) -- (578.3,17) -- (17,17) -- (17,68) -- (0,68) -- cycle;
  \fill[cBand] (0,773.9) -- (17,773.9) -- (17,824.9) -- (578.3,824.9) -- (578.3,773.9) -- (595.3,773.9) -- (595.3,841.9) -- (0,841.9) -- cycle;
  \node[anchor=base east,inner sep=0bp,text=cPage] at (570.1,817.8) {\pnfont\sz{9.97}\thepage{} \hspace{-0.7bp}/ \hspace{-1bp}\pageref*{LastPage}};
\end{tikzpicture}}

% =====================================================================
%  HEADER
% =====================================================================
\def\cv@name{}\def\cv@phone{}\def\cv@email{}\def\cv@photo{photo.jpg}
\def\cv@rows{}
\newcommand{\name}[1]{\def\cv@name{#1}}
\newcommand{\phone}[1]{\def\cv@phone{#1}}
\newcommand{\email}[1]{\def\cv@email{#1}}
\newcommand{\photo}[1]{\def\cv@photo{#1}}
% each extra row: icon x, icon dy, icon font+char, label, value
\newcommand{\cv@addrow}[5]{\appto\cv@rows{\cv@row{#1}{#2}{#3}{#4}{#5}}}
\newcommand{\linkedin}[2]{\cv@addrow{148.8}{0.8}{\faBrands\sz{11.62}\char"F08C}{LinkedIn: }{\lk{#1}{#2}}}
\newcommand{\github}[2]{\cv@addrow{148.8}{0.8}{\faSolid\sz{11.62}\char"F2BD}{GitHub: }{\lk{#1}{#2}}}
\newcommand{\website}[2]{\cv@addrow{148.8}{0.8}{\faSolid\sz{11.25}\char"F0AC}{Website: }{\lk{#1}{#2}}}
\newcommand{\home}[1]{\cv@addrow{150.3}{0.2}{\faSolid\sz{11.25}\char"F3C5}{Home: }{#1}}
\newcommand{\headerrow}[2]{\cv@addrow{148.8}{0.8}{\faSolid\sz{11.25}\char"F0DA}{#1: }{#2}}

\newcommand{\makeheader}{%
  \begin{tikzpicture}[remember picture,overlay,x=1bp,y=-1bp,shift={(current page.north west)}]
    \IfFileExists{\cv@photo}{%
      \begin{scope}
        \clip (76.1,112.9) circle (48);
        \node[inner sep=0bp] at (76.1,112.9) {\includegraphics[width=96bp,height=96bp]{\cv@photo}};
      \end{scope}
      \fill[cRule,even odd rule] (76.1,112.9) ellipse (50 and 48) (76.1,112.9) ellipse (48 and 46);}{}
    % Europass logo (top right, first page) - shown if europass-logo.png is in the project
    \IfFileExists{europass-logo.png}{%
      \node[anchor=north west,inner sep=0bp] at (410.73,28.75)
        {\includegraphics[width=157.08bp,height=30.13bp]{europass-logo.png}};}{}
    \tikzset{b/.style={anchor=base west,inner sep=0bp}}
    \node[b,text=cHead] at (148.8,80.7) {\sz{15.96}\bfseries\cv@name\ };
    \ifx\cv@phone\empty\else
      \node[b,text=cBand] at (148.8,101.7) {\faSolid\sz{11.62}\char"F879};
      \node[b,text=cBody] at (162.9,100.7) {\sz{9.97}\textbf{Phone number:} \cv@phone\ };
    \fi
    \ifx\cv@email\empty\else
      \node[b,text=cBand] at (332.9,101.2) {\faSolid\sz{11.25}\char"F0E0};
      \node[b,text=cBody] at (347.1,100.7) {\sz{9.97}\textbf{Email address:} \lk{\cv@email}{mailto:\cv@email}};
    \fi
    \def\cv@y{119.7}%
    \def\cv@row##1##2##3##4##5{%
      \pgfmathsetmacro\cv@iy{\cv@y+##2}%
      \node[b,text=cBand] at (##1,\cv@iy) {##3};
      \node[b,text=cBody] at (162.9,\cv@y) {\sz{9.97}\textbf{##4}##5};
      \pgfmathsetmacro\cv@y{\cv@y+17.95}\xdef\cv@y{\cv@y}}%
    \cv@rows
  \end{tikzpicture}%
  \pgfmathsetmacro\cv@top{max(184.7,\cv@y-17.95+29.1)}%
  \vspace*{\dimexpr \cv@top bp-40.8bp\relax}\cv@startedfalse}

% =====================================================================
%  SECTIONS
% =====================================================================
% \cvsection{TITLE}
\newcommand{\cvsection}[1]{%
  \ifcv@started\cv@sect{\cv@after}{#1 }\else\cv@sect{0}{#1 }\cv@startedtrue\fi
  \cv@firsttrue\cv@langhdrtrue\cv@anylangfalse\def\cv@after{31.1}}

% ---- About me ----
\newcommand{\aboutme}[1]{\cv@tl{27.9}{#1}\def\cv@after{39.3}}

% ---- generic key/value line:  \fields{\field{City}{Izmir}\field{Country}{Turkiye}}
\newif\ifcv@ffirst
\newcommand{\field}[2]{\ifcv@ffirst\cv@ffirstfalse\else\vsep\fi\semi{#1:} #2 }
\newcommand{\fields}[1]{\cv@ffirsttrue\cv@tl{\cv@fieldgap}{#1}}

% ---- extra text line inside any entry ----
\newcommand{\moreline}[1]{\cv@tl{\cv@moregap}{#1}}
% ---- "Link:" line inside any entry: \link{url}  or  \link[shown text]{url}
\newcommand{\link}[2][]{\Ln{\cv@linkgap}{12.96}{\sz{9.97}\color{cBody}\semi{Link:} \ifstrempty{#1}{\lk{#2}{#2}}{\lk{#1}{#2}}}}
% ---- red placeholder link (plain text, no hyperlink)
\newcommand{\redlink}[1]{\Ln{\cv@linkgap}{12.96}{\sz{9.97}\color{cBody}\semi{Link:} \hr{#1}}}

% ---- Education: form style
%  \education{
%     degree = {..}, university = {..}, dates = {..},
%     city = {..}, country = {..}, website = {..},
%     field of study = {..}, level in EQF = {..},
%     type of credits = {..}, number of credits = {..}, final grade = {..},
%     thesis or project = {Thesis | Project},
%     title of thesis or project = {..},
%     description of thesis or project = {..},
%     main subjects = {..},
%     extra[Label] = {text},   (repeat as many times as you want)
%  }
%  Any key left empty (or removed) is simply not printed.
\newcommand{\cv@edukeys}{degree,university,dates,from,to,city,country,website,field of study,level in EQF,type of credits,number of credits,final grade,thesis or project,title of thesis or project,description of thesis or project,main subjects}
\newcommand{\cv@edureset}[1]{\csdef{edu@#1}{}}
\pgfkeys{/edu/.is family}
\newcommand{\cv@edudefine}[1]{\pgfkeys{/edu/#1/.code={\csdef{edu@#1}{##1}}}}
\forcsvlist\cv@edudefine{degree,university,dates,from,to,city,country,website,field of study,level in EQF,type of credits,number of credits,final grade,thesis or project,title of thesis or project,description of thesis or project,main subjects}
\def\edu@extras{}
% extra[Label] = {text}   (any number of them)
\def\cv@tryextra#1[#2]#3\cv@end#4{%
  \ifboolexpr{test{\ifstrequal{#1}{extra}} or test{\ifstrequal{#1}{extra }} or test{\ifstrequal{#1}{Extra}}}
    {\appto\edu@extras{\cv@eduextra{#2}{#4}}}
    {\ClassError{europasscv}{Unknown field "#1" in \string\education}{Check the spelling of the field name.}}}
\pgfkeys{/edu/.unknown/.code={\expandafter\cv@tryextra\pgfkeyscurrentname[]\cv@end{#1}}}
\newcommand{\cv@eduextra}[2]{\ifstrempty{#2}{}{\cv@tl{\cv@edugap}{\ifstrempty{#1}{}{#1: }#2}\def\cv@edugap{13}}}
\newcommand{\cv@ef}[2]{\ifcsempty{edu@#2}{}{\field{#1}{\csuse{edu@#2}}}}
\newcommand{\education}[1]{%
  \forcsvlist\cv@edureset{degree,university,dates,from,to,city,country,website,field of study,level in EQF,type of credits,number of credits,final grade,thesis or project,title of thesis or project,description of thesis or project,main subjects}%
  \def\edu@extras{}\pgfkeys{/edu,#1}%
  \ifboolexpr{test{\ifcsempty{edu@degree}} and test{\ifcsempty{edu@university}}}{}{\cv@eduprint}}
\newcommand{\cv@eduprint}{%
  \ifcv@first\cv@ttl{30}{\csuse{edu@degree} }\cv@firstfalse\else\cv@ttl{24.1}{\csuse{edu@degree} }\fi
  \cv@org{16.5}{\ifcsempty{edu@website}{\csuse{edu@university}}{\href{\csuse{edu@website}}{\csuse{edu@university}}}}%
     {\cv@builddates{edu}\ifdefempty{\cv@dates}{}{[ \cv@dates\ ] }}%
  \def\cv@edugap{19.3}%
  % info line (only non-empty fields)
  \cv@ffirsttrue
  \setbox0=\hbox{\cv@ef{City}{city}\cv@ef{Country}{country}\cv@ef{Field(s) of study}{field of study}%
     \cv@ef{Level in EQF}{level in EQF}\cv@ef{Type of credits}{type of credits}%
     \cv@ef{Number of credits}{number of credits}\cv@ef{Final grade}{final grade}%
     \ifcsempty{edu@title of thesis or project}{}{\field{\ifcsempty{edu@thesis or project}{Thesis}{\csuse{edu@thesis or project}}}{\csuse{edu@title of thesis or project}}}}%
  \ifdim\wd0>0pt
    \cv@ffirsttrue
    \cv@tl{\cv@edugap}{\cv@ef{City}{city}\cv@ef{Country}{country}\cv@ef{Field(s) of study}{field of study}%
     \cv@ef{Level in EQF}{level in EQF}\cv@ef{Type of credits}{type of credits}%
     \cv@ef{Number of credits}{number of credits}\cv@ef{Final grade}{final grade}%
     \ifcsempty{edu@title of thesis or project}{}{\field{\ifcsempty{edu@thesis or project}{Thesis}{\csuse{edu@thesis or project}}}{\csuse{edu@title of thesis or project}}}}%
    \def\cv@edugap{24.3}\fi
  \ifcsempty{edu@description of thesis or project}{}{%
    \cv@tl{\cv@edugap}{\semi{\ifcsempty{edu@thesis or project}{Thesis}{\csuse{edu@thesis or project}} description:} \csuse{edu@description of thesis or project}}\def\cv@edugap{24.3}}%
  \ifcsempty{edu@main subjects}{}{\cv@tl{\cv@edugap}{Main subjects: \csuse{edu@main subjects}}\def\cv@edugap{13}}%
  \edu@extras
  \def\cv@fieldgap{19.3}\def\cv@moregap{13}\def\cv@after{26.4}}
\newcommand{\subjects}[1]{\cv@tl{24.3}{Main subjects: #1}}

% ---- Work: form style
%  \work{
%     company = {..}, website = {..}, city = {..}, country = {..},
%     job title = {..}, employment type = {1 full-time | 2 part-time},
%     work location = {1 on-site | 2 remote}, dates = {..},
%     duties = { line 1 <enter> line 2 <enter> ... },  (one bullet per line)
%     duty = {..},                             (one single bullet)
%     areas = {..},                            (bullet "Areas: ...")
%     extra[Label] = {..},  ...                (bullet "Label: text")
%  }
%  Empty items are not printed. Whole entry hidden if company and job title are empty.
\pgfkeys{/work/.is family}
\newcommand{\cv@workdefine}[1]{\pgfkeys{/work/#1/.code={\csdef{work@#1}{##1}}}}
\forcsvlist\cv@workdefine{company,website,city,country,job title,employment type,work location,dates,from,to}
\newcommand{\cv@workreset}[1]{\csdef{work@#1}{}}
\def\work@items{}
\pgfkeys{/work/duty/.code={\ifstrempty{#1}{}{\appto\work@items{\duty{#1}}}}}
\def\work@areas{}
\pgfkeys{/work/areas/.code={\def\work@areas{#1}}}
\def\cv@trywextra#1[#2]#3\cv@end#4{%
  \ifboolexpr{test{\ifstrequal{#1}{extra}} or test{\ifstrequal{#1}{extra }} or test{\ifstrequal{#1}{Extra}}}
    {\ifstrempty{#4}{}{\appto\work@items{\duty{\ifstrempty{#2}{}{#2: }#4}}}}
    {\ClassError{europasscv}{Unknown field "#1" in \string\work}{Check the spelling of the field name.}}}
\pgfkeys{/work/.unknown/.code={\expandafter\cv@trywextra\pgfkeyscurrentname[]\cv@end{#1}}}
% \work reads its block with line breaks kept, so that "duties" can
% turn every new line into a bullet.
\def\cv@nl{ }
\newcommand{\cv@workkeys}[1]{\pgfkeys{/work,#1}}
\newcommand{\work}{\begingroup\catcode`\^^M=\active\cv@workgrab}
\ExplSyntaxOn
\tl_new:N \l__cv_work_tl
\seq_new:N \l__cv_duty_seq
\cs_new_protected:Npn \cv@workgrab #1
  {
    \endgroup
    \tl_set:Nn \l__cv_work_tl {#1}
    % active end-of-line -> \cv@nl
    \regex_replace_all:nnN { \cA\x{0D} } { \c{cv@nl} } \l__cv_work_tl
    % drop line breaks that are only layout (after commas, after an opening
    % brace, before a closing brace, at the very start)
    \regex_replace_all:nnN { \, (\s* \c{cv@nl})+ } { \, } \l__cv_work_tl
    \regex_replace_all:nnN { \cB. (\s* \c{cv@nl})+ } { \cB\{ } \l__cv_work_tl
    \regex_replace_all:nnN { (\c{cv@nl} \s*)+ \cE. } { \cE\} } \l__cv_work_tl
    \regex_replace_all:nnN { \A (\s* \c{cv@nl})+ } { } \l__cv_work_tl
    \forcsvlist\cv@workreset{company,website,city,country,job~title,employment~type,work~location,dates,from,to}
    \def\work@items{}\def\work@areas{}
    \exp_args:No \cv@workkeys { \l__cv_work_tl }
    \ifboolexpr{test{\ifcsempty{work@company}}~and~test{\ifcsempty{work@job~title}}}{}{\cv@workprint}
  }
% duties = { line 1  <enter>  line 2  <enter> ... }  -> one bullet per line
\cs_new_protected:Npn \cv@addduties #1
  {
    \seq_set_split:Nnn \l__cv_duty_seq { \cv@nl } {#1}
    \seq_map_inline:Nn \l__cv_duty_seq
      {
        \tl_set:Nn \l_tmpa_tl {##1}
        % an empty \hr{} line counts as empty
        \regex_replace_all:nnN { \c{hr} \s* \cB. \s* \cE. } { } \l_tmpa_tl
        \tl_if_blank:VF \l_tmpa_tl { \appto\work@items{\duty{##1}} }
      }
  }
\ExplSyntaxOff
\pgfkeys{/work/duties/.code={\cv@addduties{#1}}}
\newcommand{\cv@workprint}{%
  \def\cv@wloc{}%
  \ifcsstring{work@work location}{2}{\def\cv@wloc{Remote}}{%
    \ifcsempty{work@city}{}{\def\cv@wloc{\csuse{work@city}}}%
    \ifcsempty{work@country}{}{\ifdefempty{\cv@wloc}{\def\cv@wloc{\csuse{work@country}}}{\appto\cv@wloc{, \csuse{work@country}}}}}%
  \def\cv@wtype{}%
  \ifcsstring{work@employment type}{1}{\def\cv@wtype{ (Full-time)}}{}%
  \ifcsstring{work@employment type}{2}{\def\cv@wtype{ (Part-time)}}{}%
  \def\cv@wco{\ifcsempty{work@website}{\csuse{work@company}}{\href{\csuse{work@website}}{\csuse{work@company}}}}%
  \ifcv@first\def\cv@g{30}\cv@firstfalse\else\def\cv@g{24.1}\fi
  \ifdefempty{\cv@wloc}
    {\Ln{\cv@g}{14.3}{\sz{10.97}{\faRegular\color{cHead}\char"F1AD}\hspace{2.8bp}{\bfseries\itshape\color{cOrg}\cv@wco}}\nobreak}
    {\cv@emp{\cv@g}{\cv@wco}{\cv@wloc}}%
  \ifcsempty{work@job title}{}{\cv@ttl{26.7}{\csuse{work@job title}\cv@wtype{} }}%
  \cv@builddates{work}\ifdefempty{\cv@dates}{}{\cv@dl{21}{[ \cv@dates\ ] }}%
  \cv@firstsubtrue\work@items
  % "Areas" = plain line (no bullet), always after the bullets
  \expandafter\cv@isblankhrM\expandafter{\work@areas}{}{%
    \ifcv@firstsub\def\cv@g{19.7}\else\def\cv@g{15.5}\fi
    \cv@tl{\cv@g}{\semi{Areas:} \work@areas}}%
  \def\cv@after{26.3}}
\newcommand{\duty}[1]{\ifcv@firstsub\cv@bl{19.7}{#1}\cv@firstsubfalse\else\cv@bl{13}{#1}\fi}

% ---- Skills: form style
%  \skillgroup{
%     title  = {Group title},
%     skills = {skill, skill, skill},
%  }
%  Empty skills (or an empty \hr{}) are skipped; empty group is hidden.
\newcommand{\cv@sk}[1]{\ifcv@ffirst\cv@ffirstfalse\else\slsep\fi#1}
\newcommand{\cv@skchk}[1]{\cv@isblankhr{#1}{}{\listadd\cv@sklist{#1}}}
\pgfkeys{/skill/.is family,
  /skill/title/.code={\def\sk@title{#1}},
  /skill/skills/.code={\def\sk@skills{#1}}}
\ExplSyntaxOn
\cs_new_protected:Npn \cv@isblankhr #1 #2 #3
  {
    \tl_set:Nn \l_tmpb_tl {#1}
    \regex_replace_all:nnN { \c{hr} \s* \cB. \s* \cE. } { } \l_tmpb_tl
    \tl_if_blank:VTF \l_tmpb_tl {#2} {#3}
  }
% same, for a macro holding the text
\cs_new_protected:Npn \cv@isblankhrM #1 { \exp_args:No \cv@isblankhr {#1} }
\ExplSyntaxOff
\newcommand{\skillgroup}[1]{%
  \def\sk@title{}\def\sk@skills{}\pgfkeys{/skill,#1}%
  \def\cv@sklist{}\expandafter\forcsvlist\expandafter\cv@skchk\expandafter{\sk@skills}%
  \ifboolexpr{test{\ifdefempty{\cv@sklist}} and test{\cv@isblankhrM{\sk@title}}}{}{%
    \cv@isblankhrM{\sk@title}{}{%
      \ifcv@first\cv@subh{28.9}{\sk@title}\cv@firstfalse\else\cv@subh{24}{\sk@title}\fi}%
    \ifdefempty{\cv@sklist}{}{\cv@ffirsttrue\cv@tl{15}{\forlistloop\cv@sk\cv@sklist}}%
    \def\cv@after{27.4}}}

% ---- Languages: form style
%  \mothertongue{Persian}                     (empty -> hidden)
%  \lang{
%     language = {English},
%     listening = {B2}, reading = {C1}, writing = {B2},
%     spoken production = {C1}, spoken interaction = {C1},
%  }
%  \languagelevels    (grey legend; printed only if some \lang was printed)
\newif\ifcv@langhdr   % "Other language(s):" still to be printed
\newif\ifcv@anylang
\newcommand{\mothertongue}[1]{\cv@isblankhr{#1}{}{%
  \ifcv@first\def\cv@g{28.7}\cv@firstfalse\else\def\cv@g{24}\fi
  \Ln{\cv@g}{12.96}{\sz{10.97}\color{cBody}{\bfseries\addfontfeature{LetterSpace=-2.4}Mother tongue(s):} #1 }\def\cv@after{26.4}}}
\pgfkeys{/lang/.is family}
\newcommand{\cv@langdefine}[1]{\pgfkeys{/lang/#1/.code={\csdef{lang@#1}{##1}}}}
\forcsvlist\cv@langdefine{language,listening,reading,writing,spoken production,spoken interaction}
\newcommand{\cv@langreset}[1]{\csdef{lang@#1}{}}
\newcommand{\cv@lv}[3]{% #1 key  #2 LABEL  #3 space before
  \expandafter\cv@isblankhrM\expandafter{\csname lang@#1\endcsname}{}{%
    \ifcv@ffirst\cv@ffirstfalse\else\hspace{#3}\fi\textbf{#2 }\csuse{lang@#1}}}
\newcommand{\lang}[1]{%
  \forcsvlist\cv@langreset{language,listening,reading,writing,spoken production,spoken interaction}%
  \pgfkeys{/lang,#1}%
  \expandafter\cv@isblankhrM\expandafter{\csname lang@language\endcsname}{}{%
    \ifcv@langhdr
      \ifcv@first\def\cv@g{28.7}\cv@firstfalse\else\def\cv@g{24}\fi
      \Ln{\cv@g}{12.96}{\sz{9.97}\bfseries\color{cBody}Other language(s): }\nobreak\cv@langhdrfalse
      \Ln{18.9}{12.96}{\sz{10.97}\bfseries\color{cHead}\csuse{lang@language} }\nobreak
    \else\Ln{24}{12.96}{\sz{10.97}\bfseries\color{cHead}\csuse{lang@language} }\nobreak\fi
    \cv@ffirsttrue
    \setbox0=\hbox{\cv@lv{listening}{LISTENING}{5.5bp}\cv@lv{reading}{READING}{5.5bp}\cv@lv{writing}{WRITING}{5.5bp}}%
    \def\cv@g{18}%
    \ifdim\wd0>0pt
      \cv@ffirsttrue
      \Ln{18}{12.96}{\sz{9.97}\color{cOrg}\cv@lv{listening}{LISTENING}{5.5bp}\cv@lv{reading}{READING}{5.5bp}\cv@lv{writing}{WRITING}{5.5bp}}\nobreak
      \def\cv@g{17.9}\fi
    \cv@ffirsttrue
    \setbox0=\hbox{\cv@lv{spoken production}{SPOKEN PRODUCTION}{5.6bp}\cv@lv{spoken interaction}{SPOKEN INTERACTION}{5.6bp}}%
    \ifdim\wd0>0pt
      \cv@ffirsttrue
      \Ln{\cv@g}{12.96}{\sz{9.97}\color{cOrg}\cv@lv{spoken production}{SPOKEN PRODUCTION}{5.6bp}\cv@lv{spoken interaction}{SPOKEN INTERACTION}{5.6bp}}\fi
    \cv@anylangtrue\def\cv@after{26.4}}}
\newcommand{\languagelevels}{\ifcv@anylang\Ln{23.7}{12.96}{\sz{9.97}\itshape\color{cDate}Levels: A1 and A2: Basic user; B1 and B2: Independent user; C1 and C2: Proficient user}\def\cv@after{26.2}\fi}

% ---- shared "dated" entry: [ date ] + Bold title + description
\newcommand{\cv@dated}[4]{% #1 date line  #2 title  #3 description  #4 link gap
  \ifcv@first\cv@dl{28.9}{#1}\cv@firstfalse\else\cv@dl{27.7}{#1}\fi
  \cv@titled{14.9}{#2}{#3}\def\cv@linkgap{#4}\def\cv@after{31.1}}

% ---- Projects: form style
%  \project{
%     title = {..}, dates = {..}, description = {..},
%     link = {https://..},
%     extra[Label] = {..},   (extra lines "Label: text", as many as you want)
%  }
%  Empty items are not printed; whole entry hidden if title is empty.
\pgfkeys{/proj/.is family}
\newcommand{\cv@projdefine}[1]{\pgfkeys{/proj/#1/.code={\csdef{proj@#1}{##1}}}}
\forcsvlist\cv@projdefine{title,dates,from,to,description,link}
\newcommand{\cv@projreset}[1]{\csdef{proj@#1}{}}
\def\proj@extras{}
\def\cv@tryprojextra#1[#2]#3\cv@end#4{%
  \ifboolexpr{test{\ifstrequal{#1}{extra}} or test{\ifstrequal{#1}{extra }} or test{\ifstrequal{#1}{Extra}}}
    {\cv@isblankhr{#4}{}{\appto\proj@extras{\cv@tl{14}{\ifstrempty{#2}{}{\semi{#2:} }#4}}}}
    {\ClassError{europasscv}{Unknown field "#1" in \string\project}{Check the spelling of the field name.}}}
\pgfkeys{/proj/.unknown/.code={\expandafter\cv@tryprojextra\pgfkeyscurrentname[]\cv@end{#1}}}
\newcommand{\cv@pv}[1]{\csname proj@#1\endcsname}
\newcommand{\project}[1]{%
  \forcsvlist\cv@projreset{title,dates,from,to,description,link}\def\proj@extras{}%
  \pgfkeys{/proj,#1}%
  \expandafter\cv@isblankhrM\expandafter{\csname proj@title\endcsname}{}{%
    \ifcv@first\def\cv@g{28.9}\cv@firstfalse\else\def\cv@g{27.7}\fi
    \cv@builddates{proj}\ifdefempty{\cv@dates}{}{\cv@dl{\cv@g}{[ \cv@dates\ ] }\def\cv@g{14.9}}%
    \cv@titled{\cv@g}{\cv@pv{title}}{\cv@pv{description}}%
    \proj@extras
    \cv@labellinkfrom{18.4}{proj}{link}{Link to the Project}%
    \def\cv@linkgap{18.4}\def\cv@moregap{14}\def\cv@after{31.1}}}

% =====================================================================
%  Generic "form" engine for the sections below
%  \cv@form{family}{printer}  reads  { key = {value}, ... }  keeping line
%  breaks, so a multi-line description keeps its lines.
% =====================================================================
\newcommand{\cv@defform}[2]{% #1 family  #2 key list
  \csdef{cv@keys@#1}{#2}%
  \pgfkeys{/#1/.is family}%
  \def\cv@tmpfam{#1}\forcsvlist\cv@defformkey{#2}%
  \pgfkeys{/#1/.unknown/.code={\cv@unknownkey{#1}{##1}}}}
\newcommand{\cv@defformkey}[1]{\expandafter\cv@defformkeyB\expandafter{\cv@tmpfam}{#1}}
\newcommand{\cv@defformkeyB}[2]{\pgfkeys{/#1/#2/.code={\csdef{#1@#2}{##1}}}}
\newcommand{\cv@unknownkey}[2]{\expandafter\cv@genextra\pgfkeyscurrentname[]\cv@end{#1}{#2}}
\def\cv@genextra#1[#2]#3\cv@end#4#5{%
  \ifboolexpr{test{\ifstrequal{#1}{extra}} or test{\ifstrequal{#1}{extra }} or test{\ifstrequal{#1}{Extra}}}
    {\cv@isblankhr{#5}{}{\csappto{#4@extras}{\cv@xline{#2}{#5}}}}
    {\ClassError{europasscv}{Unknown field "#1"}{Check the spelling of the field name.}}}
\newcommand{\cv@xline}[2]{\cv@tl{\cv@xg}{\ifblank{#1}{}{\semi{#1:} }{\let\cv@nl\newline#2}}\def\cv@xg{15}}
\newcommand{\cv@formreset}[1]{\csdef{#1@extras}{}\def\cv@tmpfam{#1}%
  \letcs\cv@tmplist{cv@keys@#1}\expandafter\forcsvlist\expandafter\cv@formresetkey\expandafter{\cv@tmplist}}
\newcommand{\cv@formresetkey}[1]{\csdef{\cv@tmpfam @#1}{}}
\newcommand{\cv@formkeys}[2]{\pgfkeys{/#1,#2}}
\newcommand{\cv@v}[2]{\csuse{#1@#2}}                         % value
\newcommand{\cv@ml}[2]{{\let\cv@nl\newline\csuse{#1@#2}}}     % value, keeps its line breaks
\newcommand{\cv@ifb}[2]{\expandafter\cv@isblankhrM\expandafter{\csname #1@#2\endcsname}} % {T}{F}
\newcommand{\cv@ff}[3]{\cv@ifb{#2}{#3}{}{\field{#1}{\cv@v{#2}{#3}}}} % field if filled
% fields line, only if at least one field is filled
\newcommand{\cv@fieldsline}[1]{\setbox0=\hbox{\cv@ffirsttrue#1}%
  \ifdim\wd0>0pt \cv@ffirsttrue\cv@tl{\cv@g}{#1}\def\cv@g{19.3}\fi}
\newcommand{\cv@form}[2]{\begingroup\catcode`\^^M=\active\cv@formgrab{#1}{#2}}
\ExplSyntaxOn
\tl_new:N \l__cv_form_tl
\cs_new_protected:Npn \cv@formgrab #1 #2 #3
  {
    \endgroup
    \tl_set:Nn \l__cv_form_tl {#3}
    \regex_replace_all:nnN { \cA\x{0D} } { \c{cv@nl} } \l__cv_form_tl
    \regex_replace_all:nnN { \, (\s* \c{cv@nl})+ } { \, } \l__cv_form_tl
    \regex_replace_all:nnN { \cB. (\s* \c{cv@nl})+ } { \cB\{ } \l__cv_form_tl
    \regex_replace_all:nnN { (\c{cv@nl} \s*)+ \cE. } { \cE\} } \l__cv_form_tl
    \regex_replace_all:nnN { \A (\s* \c{cv@nl})+ } { } \l__cv_form_tl
    \regex_replace_all:nnN { (\c{cv@nl} \s*)+ \Z } { } \l__cv_form_tl
    \cv@formreset{#1}
    \exp_args:Nno \cv@formkeys {#1} { \l__cv_form_tl }
    #2
  }
% Links: the address may be wrapped in \hr{..} (red) and may miss
% "https://" - both are handled; the link is always clickable.
\tl_new:N \l__cv_url_tl
\bool_new:N \l__cv_red_bool
\cs_new_protected:Npn \cv@prepurl #1
  {
    \tl_set:Nn \l__cv_url_tl {#1}
    \bool_set_false:N \l__cv_red_bool
    \regex_match:nVT { \c{hr} } \l__cv_url_tl { \bool_set_true:N \l__cv_red_bool }
    \regex_replace_all:nnN { \c{hr} \s* \cB. (.*?) \cE. } { \1 } \l__cv_url_tl
    \regex_replace_all:nnN { \s } { } \l__cv_url_tl
    \regex_match:nVF { \:\/\/ | \A mailto\: } \l__cv_url_tl
      { \tl_put_left:Nx \l__cv_url_tl { https \c_colon_str // } }
  }
% Mode of learning: a number 1-7 is turned into its Europass name
\tl_new:N \l__cv_mode_tl
\cs_new_protected:Npn \cv@modeprint #1
  {
    \tl_set:Nn \l__cv_mode_tl {#1}
    \bool_set_false:N \l__cv_red_bool
    \regex_match:nVT { \c{hr} } \l__cv_mode_tl { \bool_set_true:N \l__cv_red_bool }
    \regex_replace_all:nnN { \c{hr} \s* \cB. (.*?) \cE. } { \1 } \l__cv_mode_tl
    \regex_replace_all:nnN { \A \s+ | \s+ \Z } { } \l__cv_mode_tl
    \str_case_e:nnF { \tl_to_str:N \l__cv_mode_tl }
      {
        {1} { \tl_set:Nn \l__cv_mode_tl {Work~based} }
        {2} { \tl_set:Nn \l__cv_mode_tl {Project~based} }
        {3} { \tl_set:Nn \l__cv_mode_tl {Presential} }
        {4} { \tl_set:Nn \l__cv_mode_tl {Online} }
        {5} { \tl_set:Nn \l__cv_mode_tl {Hybrid} }
        {6} { \tl_set:Nn \l__cv_mode_tl {Blended} }
        {7} { \tl_set:Nn \l__cv_mode_tl {Research-Lab~based} }
      }
      { }
    \bool_if:NTF \l__cv_red_bool { \hr{\l__cv_mode_tl} } { \l__cv_mode_tl }
  }
\cs_new_protected:Npn \cv@hrefurl #1 { \exp_args:NV \href \l__cv_url_tl {#1} }
\cs_new_protected:Npn \cv@linkline #1 #2
  {
    \cv@prepurl {#2}
    \bool_if:NTF \l__cv_red_bool
      { \Ln{#1}{12.96}{\sz{9.97}\color{cBody}\semi{Link:}~\cv@hrefurl{\hr{#2}}} }
      { \Ln{#1}{12.96}{\sz{9.97}\color{cBody}\semi{Link:}~\cv@hrefurl{\color{cLink}\cv@ul{cLink}{#2}}} }
  }
% Link shown as a clickable label instead of the raw address
\cs_new_protected:Npn \cv@labellink #1 #2 #3
  {
    \cv@prepurl {#2}
    \bool_if:NTF \l__cv_red_bool
      { \Ln{#1}{12.96}{\sz{9.97}\cv@hrefurl{\color{cMiss}\cv@ul{cMiss}{#3}}} }
      { \Ln{#1}{12.96}{\sz{9.97}\cv@hrefurl{\color{cLink}\cv@ul{cLink}{#3}}} }
  }
\cs_new_protected:Npn \cv@labellinkfrom #1 #2 #3 #4 % gap, family, key, label
  {
    \cv@ifb{#2}{#3}{}{ \letcs\cv@tmpl{#2@#3} \exp_args:Nno \cv@labellink {#1} { \cv@tmpl } {#4} }
  }
\cs_new_protected:Npn \cv@linkfrom #1 #2 #3 % gap, family, key
  {
    \cv@ifb{#2}{#3}{}{ \letcs\cv@tmpl{#2@#3} \exp_args:Nno \cv@linkline {#1} { \cv@tmpl } }
  }
\ExplSyntaxOff
\newcommand{\cv@startentry}{\ifcv@first\def\cv@g{28.9}\cv@firstfalse\else\def\cv@g{27.7}\fi}

% ---- Publications
\cv@defform{pub}{title,date,authors,journal,link}
\newcommand{\publication}{\cv@form{pub}{\cv@pubprint}}
\newcommand{\cv@pubprint}{\cv@ifb{pub}{title}{}{%
  \cv@startentry
  \cv@ifb{pub}{date}{}{\cv@dl{\cv@g}{[\cv@v{pub}{date}] }\def\cv@g{14.9}}%
  \Ln{\cv@g}{12.96}{\sz{9.97}\bfseries\color{cHead}\cv@v{pub}{title}}\def\cv@g{15}%
  \cv@fieldsline{\cv@ff{Authors}{pub}{authors}\cv@ff{Journal Name}{pub}{journal}}%
  \let\cv@xg\cv@g\csuse{pub@extras}%
  \cv@labellinkfrom{19.3}{pub}{link}{Link to the Publication}%
  \def\cv@after{31.1}}}

% ---- Certifications
\cv@defform{cert}{title,issuer,date,description,mode of learning,valid until,credential id,link}
\pgfkeys{/cert/link to certificate/.code={\csdef{cert@link}{#1}}}
\newcommand{\certification}{\cv@form{cert}{\cv@certprint}}
\newcommand{\cv@certprint}{\cv@ifb{cert}{title}{}{%
  \cv@startentry
  \def\cv@dline{}%
  \cv@ifb{cert}{issuer}{}{\appto\cv@dline{\cv@v{cert}{issuer}}}%
  \cv@ifb{cert}{date}{}{\ifdefempty{\cv@dline}{}{\appto\cv@dline{, }}\appto\cv@dline{\cv@v{cert}{date}}}%
  \ifdefempty{\cv@dline}{}{\cv@dl{\cv@g}{[ \cv@dline\ ] }\def\cv@g{15}}%
  \cv@titled{\cv@g}{\cv@v{cert}{title}}{\cv@ml{cert}{description}}\def\cv@g{22.5}%
  \cv@ifb{cert}{mode of learning}{}{\letcs\cv@tmpm{cert@mode of learning}\cv@tl{\cv@g}{\textbf{Mode of learning:} \expandafter\cv@modeprint\expandafter{\cv@tmpm} }\def\cv@g{19.3}}%
  \cv@fieldsline{\cv@ff{Valid until}{cert}{valid until}\cv@ff{Credential ID}{cert}{credential id}}%
  \let\cv@xg\cv@g\csuse{cert@extras}%
  \cv@labellinkfrom{19.3}{cert}{link}{Link to the Certificate}%
  \def\cv@after{31.1}}}

% ---- Honours and awards
\cv@defform{hon}{title,awarding institution,date,description,link}
\pgfkeys{/hon/title of honor/.code={\csdef{hon@title}{#1}},
         /hon/link to award page/.code={\csdef{hon@link}{#1}}}
\newcommand{\honour}{\cv@form{hon}{\cv@honprint}}
\newcommand{\cv@honprint}{\cv@ifb{hon}{title}{}{%
  \cv@startentry
  \def\cv@dline{}%
  \cv@ifb{hon}{date}{}{\appto\cv@dline{[ \cv@v{hon}{date} ] }}%
  \cv@ifb{hon}{awarding institution}{}{\appto\cv@dline{\cv@v{hon}{awarding institution} }}%
  \ifdefempty{\cv@dline}{}{\cv@dl{\cv@g}{\cv@dline}\def\cv@g{14.9}}%
  \cv@titled{\cv@g}{\cv@v{hon}{title}}{\cv@ml{hon}{description}}%
  \def\cv@xg{15}\csuse{hon@extras}%
  \cv@labellinkfrom{19.4}{hon}{link}{Link to the Award}%
  \def\cv@after{31.1}}}

% ---- Recommendations
\cv@defform{rec}{name,position,text,email,phone,link}
\pgfkeys{/rec/name of recommender/.code={\csdef{rec@name}{#1}},
         /rec/recommendation text/.code={\csdef{rec@text}{#1}}}
\newcommand{\recommendation}{\cv@form{rec}{\cv@recprint}}
\newcommand{\cv@recprint}{\cv@ifb{rec}{name}{}{%
  \cv@startentry
  \cv@tl{\cv@g}{\semi{Name:}\textbf{ \cv@v{rec}{name} }\cv@ifb{rec}{position}{}{\hspace{2.9bp}{\bfseries\color{cSep}|}\hspace{2.8bp} \cv@v{rec}{position} }}\nobreak
  \cv@ifb{rec}{text}{}{\cv@tl{15}{{\def\cv@nl{\par\vspace{2.04bp}}\csuse{rec@text}}}}%
  \def\cv@g{13.7}%
  \cv@fieldsline{\cv@ff{Email}{rec}{email}\cv@ff{Phone number}{rec}{phone}}%
  \def\cv@xg{15}\csuse{rec@extras}%
  \cv@labellinkfrom{18.1}{rec}{link}{Link to the Recommendation}%
  \def\cv@after{31.1}}}

% ---- Volunteering
\cv@defform{vol}{role,organisation,dates,from,to,description,link}
\newcommand{\volunteer}{\cv@form{vol}{\cv@volprint}}
\newcommand{\cv@volprint}{%
  \ifboolexpr{test{\cv@ifb{vol}{role}} and test{\cv@ifb{vol}{organisation}}}{}{%
  \cv@startentry
  \def\cv@dline{}%
  \cv@builddates{vol}\ifdefempty{\cv@dates}{}{\eappto\cv@dline{[ \expandonce{\cv@dates}\ ] }}%
  \cv@ifb{vol}{organisation}{}{\appto\cv@dline{\cv@v{vol}{organisation} }}%
  \ifdefempty{\cv@dline}{}{\cv@dl{\cv@g}{\cv@dline}\def\cv@g{14.9}}%
  \cv@ifb{vol}{role}%
    {\cv@ifb{vol}{description}{}{\cv@tl{\cv@g}{{\def\cv@nl{\par\vspace{1.04bp}}\csuse{vol@description}}}}}%
    {\cv@titled{\cv@g}{\cv@v{vol}{role}}{{\def\cv@nl{\par\vspace{1.04bp}}\csuse{vol@description}}}}%
  \def\cv@xg{14}\csuse{vol@extras}%
  \cv@labellinkfrom{18.4}{vol}{link}{Link to the Institute}%
  \def\cv@after{31.1}}}

% ---- free-form entry for any custom section:  \entry{date line}{Title}{Description}
\newcommand{\entry}[3]{\cv@dated{#1}{#2}{#3}{19.3}\def\cv@moregap{15}\def\cv@fieldgap{15}}
\endinput
