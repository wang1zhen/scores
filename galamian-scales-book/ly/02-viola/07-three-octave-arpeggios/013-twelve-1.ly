\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 1.11
    \clef alto \key f \major
    \textMark \markup \italic "1.  C   ·   Added second"
    c4 d e g^0_0 c'^1_1 d' e' g' \clef treble c''^1 d'' e'' g''_1 \bar "|"
    c''' g'' e''_2 d'' c'' \clef alto g'^1 e' d' c' g^0_0 e d \bar "||"
    \break

    % 1.12
    \clef alto \key f \major
    \textMark \markup \italic "2.  C   ·   Dominant seventh"
    c4 e g bes c'_1 e' g'^1 bes' \clef treble c''_1 e'' g''^1 bes'' \bar "|"
    c''' bes'' g'' e''^4_2 c'' \clef alto bes' g' e'_1 c' bes g e \bar "||"
    \break

    % 1.13
    \clef alto \key f \major
    \textMark \markup \italic "3.  C   ·   Diminished seventh"
    c4 ees fis^4_4 a c'^1 ees' fis' a'_0 \clef treble c''^\markup \fontsize #-3 \bold \center-column { "D" "1" } ees'' fis''^4_1 a'' \bar "|"
    c''' a'' fis'' ees''_\markup \fontsize #-3 \bold \center-column { "4" "A" } c'' \clef alto a'^2_0 fis' ees' c' a^1 fis^4 ees^2 \bar "||"
    \break

    % 1.14
    \clef alto \key des \major
    \textMark \markup \italic "4.  Dominant seventh, first inversion of D♭"
    c4 ees_\markup \fontsize #-3 \bold \center-column { "1" \circle "R" } ges aes c' ees' ges'^1 aes' \clef treble c'' ees'' ges''^1_1 aes'' \bar "|"
    c''' aes'' ges'' ees''^4_3 c'' \clef alto aes' ges' ees' c' aes ges ees \bar "||"
    \break

    % 2.11
    \clef alto \key des \major
    \textMark \markup \italic "1.  D♭   ·   Added second"
    des4_1 ees f aes des'^1 ees' f' aes'_1 \clef treble des''^1 ees'' f'' aes''_1 \bar "|"
    des''' aes'' f''_2 ees'' des'' \clef alto aes'^4 f'_2 ees' des' aes f ees \bar "||"
    \break

    % 2.12
    \clef alto \key des \major
    \textMark \markup \italic "2.  D♭   ·   Dominant seventh"
    des4 f aes ces'_1 des'^1 f' aes' \clef treble ces'' des''^1 f'' aes''_1 ces''' \bar "|"
    des''' ces''' aes'' f''_4 des'' ces''^3 \clef alto aes' f'_2 des' ces'^3 aes f \bar "||"
    \break

    % 2.13
    \clef alto \key des \major
    \textMark \markup \italic "3.  D♭   ·   Diminished seventh"
    des4 fes_2 g_0 bes_2 des' fes'^1_1 g'^1_3 bes'_\markup \fontsize #-3 \bold "A" \clef treble des''^4_2 fes''^2_4 g''^1_1 bes'' \bar "|"
    des''' bes'' g'' fes''^2_\markup \fontsize #-3 \bold \center-column { "4" "A" } des''^3_2 \clef alto bes'^3_1 g'_3 fes'^1_1 des'^4_4 bes g^0_0 fes_2 \bar "||"
    \break

    % 2.14
    \clef alto \key d \major
    \textMark \markup \italic "4.  Dominant seventh, first inversion of D"
    cis4^1 e^2 g^0 a cis' e' g'^1_3 a'_0 \clef treble cis''_\markup \fontsize #-3 \bold \center-column { "1" "D" } e'' g''^1 a'' \bar "|"
    cis''' a'' g'' e''^\markup \fontsize #-3 \bold \center-column { "(3)" "4" } cis'' \clef alto a'^0_0 g'_3 e' cis' a g e \bar "||"
    \break

    % 3.11
    \clef alto \key d \major
    \textMark \markup \italic "1.  D   ·   Added second"
    d4 e fis a d'^1_0 e' fis' a'_0 \clef treble d''^1_1 e'' fis''_1 a''_\markup \fontsize #-3 \bold "(2)" \bar "|"
    d'''_4 a''_\markup \fontsize #-3 \bold "(2)" fis''_1 e''_2 d'' \clef alto a'^4_0 fis' e' d'_4 a fis e \bar "||"
    \break

    % 3.12
    \clef alto \key d \major
    \textMark \markup \italic "2.  D   ·   Dominant seventh"
    d4 fis a c' d'_0 fis' a'^1_0 \clef treble c''_\markup \fontsize #-3 \bold \center-column { "1" "D" } d'' fis'' a''^1_2 c'''_3 \bar "|"
    d''' c''' a''_2 fis''^4_\markup \fontsize #-3 \bold "D" d'' c'' \clef alto a'^0_0 fis'^2 d'^0 c' a fis \bar "||"
    \break

    % 3.13
    \clef alto \key d \major
    \textMark \markup \italic "3.  D   ·   Diminished seventh"
    d4 f gis^1 b^2 d'^0_0 f'_1 gis'^1_3 b'_4 \clef treble d''^4_\markup \fontsize #-3 \bold \center-column { "2" "A" } f''^2_1 gis''^1_2 b''_3 \bar "|"
    d'''_4 b''_3 gis''_2 f''^2_1 d''^4_2 \clef alto b'^3_\markup \fontsize #-3 \bold \center-column { "4" "D" } gis'_3 f'^2_1 d'_0 b_2 gis f \bar "||"
    \break

    % 3.14
    \clef alto \key ees \major
    \textMark \markup \italic "4.  Dominant seventh, first inversion of E♭"
    d4 f aes bes d'^1_0 f'_1 aes' bes' \clef treble d''^1 f''_1 aes''_2 bes''_3 \bar "|"
    d'''_4 bes'' aes'' f'' d''_2 \clef alto bes'^2 aes' f' d'_0 bes^2 aes f \bar "||"
  }
}
