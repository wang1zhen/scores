\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 7.11
    \clef alto \key fis \major
    \textMark \markup \italic "1.  F♯   ·   Added second"
    fis4^1_2 gis ais cis' fis' gis' ais'_1 \clef treble cis'' fis'' gis'' ais''_1 cis'''^2 \bar "|"
    fis'''_4 cis'''_3 ais''^2 gis''_3 fis'' cis'' \clef alto ais' gis'^2 fis'_2 cis' ais gis \bar "||"
    \break

    % 7.12
    \clef alto \key fis \major
    \textMark \markup \italic "2.  F♯   ·   Dominant seventh"
    fis4^1_2 ais cis' e' fis' ais'_1 \clef treble cis''^1 e'' fis'' ais''_1 cis'''^1_2 e'''_3 \bar "|"
    fis''' e''' cis''' ais''^3_1 fis''_4 e'' cis'' \clef alto ais'^2 fis' e' cis' ais \bar "||"
    \break

    % 7.13
    \clef alto \key fis \major
    \textMark \markup \italic "3.  F♯   ·   Diminished seventh"
    fis4^1_2 a^3_4 bis^1_1 dis' fis'^4 a'_1 bis'^1 \clef treble dis''_4 fis''^1_2 a''_1 bis''_2 dis'''_3 \bar "|"
    fis'''_4 dis''' bis'' a'' fis''^4 dis''_1 \clef alto bis' a'^2_3 fis'^4_1 dis'^3 bis a_4 \bar "||"
    \break

    % 7.14
    \clef alto \key g \major
    \textMark \markup \italic "4.  Dominant seventh, first inversion of G"
    fis4^1_2 a c' d' fis' a'_1 \clef treble c''^1 d'' fis''_1 a'' c'''^1_2 d'''_3 \bar "|"
    fis'''_4 d'''_3 c''' a''^3_1 fis''_4 d'' c'' \clef alto a'^2 fis' d' c' a \bar "||"
    \break

    % 8.11
    \clef alto \key g \major
    \textMark \markup \italic "1.  G   ·   Added second"
    g4^0_2 a b d'^0 g'^1 a' b'_1 d'' \clef treble g''^1 a'' b''^1_1 d''' \bar "|"
    g'''^4 d'''^3 b'' a''^2_3 g'' \clef alto d''^\markup \fontsize #-3 \bold \center-column { "A" "3" } b' a'^0_2 g' d' b a \bar "||"
    \break

    % 8.12
    \clef alto \key g \major
    \textMark \markup \italic "2.  G   ·   Dominant seventh"
    g4^0_2 b d'^0 f' g'^1 b'_1 d'' \clef treble f'' g''^1 b''_1 d'''^1_2 f'''_3 \bar "|"
    g'''_4 f''' d'''_2 b''^3_1 g''_4 f''^3 \clef alto d'' b' g' f'^2 d' b \bar "||"
    \break

    % 8.13
    \clef alto \key g \major
    \textMark \markup \italic "3.  G   ·   Diminished seventh"
    g4^0_2 bes cis'^4 e' g'^1 bes'_1 cis''^4_3 e''_4 \clef treble g''^1_2 bes''^2_1 cis'''^1_2 e'''^2_3 \bar "|"
    g'''^3_4 e'''^2_3 cis'''^1_2 bes''^2_1 g''^1_\markup \fontsize #-3 \bold \center-column { "4" "A" } e''^4 cis''_4 \clef alto bes' g' e' cis'^4 bes^2 \bar "||"
    \break

    % 8.14
    \clef alto \key aes \major
    \textMark \markup \italic "4.  Dominant seventh, first inversion of A♭"
    g4^0_2 bes des' ees' g'^1 bes'_1 des'' ees'' \clef treble g''^1 bes''_1 des'''^1_2 ees'''_3 \bar "|"
    g'''_4 ees'''_3 des''' bes''^3_1 g''_4 \clef alto ees''^4 des'' bes' g' ees' des' bes \bar "||"
    \break

    % 9.11
    \clef alto \key aes \major
    \textMark \markup \italic "1.  A♭   ·   Added second"
    aes4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_2 bes c' ees' aes'^1 bes' \clef treble c''_1 ees'' aes''^1 bes'' c'''^1_1 ees''' \bar "|"
    aes''' ees''' c''' bes''^2_3 aes'' ees''^4 c'' \clef alto bes'_2 aes' ees' c' bes \bar "||"
    \break

    % 9.12
    \clef alto \key aes \major
    \textMark \markup \italic "2.  A♭   ·   Dominant seventh"
    aes4^1_2 c' ees' ges' aes'^1 \clef treble c''_1 ees'' ges'' aes''^1 c'''_1 ees'''^1_2 ges'''^2_3 \bar "|"
    aes'''^3_4 ges''' ees'''^1_2 c'''^3_1 aes''_4 ges''^3 ees'' c'' \clef alto aes' ges'^3 ees' c' \bar "||"
    \break

    % 9.13
    \clef alto \key aes \major
    \textMark \markup \italic "3.  A♭   ·   Diminished seventh"
    aes4^1_2 ces' d'^0 f' aes'^1 \clef treble ces''_1 d''_3 f''_4 aes''^1_2 ces'''^2_1 d'''^1_2 f'''^2_3 \bar "|"
    aes'''^3_4 f'''_3 d'''_2 ces'''^2_1 aes''^1_\markup \fontsize #-3 \bold \center-column { "4" "A" } f''^3_2 d'' ces'' \clef alto aes' f'^2 d'^0 ces' \bar "||"
    \break

    % 9.14
    \clef alto \key a \major
    \textMark \markup \italic "4.  Dominant seventh, first inversion of A"
    gis4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_2 b^2 d'^0 e' gis'^1 b'_1 \clef treble d'' e'' gis''^1 b''_1 d'''^1_2 e''' \bar "|"
    gis'''^\markup \fontsize #-3 \bold "(3)"_4 e'''_3 d''' b''^3_1 gis''_4 e''^\markup \fontsize #-3 \bold \center-column { "A" "4" } d'' \clef alto b' gis' e' d' b \bar "||"
  }
}
