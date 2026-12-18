\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 10.11
    \clef alto \key a \major
    \textMark \markup \italic "1.  A   ·   Added second"
    a4^1_2 b cis' e' a'^1 b' \clef treble cis''_1 e'' a''^1 b'' cis'''^1_1 e''' \bar "|"
    a''' e''' cis''' b''^2_3 a'' e''^\markup \fontsize #-3 \bold \center-column { "A" "4" } cis'' \clef alto b'_2 a' e' cis' b \bar "||"
    \break

    % 10.12
    \clef alto \key a \major
    \textMark \markup \italic "2.  A   ·   Dominant seventh"
    a4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_2 cis' e' g' a'^1 \clef treble cis''_1 e'' g''^\markup \fontsize #-3 \bold "(2)" a''^1 cis'''_1 e'''^1_2 g'''^2_3 \bar "|"
    a'''^3_4 g''' e'''_2 cis'''^3_1 a''_4 g''^4 e'' cis''^1 \clef alto a'^0 g' e' cis' \bar "||"
    \break

    % 10.13
    \clef alto \key a \major
    \textMark \markup \italic "3.  A   ·   Diminished seventh"
    a4^1_2 c' dis'^4 fis' a'^1 \clef treble c''_1 dis''^4_3 fis''_4 a''^1_2 c'''^2_1 dis'''^1_2 fis'''^2_3 \bar "|"
    a'''^3_4 fis'''^2_3 dis'''^1_2 c'''^2_1 a''^1_4 fis''^4 dis''_4 c''^1 \clef alto a'^0 fis' dis' c' \bar "||"
    \break

    % 10.14
    \clef alto \key bes \major
    \textMark \markup \italic "4.  Dominant seventh, first inversion of B♭"
    a4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "C" } c' ees' f' a'^1 \clef treble c''_1 ees'' f'' a''^1 c'''_1 ees'''^1_2 f'''_3 \bar "|"
    a'''^3_4 f'''^2_3 ees''' c'''^3_1 a''_\markup \fontsize #-3 \bold \center-column { "4" \circle "R" } f''^4 ees'' c'' \clef alto a'^0 f' ees' c' \bar "||"
    \break

    % 11.11
    \clef alto \key bes \major
    \textMark \markup \italic "1.  B♭   ·   Added second"
    bes4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "C" } c' d' f' bes'^1 \clef treble c'' d''_1 f'' bes''^1 c''' d'''^1_1 f'''^2_3 \bar "|"
    bes'''^3_4 f''' d''' c'''^2_3 bes'' f''^4 d'' c''_2 \clef alto bes' f' d' c' \bar "||"
    \break

    % 11.12
    \clef alto \key bes \major
    \textMark \markup \italic "2.  B♭   ·   Dominant seventh"
    bes4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "C" } d' f' aes' bes'^1 \clef treble d''_1 f'' aes''^\markup \fontsize #-3 \bold "(2)" bes''^1 d'''_1 f'''^1_2 aes'''^2_3 \bar "|"
    bes'''^3_4 aes''' f'''^1_2 d'''^\markup \fontsize #-3 \bold \center-column { "A" "3" }_1 bes''_4 aes''^3 f'' d''^2 \clef alto bes' aes' f' d' \bar "||"
    \break

    % 11.13
    \clef alto \key bes \major
    \textMark \markup \italic "3.  B♭   ·   Diminished seventh"
    bes4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "C" } des' e' g' bes'^1 \clef treble des''_1 e''_3 g''_4 bes''^1_2 des'''^2_1 e'''^1_2 g'''^2_3 \bar "|"
    bes'''^3_4 g'''^2_3 e'''^1_2 des'''^2_1 bes''^1_\markup \fontsize #-3 \bold \center-column { "4" \circle "R" "A" } g''^3 e'' des'' \clef alto bes' g'^2 e' des' \bar "||"
    \break

    % 11.14
    \clef alto \key b \major
    \textMark \markup \italic "4.  Dominant seventh, first inversion of B"
    ais4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "C" } cis' e' fis' ais'^1 \clef treble cis''_1 e'' fis'' ais''^1 cis'''_1 e'''^1_2 fis'''_3 \bar "|"
    ais'''^3_4 fis'''^2_3 e'''_2 cis'''^3_1 ais''_4 fis''^2 e'' cis'' \clef alto ais' fis'^2 e' cis' \bar "||"
    \break

    % 12.11
    \clef alto \key b \major
    \textMark \markup \italic "1.  B   ·   Added second"
    b4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "C" } cis' dis' fis' b'^1 \clef treble cis'' dis''_1 fis'' b''^1 cis''' dis'''^1_1 fis'''^2_2 \bar "|"
    b'''^3_3 fis''' dis''' cis'''^2_3 b'' fis''^\markup \fontsize #-3 \bold \center-column { "A" "4" } dis'' cis''_2 \clef alto b' fis' dis' cis' \bar "||"
    \break

    % 12.12
    \clef alto \key b \major
    \textMark \markup \italic "2.  B   ·   Dominant seventh"
    b4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "C" } dis' fis' a' b'^1 \clef treble dis''_1 fis'' a''^\markup \fontsize #-3 \bold "(2)" b''^1 dis'''_1 fis'''^1_2 a'''^2_3 \bar "|"
    b'''^3_4 a''' fis'''_2 dis'''^3_1 b''_\markup \fontsize #-3 \bold \center-column { "4" \circle "R" } a''^3 fis'' dis''^2 \clef alto b' a' fis' dis' \bar "||"
    \break

    % 12.13
    \clef alto \key b \major
    \textMark \markup \italic "3.  B   ·   Diminished seventh"
    b4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "C" } d' eis' gis' b'^1 \clef treble d''_1 eis''_3 gis''_4 b''^1_2 d'''^2_1 eis'''^1_2 gis'''^2_3 \bar "|"
    b'''^3_4 gis'''^2_3 eis'''^1_2 d'''^2_1 b''^1_\markup \fontsize #-3 \bold \center-column { "4" \circle "R" "A" } gis''^3 eis'' d'' \clef alto b' gis'^2 eis' d' \bar "||"
    \break

    % 12.14
    \clef alto \key b \major
    \textMark \markup \italic "4.  B   ·   Major seventh"
    b4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "C" } dis'^1 fis' ais' b' \clef treble dis''^1_1 fis'' ais'' b'' dis'''^1_1 fis'''^2 ais'''^3_4 \bar "|"
    b'''^3_4 ais'''^2_3 fis'''^1 dis'''^3_3 b'' ais'' fis'' dis''^3_2 \clef alto b' ais' fis' dis'^2 \bar "|"
    \once \override NoteHead.duration-log = #0 b1 \bar "|."
  }
}
