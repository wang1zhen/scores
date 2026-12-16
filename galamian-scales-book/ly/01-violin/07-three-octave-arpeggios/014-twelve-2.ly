\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 4.11
    \clef treble \key bes \major
    \textMark \markup \italic "1.  B♭   ·   Added second"
    bes4^1_2 c' d' f' bes'^1 c''_1 d'' f'' bes''^1 \ottava #1 c''' d'''_1 f''' \bar "|"
    bes'''_4 f''' d''' c'''_3 \ottava #0 bes'' f''^\markup \fontsize #-3 \bold \center-column { "A" "4" } d''_2 c'' bes' f' d' c' \bar "||"
    \break

    % 4.12
    \clef treble \key bes \major
    \textMark \markup \italic "2.  B♭   ·   Dominant seventh"
    bes4^1_2 d' f' aes' bes' d''_1 f''^1 aes'' bes'' \ottava #1 d'''_1 f'''^1_2 aes'''_3 \bar "|"
    bes'''_4 aes''' f''' d'''^3_1 \ottava #0 bes''_4 aes'' f'' d''^2 bes' aes' f' d' \bar "||"
    \break

    % 4.13
    \clef treble \key bes \major
    \textMark \markup \italic "3.  B♭   ·   Diminished seventh"
    bes4^1_2 des' e' g' bes' des''_1 e''^1_3 g''_4 bes''^4 \ottava #1 des'''^2_1 e'''^1_2 g'''_3 \bar "|"
    bes'''_4 g''' e''' des'''^\markup \fontsize #-3 \bold \center-column { "E" "4" }_1 \ottava #0 bes''^3_\markup \fontsize #-3 \bold \center-column { "4" "E" } g''^1 e''^0_0 des''^2 bes'^4_3 g'^2 e' des' \bar "||"
    \break

    % 4.14
    \clef treble \key b \major
    \textMark \markup \italic "4.  Dominant seventh, first inversion of B"
    ais4^1_\markup \fontsize #-3 \bold \center-column { "1" \circle "R" } cis' e' fis' ais'^1 cis'' e'' fis'' ais''^1 \ottava #1 cis'''_1 e'''_2 fis'''_3 \bar "|"
    ais'''_4 fis''' e''' cis''' \ottava #0 ais''_\markup \fontsize #-3 \bold \center-column { "3" "E" } fis''^2 e'' cis'' ais' fis'^2 e' cis' \bar "||"
    \break

    % 5.11
    \clef treble \key b \major
    \textMark \markup \italic "1.  B   ·   Added second"
    b4^1_2 cis' dis' fis' b' cis''_1 dis''^1 fis'' b'' \ottava #1 cis''' dis'''^1_1 fis''' \bar "|"
    b'''_4 fis'''_3 dis'''^2 cis'''_3 \ottava #0 b'' fis'' dis'' cis''^2 b'_2 fis' dis' cis' \bar "||"
    \break

    % 5.12
    \clef treble \key b \major
    \textMark \markup \italic "2.  B   ·   Dominant seventh"
    b4^1_2 dis' fis' a'_0 b' dis''_1 fis''^1 a'' b'' \ottava #1 dis'''_1 fis'''^1_2 a'''_3 \bar "|"
    b'''_4 a''' fis''' dis'''^3 \ottava #0 b''_4 a'' fis'' dis''^2 b' a' fis' dis' \bar "||"
    \break

    % 5.13
    \clef treble \key b \major
    \textMark \markup \italic "3.  B   ·   Diminished seventh"
    b4^1_2 d' eis' gis' b' d''_1 eis''^\markup \fontsize #-3 \bold \center-column { "A" "1" }_3 gis''_4 b''^4 \ottava #1 d'''^2_1 eis'''^1_2 gis'''_3 \bar "|"
    b'''_4 gis''' eis''' d'''^2 \ottava #0 b''_\markup \fontsize #-3 \bold \center-column { "4" "E" } gis''^3 eis''^1 d''^2 b' gis' eis' d' \bar "||"
    \break

    % 5.14
    \clef treble \key c \major
    \textMark \markup \italic "4.  Dominant seventh, first inversion of C"
    b4^1_2 d' f' g' b' d''_1 f''^1 g'' b'' \ottava #1 d'''_1 f'''^1_2 g'''_3 \bar "|"
    b'''_4 g''' f''' d'''^3 \ottava #0 b''_\markup \fontsize #-3 \bold \center-column { "4" "E" } g'' f'' d'' b' g' f' d' \bar "||"
    \break

    % 6.11
    \clef treble \key c \major
    \textMark \markup \italic "1.  C   ·   Added second"
    c'4^1_2 d' e' g' c'' d''_1 e''^1 g'' \ottava #1 c''' d''' e'''_1 g'''^2 \bar "|"
    c'''' g''' e'''^2 d'''_3 c''' \ottava #0 g'' e'' d''^2 c''_2 g' e' d' \bar "||"
    \break

    % 6.12
    \clef treble \key c \major
    \textMark \markup \italic "2.  C   ·   Dominant seventh"
    c'4^1_2 e' g' bes' c'' e''_1 g''^1 bes'' \ottava #1 c''' e'''_1 g'''^1_2 bes'''_3 \bar "|"
    c'''' bes''' g''' e'''^3 c'''_4 \ottava #0 bes'' g'' e''^2 c'' bes' g' e' \bar "||"
    \break

    % 6.13
    \clef treble \key c \major
    \textMark \markup \italic "3.  C   ·   Diminished seventh"
    c'4^1_2 ees' fis'^\markup \fontsize #-3 \bold \center-column { "D" "1" } a'^2 c'' ees''_1 fis''^1_3 a''_4 \ottava #1 c'''^4_2 ees'''^2_1 fis'''^1_2 a'''_3 \bar "|"
    c''''_4 a''' fis''' ees'''^3 c'''_4 \ottava #0 a'' fis'' ees''^2 c'' a' fis'^1 ees'^3 \bar "||"
    \break

    % 6.14
    \clef treble \key des \major
    \textMark \markup \italic "4.  Dominant seventh, first inversion of D♭"
    c'4^1_2 ees' ges' aes' c'' ees''_1 ges''^1 aes'' \ottava #1 c'''_1 ees''' ges'''^1_2 aes''' \bar "|"
    c''''_4 aes'''_3 ges''' ees'''^\markup \fontsize #-3 \bold \center-column { "E" "3" }_1 c'''_4 \ottava #0 aes'' ges'' ees''^2 c'' aes' ges' ees' \bar "||"
  }
}
