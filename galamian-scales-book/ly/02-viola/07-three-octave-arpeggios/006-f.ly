\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 6.1
    \clef alto \key f \major
    \textMark \markup \italic "1.  F   ·   Minor"
    f4^1_2 aes c' f' aes'_1 \clef treble c''^2 f'' aes''^1_1 c''' \bar "|"
    f'''_4 c''' aes'' f''^3_4 c'' \clef alto aes' f' c' aes \bar "||"
    \break

    % 6.2
    \clef alto \key f \major
    \textMark \markup \italic "2.  F   ·   Flat submediant six"
    f4^1_2 aes des' f'^1 aes'_1 \clef treble des'' f''^1 aes''_1 des'''_3 \bar "|"
    f'''_4 des''' aes'' f''_4 des''^2 \clef alto aes' f' des'^2 aes \bar "||"
    \break

    % 6.3
    \clef alto \key f \major
    \textMark \markup \italic "3.  F   ·   Augmented"
    f4^1_2 a^4_1 cis'^\markup \fontsize #-3 \bold \center-column { "G" "2" }_3 f'^1_\markup \fontsize #-3 \bold \center-column { "1" "D" } a'^4_1 \clef treble cis''^\markup \fontsize #-3 \bold \center-column { "D" "2" }_4 f''^1 a''^3_1 cis'''^2_3 \bar "|"
    f'''_4 cis''' a'' f''_4 cis''^2 \clef alto a'^4_1 f'^1_1 cis'^2_3 a^4_1 \bar "||"
    \break

    % 6.4
    \clef alto \key f \major
    \textMark \markup \italic "4.  F   ·   Relative minor six"
    f4^1_2 a_1 d'_3 f'^1 a'_1 \clef treble d'' f''^1 a''_1 d'''_3 \bar "|"
    f'''_4 d''' a'' f''_4 d''^2 \clef alto a' f' d' a \bar "||"
    \break

    % 6.5
    \clef alto \key f \major
    \textMark \markup \italic "5.  F   ·   Dominant seventh"
    f4^1_2 a_4 \parenthesize c'^\markup \fontsize #-3 \bold "C"_2 ees'^2_4 f'^1_1 a'_1 \parenthesize c''_3 \clef treble ees''^2_1 f''^1_2 a''_1 \parenthesize c'''_2 ees'''^2_3 \bar "|"
    f'''^4 ees'''_3 \parenthesize c'''_2 a''^\markup \fontsize #-3 \bold \center-column { "A" "3" }_1 f''_4 ees''^2_3 \clef alto \parenthesize c''_1 a'^3_3 f'_1 ees'^2_4 \parenthesize c'_2 a^3_4 \bar "||"
    \break

    % 6.6
    \clef alto \key f \major
    \textMark \markup \italic "6.  F   ·   Subdominant six-four"
    f4^1_2 bes d' f' bes'_1 \clef treble d'' f'' bes''^1_1 d''' \bar "|"
    f''' d''' bes'' f''^3_4 d'' \clef alto bes' f' d' bes \bar "||"
    \break

    % 6.7
    \clef alto \key f \major
    \textMark \markup \italic "7.  F   ·   Minor subdominant six-four"
    f4^1_2 bes des' f' bes'_1 \clef treble des'' f'' bes''^1_1 des''' \bar "|"
    f''' des''' bes'' f''^\markup \fontsize #-3 \bold \center-column { "A" "3" }_4 des'' \clef alto bes' f' des' bes \bar "||"
    \break

    % 6.8
    \clef alto \key f \major
    \textMark \markup \italic "8.  F   ·   4–3 suspension"
    f4^1_2 bes c' f' bes'_1 \clef treble c'' f'' bes''^1_1 c''' \bar "|"
    f''' c''' bes'' f''^3_4 c'' \clef alto bes' f' c' bes \bar "||"
    \break

    % 6.9
    \clef alto \key f \major
    \textMark \markup \italic "9.  F   ·   Major"
    f4^1_2 a c' f' a'_\markup \fontsize #-3 \bold \center-column { "1" "(3)" \underline "(3)" } \clef treble c''^\markup \fontsize #-3 \bold \center-column { "(4)" "2" } f'' a''^1_\markup \fontsize #-3 \bold \center-column { "1" \underline "(1)" } c''' \bar "|"
    f''' c''' a'' f''^3_4 c'' \clef alto a' f' c' a \bar "||"
    \break

    % 6.10
    \clef alto \key fis \major
    \textMark \markup \italic "10.  Diminished seventh of F♯"
    eis4^1_2 gis^2_4 b_1 \parenthesize d'_3 eis'_1 gis'_1 \clef treble b'_3 \parenthesize d''_4 eis''_2 gis''^1_1 b''_2 \parenthesize d'''_3 \bar "|"
    eis'''_4 \parenthesize d'''_3 b''_2 gis''_1 eis''^2_4 \parenthesize d''_2 b'_\markup \fontsize #-3 \bold \center-column { "4" "D" } \clef alto gis'_3 eis'_1 \parenthesize d'_3 b_1 gis_4 \bar "||"
  }
}
