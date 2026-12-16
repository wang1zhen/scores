\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 2.1
    \clef alto \key des \major
    \textMark \markup \italic "1.  D♭   ·   Minor"
    des4 fes_1 aes des'^1 fes'_1 aes' \clef treble des''^1 fes'' aes'' \bar "|"
    des''' aes'' fes'' des'' \clef alto aes'^4_\markup \fontsize #-3 \bold \center-column { "3" \underline "(1)" } fes' des' aes_\markup \fontsize #-3 \bold \underline "(1)" fes \bar "||"
    \break

    % 2.2
    \clef alto \key des \major
    \textMark \markup \italic "2.  D♭   ·   Flat submediant six"
    des4 fes_1 beses_1 des'^1 fes' beses'_1 \clef treble des''^1 fes'' beses''_3 \bar "|"
    des'''_4 beses'' fes'' des''_\markup \fontsize #-3 \bold \center-column { "2" "A" } \clef alto beses'^2 fes' des' beses^2 fes \bar "||"
    \break

    % 2.3
    \clef alto \key des \major
    \textMark \markup \italic "3.  D♭   ·   Augmented"
    des4 f^4_3 a^2_1 des'^1_4 f'^4_2 a'^2_0 \clef treble des''^1 f''^3_1 a''^2_3 \bar "|"
    des''' a'' f'' des''_\markup \fontsize #-3 \bold \center-column { "3" "A" } \clef alto a'^2_0 f'^4_2 des'^1 a^2_1 f^4_3 \bar "||"
    \break

    % 2.4
    \clef alto \key des \major
    \textMark \markup \italic "4.  D♭   ·   Relative minor six"
    des4^\markup \fontsize #-3 \bold \underline "1" f^\markup \fontsize #-3 \bold \underline "3" bes des'^\markup \fontsize #-3 \bold \underline "1" f'_\markup \fontsize #-3 \bold \center-column { "1" "D" } bes'_2 \clef treble des''^\markup \fontsize #-3 \bold \underline "1" f''_\markup \fontsize #-3 \bold \center-column { "1" "A" } bes''_3 \bar "|"
    des''' bes'' f'' des''_\markup \fontsize #-3 \bold \center-column { "2" "D" } \clef alto bes'^2_1 f'_2 des' bes^2 f \bar "||"
    \break

    % 2.5
    \clef alto \key des \major
    \textMark \markup \italic "5.  D♭   ·   Dominant seventh"
    des4 f^3_3 \parenthesize aes_1 ces'^2_1 des'^1_2 f' \parenthesize aes' \clef treble ces''^2_4 des''^1_\markup \fontsize #-3 \bold \center-column { "1" "A" } f''_1 \parenthesize aes''_2 ces'''^2_3 \bar "|"
    des'''^4 ces'''^2 \parenthesize aes''_2 f''^3_1 des''_\markup \fontsize #-3 \bold \center-column { "3" "A" } ces''^2_3 \clef alto \parenthesize aes' f'^3 des' ces'^2 \parenthesize aes f \bar "||"
    \break

    % 2.6
    \clef alto \key des \major
    \textMark \markup \italic "6.  D♭   ·   Subdominant six-four"
    des4 ges bes des'^\markup \fontsize #-3 \bold \underline "1"_\markup \fontsize #-3 \bold \center-column { "2" "(4)" } ges' bes' \clef treble des''^\markup \fontsize #-3 \bold \underline "1" ges''_1 bes'' \bar "|"
    des''' bes'' ges'' des''_\markup \fontsize #-3 \bold \center-column { "3" "A" } \clef alto bes'^2 ges' des' bes^2 ges \bar "||"
    \break

    % 2.7
    \clef alto \key des \major
    \textMark \markup \italic "7.  D♭   ·   Minor subdominant six-four"
    des4 ges beses des'^\markup \fontsize #-3 \bold \underline "1"_\markup \fontsize #-3 \bold \center-column { "2" "(4)" } ges' beses' \clef treble des''^\markup \fontsize #-3 \bold \underline "1" ges''_1 beses'' \bar "|"
    des''' beses'' ges'' des''_3 \clef alto beses'^2_0 ges' des' beses^2 ges \bar "||"
    \break

    % 2.8
    \clef alto \key des \major
    \textMark \markup \italic "8.  D♭   ·   4–3 suspension"
    des4 ges aes des'^\markup \fontsize #-3 \bold \underline "1"_4 ges' aes' \clef treble des''^\markup \fontsize #-3 \bold \underline "1" ges''_1 aes'' \bar "|"
    des''' aes'' ges'' des''_3 \clef alto aes'^4 ges' des' aes ges \bar "||"
    \break

    % 2.9
    \clef alto \key des \major
    \textMark \markup \italic "9.  D♭   ·   Major"
    des4 f aes des'^\markup \fontsize #-3 \bold \underline "1" f' aes'_\markup \fontsize #-3 \bold \center-column { "2" "(4)" } \clef treble des''^\markup \fontsize #-3 \bold \underline "1" f''_1 aes'' \bar "|"
    des''' aes'' f'' des''_3 \clef alto aes'^4_\markup \fontsize #-3 \bold \underline "(1)" f' des' aes_\markup \fontsize #-3 \bold \underline "(1)" f \bar "||"
    \break

    % 2.10
    \clef alto \key d \major
    \textMark \markup \italic "10.  Diminished seventh of D"
    cis4^1 e g^0_0 \parenthesize ais_2 cis'_4 e'^3_1 g'^1 \parenthesize ais'_2 \clef treble cis''_\markup \fontsize #-3 \bold \center-column { "4" "A" } e''^1_1 g'' \parenthesize ais''_3 \bar "|"
    cis'''_4 \parenthesize ais''_3 g'' e''^2_2 cis''_\markup \fontsize #-3 \bold \center-column { "4" "D" } \clef alto \parenthesize ais'_3 g'_1 e'_\markup \fontsize #-3 \bold \center-column { "1" "D" } cis'_4 \parenthesize ais_2 g e \bar "||"
  }
}
