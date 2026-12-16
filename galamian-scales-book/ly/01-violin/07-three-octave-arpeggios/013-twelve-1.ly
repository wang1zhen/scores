\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 1.11
    \clef treble \key c \major
    \textMark \markup \italic "1.  G   ·   Added second"
    g4 a b d'^0_0 g'^1_1 a' b' d'' g''^1 a'' b'' d'''_1 \bar "|"
    g''' d''' b''_2 a'' g'' d''^1 b' a' g' d'^0_0 b a \bar "||"
    \break

    % 1.12
    \clef treble \key c \major
    \textMark \markup \italic "2.  G   ·   Dominant seventh"
    g4 b d' f' g'_1 b' d''^1 f'' g''_1 b'' d'''^1 f''' \bar "|"
    g''' f''' d''' b''^4_2 g'' f'' d'' b'_1 g' f' d' b \bar "||"
    \break

    % 1.13
    \clef treble \key c \major
    \textMark \markup \italic "3.  G   ·   Diminished seventh"
    g4 bes cis'^4_4 e' g'^1 bes' cis'' e''_0 g''^\markup \fontsize #-3 \bold \center-column { "A" "1" } bes'' cis'''^4_1 e''' \bar "|"
    g''' e''' cis''' bes''_\markup \fontsize #-3 \bold \center-column { "4" "E" } g'' e''^2_0 cis'' bes' g' e'^1 cis'^4 bes^2 \bar "||"
    \break

    % 1.14
    \clef treble \key aes \major
    \textMark \markup \italic "4.  Dominant seventh, first inversion of A♭"
    g4 bes_\markup \fontsize #-3 \bold \center-column { "1" \circle "R" } des' ees' g' bes' des''^1 ees'' g'' bes'' des'''^1_1 ees''' \bar "|"
    g''' ees''' des''' bes''^4_3 g'' ees'' des'' bes' g' ees' des' bes \bar "||"
    \break

    % 2.11
    \clef treble \key aes \major
    \textMark \markup \italic "1.  A♭   ·   Added second"
    aes4_1 bes c' ees' aes'^1 bes' c'' ees''_1 aes''^1 bes'' c''' ees'''_1 \bar "|"
    aes''' ees''' c'''_2 bes'' aes'' ees''^4 c''_2 bes' aes' ees' c' bes \bar "||"
    \break

    % 2.12
    \clef treble \key aes \major
    \textMark \markup \italic "2.  A♭   ·   Dominant seventh"
    aes4 c' ees' ges'_1 aes'^1 c'' ees'' ges'' aes''^1 c''' ees'''_1 ges''' \bar "|"
    aes''' ges''' ees''' c'''_4 aes'' ges''^3 ees'' c''_2 aes' ges'^3 ees' c' \bar "||"
    \break

    % 2.13
    \clef treble \key aes \major
    \textMark \markup \italic "3.  A♭   ·   Diminished seventh"
    aes4 ces'_2 d'_0 f'_2 aes' ces''^1_1 d''^1_3 f''_\markup \fontsize #-3 \bold "E" aes''^4_2 ces'''^2_4 d'''^1_1 f''' \bar "|"
    aes''' f''' d''' ces'''^2_\markup \fontsize #-3 \bold \center-column { "4" "E" } aes''^3_2 f''^3_1 d''_3 ces''^1_1 aes'^4_4 f' d'^0_0 ces'_2 \bar "||"
    \break

    % 2.14
    \clef treble \key a \major
    \textMark \markup \italic "4.  Dominant seventh, first inversion of A"
    gis4^1 b^2 d'^0 e' gis' b' d''^1_3 e''_0 gis''_\markup \fontsize #-3 \bold \center-column { "1" "A" } b'' d'''^1 e''' \bar "|"
    gis''' e''' d''' b''^\markup \fontsize #-3 \bold \center-column { "(3)" "4" } gis'' e''^0_0 d''_3 b' gis' e' d' b \bar "||"
    \break

    % 3.11
    \clef treble \key a \major
    \textMark \markup \italic "1.  A   ·   Added second"
    a4 b cis' e' a'^1_0 b' cis'' e''_0 a''^1_1 \ottava #1 b'' cis'''_1 e'''_\markup \fontsize #-3 \bold "(2)" \bar "|"
    a'''_4 e'''_\markup \fontsize #-3 \bold "(2)" cis'''_1 b''_2 \ottava #0 a'' e''^4_0 cis'' b' a'_4 e' cis' b \bar "||"
    \break

    % 3.12
    \clef treble \key a \major
    \textMark \markup \italic "2.  A   ·   Dominant seventh"
    a4 cis' e' g' a'_0 cis'' e''^1_0 g''_\markup \fontsize #-3 \bold \center-column { "1" "A" } a'' \ottava #1 cis''' e'''^1_2 g'''_3 \bar "|"
    a''' g''' e'''_2 cis'''^4_\markup \fontsize #-3 \bold "A" \ottava #0 a'' g'' e''^0_0 cis''^2 a'^0 g' e' cis' \bar "||"
    \break

    % 3.13
    \clef treble \key a \major
    \textMark \markup \italic "3.  A   ·   Diminished seventh"
    a4 c' dis'^1 fis'^2 a'^0_0 c''_1 dis''^1_3 fis''_4 a''^4_\markup \fontsize #-3 \bold \center-column { "2" "E" } \ottava #1 c'''^2_1 dis'''^1_2 fis'''_3 \bar "|"
    a'''_4 fis'''_3 dis'''_2 c'''^2_1 \ottava #0 a''^4_2 fis''^3_\markup \fontsize #-3 \bold \center-column { "4" "A" } dis''_3 c''^2_1 a'_0 fis'_2 dis' c' \bar "||"
    \break

    % 3.14
    \clef treble \key bes \major
    \textMark \markup \italic "4.  Dominant seventh, first inversion of B♭"
    a4 c' ees' f' a'^1_0 c''_1 ees'' f'' a''^1 \ottava #1 c'''_1 ees'''_2 f'''_3 \bar "|"
    a'''_4 f''' ees''' c''' \ottava #0 a''_2 f''^2 ees'' c'' a'_0 f'^2 ees' c' \bar "||"
  }
}
