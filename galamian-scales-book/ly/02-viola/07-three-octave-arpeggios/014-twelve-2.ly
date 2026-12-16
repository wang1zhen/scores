\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 4.11
    \clef alto \key ees \major
    \textMark \markup \italic "1.  E♭   ·   Added second"
    ees4^1_2 f g bes ees'^1 f'_1 g' bes' \clef treble ees''^1 f'' g''_1 bes'' \bar "|"
    ees'''_4 bes'' g'' f''_3 ees'' \clef alto bes'^\markup \fontsize #-3 \bold \center-column { "D" "4" } g'_2 f' ees' bes g f \bar "||"
    \break

    % 4.12
    \clef alto \key ees \major
    \textMark \markup \italic "2.  E♭   ·   Dominant seventh"
    ees4^1_2 g bes des' ees' g'_1 bes'^1 \clef treble des'' ees'' g''_1 bes''^1_2 des'''_3 \bar "|"
    ees'''_4 des''' bes'' g''^3_1 ees''_4 des'' \clef alto bes' g'^2 ees' des' bes g \bar "||"
    \break

    % 4.13
    \clef alto \key ees \major
    \textMark \markup \italic "3.  E♭   ·   Diminished seventh"
    ees4^1_2 ges a c' ees' ges'_1 a'^1_3 \clef treble c''_4 ees''^4 ges''^2_1 a''^1_2 c'''_3 \bar "|"
    ees'''_4 c''' a'' ges''^\markup \fontsize #-3 \bold \center-column { "A" "4" }_1 ees''^3_\markup \fontsize #-3 \bold \center-column { "4" "A" } c''^1 \clef alto a'^0_0 ges'^2 ees'^4_3 c'^2 a ges \bar "||"
    \break

    % 4.14
    \clef alto \key e \major
    \textMark \markup \italic "4.  Dominant seventh, first inversion of E"
    dis4^1_\markup \fontsize #-3 \bold \center-column { "1" \circle "R" } fis a b dis'^1 fis' a' b' \clef treble dis''^1 fis''_1 a''_2 b''_3 \bar "|"
    dis'''_4 b'' a'' fis'' dis''_\markup \fontsize #-3 \bold \center-column { "3" "A" } \clef alto b'^2 a' fis' dis' b^2 a fis \bar "||"
    \break

    % 5.11
    \clef alto \key e \major
    \textMark \markup \italic "1.  E   ·   Added second"
    e4^1_2 fis gis b e' fis'_1 gis'^1 b' \clef treble e'' fis'' gis''^1_1 b'' \bar "|"
    e'''_4 b''_3 gis''^2 fis''_3 e'' \clef alto b' gis' fis'^2 e'_2 b gis fis \bar "||"
    \break

    % 5.12
    \clef alto \key e \major
    \textMark \markup \italic "2.  E   ·   Dominant seventh"
    e4^1_2 gis b d'_0 e' gis'_1 b'^1 \clef treble d'' e'' gis''_1 b''^1_2 d'''_3 \bar "|"
    e'''_4 d''' b'' gis''^3 e''_4 d'' \clef alto b' gis'^2 e' d' b gis \bar "||"
    \break

    % 5.13
    \clef alto \key e \major
    \textMark \markup \italic "3.  E   ·   Diminished seventh"
    e4^1_2 g ais cis' e' g'_1 ais'^\markup \fontsize #-3 \bold \center-column { "D" "1" }_3 \clef treble cis''_4 e''^4 g''^2_1 ais''^1_2 cis'''_3 \bar "|"
    e'''_4 cis''' ais'' g''^2 e''_\markup \fontsize #-3 \bold \center-column { "4" "A" } cis''^3 \clef alto ais'^1 g'^2 e' cis' ais g \bar "||"
    \break

    % 5.14
    \clef alto \key f \major
    \textMark \markup \italic "4.  Dominant seventh, first inversion of F"
    e4^1_2 g bes c' e' g'_1 bes'^1 \clef treble c'' e'' g''_1 bes''^1_2 c'''_3 \bar "|"
    e'''_4 c''' bes'' g''^3 e''_\markup \fontsize #-3 \bold \center-column { "4" "A" } c'' \clef alto bes' g' e' c' bes g \bar "||"
    \break

    % 6.11
    \clef alto \key f \major
    \textMark \markup \italic "1.  F   ·   Added second"
    f4^1_2 g a c' f' g'_1 a'^1 \clef treble c'' f'' g'' a''_1 c'''^2 \bar "|"
    f''' c''' a''^2 g''_3 f'' c'' \clef alto a' g'^2 f'_2 c' a g \bar "||"
    \break

    % 6.12
    \clef alto \key f \major
    \textMark \markup \italic "2.  F   ·   Dominant seventh"
    f4^1_2 a c' ees' f' a'_1 \clef treble c''^1 ees'' f'' a''_1 c'''^1_2 ees'''_3 \bar "|"
    f''' ees''' c''' a''^3 f''_4 ees'' c'' \clef alto a'^2 f' ees' c' a \bar "||"
    \break

    % 6.13
    \clef alto \key f \major
    \textMark \markup \italic "3.  F   ·   Diminished seventh"
    f4^1_2 aes b^\markup \fontsize #-3 \bold \center-column { "G" "1" } d'^2 f' aes'_1 b'^1_3 \clef treble d''_4 f''^4_2 aes''^1_1 b''^1_2 d'''_3 \bar "|"
    f'''_4 d''' b'' aes''^3 f''_4 d'' \clef alto b' aes'^2 f' d' b^1 aes^3 \bar "||"
    \break

    % 6.14
    \clef alto \key fis \major
    \textMark \markup \italic "4.  Dominant seventh, first inversion of F♯"
    eis4^1_2 gis b cis' eis' gis'_1 b'^1 \clef treble cis'' eis''_1 gis'' b''^1_2 cis''' \bar "|"
    eis'''_4 cis'''_3 b'' gis''^\markup \fontsize #-3 \bold \center-column { "A" "3" }_1 eis''_4 cis'' \clef alto b' gis'^2 eis' cis' b gis \bar "||"
  }
}
