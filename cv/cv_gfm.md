\documentclass[a4paper,11pt]{article}

% --- Packages ---
\usepackage{fontspec}
\usepackage[margin=0cm]{geometry}
\usepackage{xcolor}
\usepackage{enumitem}
\usepackage{hyperref}
\hypersetup{colorlinks=true, urlcolor=blue, linkcolor=blue}

% --- Fonts ---
\setmonofont{Fira Code}[Scale=MatchLowercase, Contextuals=Alternate]
\renewcommand{\familydefault}{\ttdefault}

% Emoji font (Windows built-in)
\newfontfamily\emojifont{Segoe UI Symbol}[Scale=MatchLowercase]
\newcommand{\emoji}[1]{{\emojifont #1}}

% Fix long lines
\sloppy

\begin{document}

% --- Two-column layout with minipage ---
\noindent
\begin{minipage}[t][\textheight][t]{0.33\textwidth}
\colorbox{black}{\parbox[t][\textheight][t]{0.33\textwidth}{%
  \color{white}
  \vspace{1cm}
  {\Large David Fritsch} \\
  \vspace{1em}
  \emoji{📍} M\"unchen, Deutschland \\
  \emoji{✉️} \href{mailto:fritsch.david@gmail.com}{fritsch.david@gmail.com} \\
  \emoji{📞} +49 1515 1732557 \\
  \emoji{🌐} \href{https://linkedin.com/david_fritsch}{LinkedIn} \\
  \href{https://github.com/go-xoxo}{GitHub} \\
  \href{https://x.com/whatifxxx}{Twitter} \\
  \vspace{2em}
  {\large Sprachen} \\
  Deutsch (Muttersprache) \\
  Englisch (Sehr gut) \\
  Franz\"osisch (Grundkenntnisse) \\
  \vspace{2em}
  {\large Fachkenntnisse} \\
  Power BI, Tableau, Excel \\
  SAP BW/BI, Oracle Essbase \\
  SQL, Python, PL/SQL \\
  Datenmanagement, Reporting \\
  Prozessoptimierung \\
  \vspace{2em}
  {\large Soft Skills} \\
  Kommunikativ \\
  Analytisch \\
  L\"osungsorientiert \\
  Teamplayer \\
  Eigeninitiativ \\
  \vspace{2em}
  {\large Interessen} \\
  K\"unstliche Intelligenz \\
  Automatisierung \\
  Reisen, Sprachen \\
  Tech-Community, Hackathons
}}
\end{minipage}%
\hfill
\begin{minipage}[t][\textheight][t]{0.65\textwidth}
\vspace{1cm}

{\large \emoji{🚀} Kurzprofil} \\
Business Analyst \& BI-Spezialist mit 10+ Jahren Erfahrung bei Telef\'onica Deutschland in den Bereichen Reporting, Controlling und Datenanalyse. Praxisstark in Automatisierung von Reportingsystemen, Betreuung von BI-Plattformen und als Schnittstelle zwischen Business und IT.

\vspace{1em}
{\large \emoji{💼} Berufserfahrung}

\textbf{Telef\'onica Deutschland} \\
2011--2021 | M\"unchen \\
\textit{Financial Analyst / Revenue Assurance Analyst}
\begin{itemize}[leftmargin=*]
  \item Reporting-Funktionalit\"aten: DBMS, Oracle Essbase, SAP BI, Excel
  \item Betreuung und Dokumentation von Berichtssystemen, automatisierte Tests
  \item Prozessoptimierung, Planung und Monatsabschl\"usse
  \item Zusammenarbeit mit IT und Controlling
  \item Beratung, Anwenderschulung
  \item Datenanalysen und Ad-hoc-Auswertungen
  \item Entwicklung von Reports und Standardberichten
\end{itemize}

\textbf{world of staff (Telef\'onica Kundenprojekt)} \\
2010--2011 | M\"unchen \\
\textit{Corporate Reporting \& Planning Systems Specialist}
\begin{itemize}[leftmargin=*]
  \item Unterst\"utzung des zentralen Konzernreportings und Monatsabschl\"usse
  \item Entwicklung und Anpassung von Berichten in Excel/PowerPoint (SAP-Umstellung)
  \item Ad-hoc-Analysen und Systempflege
  \item Sehr gute Leistungen, umfassende Fachkenntnisse
\end{itemize}

\vspace{1em}
{\large \emoji{🎓} Ausbildung}

\textbf{Diplom-Betriebswirt (FH)} Internationale Betriebswirtschaft \\
Munich Business School | Note: 2,2 ("gut") | 2009 \\
Schwerpunkte: Konfliktmanagement (Diplomarbeit), Auslandssemester, Praktika

\textbf{Abitur} \\
Luitpold-Gymnasium M\"unchen, 1999 | Englisch und Franz\"osisch

\vspace{1em}
{\large \emoji{📑} Weiterbildung \& Zertifikate}

Data Science \& KI Intensivkurs, Constructor Academy M\"unchen (Mai--August 2025) \\
Oracle SQL \& PL/SQL Zertifikat, MunIQSoft (Juni 2012)

\vspace{1em}
{\large \emoji{👉} Aspirierter Job} \\
Business Analyst (w/m/d) im Bankwesen (z. B. Robert Half, M\"unchen)

\vfill
Unterschrift: David Fritsch \\
M\"unchen, 2. September 2025
\end{minipage}

\end{document}
