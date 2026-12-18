\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 7.11
    \clef treble \key des \major
    \textMark \markup \italic "1.  D♭   ·   Added second"
    des'4^1_2 ees' f' aes' des'' ees'' f''_1 aes'' \ottava #1 des''' ees''' f'''_1 aes'''^2 \bar "|"
    des''''_4 aes'''_3 f'''^2 ees'''_3 des''' \ottava #0 aes'' f'' ees''^2 des''_2 aes' f' ees' \bar "||"
    \break

    % 7.12
    \clef treble \key des \major
    \textMark \markup \italic "2.  D♭   ·   Dominant seventh"
    des'4^1_2 f' aes' ces'' des'' f''_1 aes''^1 ces''' \ottava #1 des''' f'''_1 aes'''^1_2 ces''''_3 \bar "|"
    des'''' ces'''' aes''' f'''^3_1 des'''_4 \ottava #0 ces''' aes'' f''^2 des'' ces'' aes' f' \bar "||"
    \break

    % 7.13
    \clef treble \key des \major
    \textMark \markup \italic "3.  D♭   ·   Diminished seventh"
    des'4^1_2 fes'^3_4 g'^1_1 bes' des''^4 fes''_1 g''^1 bes''_4 \ottava #1 des'''^1_2 fes'''_1 g'''_2 bes'''_3 \bar "|"
    des''''_4 bes''' g''' fes''' des'''^4 \ottava #0 bes''_1 g'' fes''^2_3 des''^4_1 bes'^3 g' fes'_4 \bar "||"
    \break

    % 7.14
    \clef treble \key d \major
    \textMark \markup \italic "4.  Dominant seventh, first inversion of D"
    cis'4^1_2 e' g' a' cis'' e''_1 g''^1 a'' \ottava #1 cis'''_1 e''' g'''^1_2 a'''_3 \bar "|"
    cis''''_4 a'''_3 g''' e'''^3_1 cis'''_4 \ottava #0 a'' g'' e''^2 cis'' a' g' e' \bar "||"
    \break

    % 8.11
    \clef treble \key d \major
    \textMark \markup \italic "1.  D   ·   Added second"
    d'4^0_2 e' fis' a'^0 d''^1 e'' fis''_1 a'' d'''^1 \ottava #1 e''' fis'''^1_1 a''' \bar "|"
    d''''^4 a'''^3 fis''' e'''^2_3 d''' \ottava #0 a''^\markup \fontsize #-3 \bold \center-column { "E" "3" } fis'' e''^0_2 d'' a' fis' e' \bar "||"
    \break

    % 8.12
    \clef treble \key d \major
    \textMark \markup \italic "2.  D   ·   Dominant seventh"
    d'4^0_2 fis' a'^0 c'' d''^1 fis''_1 a'' c''' d'''^1 \ottava #1 fis'''_1 a'''^1_2 c''''_3 \bar "|"
    d''''_4 c'''' a'''_2 fis'''^3_1 d'''_4 \ottava #0 c'''^3 a'' fis'' d'' c''^2 a' fis' \bar "||"
    \break

    % 8.13
    \clef treble \key d \major
    \textMark \markup \italic "3.  D   ·   Diminished seventh"
    d'4^0_2 f' gis'^4 b' d''^1 f''_1 gis''^4_3 b''_4 d'''^1_2 \ottava #1 f'''^2_1 gis'''^1_2 b'''^2_3 \bar "|"
    d''''^3_4 b'''^2_3 gis'''^1_2 f'''^2_1 d'''^1_\markup \fontsize #-3 \bold \center-column { "4" "E" } \ottava #0 b''^4 gis''_4 f'' d'' b' gis'^4 f'^2 \bar "||"
    \break

    % 8.14
    \clef treble \key ees \major
    \textMark \markup \italic "4.  Dominant seventh, first inversion of E♭"
    d'4^0_2 f' aes' bes' d''^1 f''_1 aes'' bes'' d'''^1 \ottava #1 f'''_1 aes'''^1_2 bes'''_3 \bar "|"
    d''''_4 bes'''_3 aes''' f'''^3_1 d'''_4 \ottava #0 bes''^4 aes'' f'' d'' bes' aes' f' \bar "||"
    \break

    % 9.11
    \clef treble \key ees \major
    \textMark \markup \italic "1.  E♭   ·   Added second"
    ees'4^\markup \fontsize #-3 \bold \center-column { "D" "1" }_2 f' g' bes' ees''^1 f'' g''_1 bes'' \ottava #1 ees'''^1 f''' g'''^1_1 bes''' \bar "|"
    ees'''' bes''' g''' f'''^2_3 ees''' \ottava #0 bes''^4 g'' f''_2 ees'' bes' g' f' \bar "||"
    \break

    % 9.12
    \clef treble \key ees \major
    \textMark \markup \italic "2.  E♭   ·   Dominant seventh"
    ees'4^1_2 g' bes' des'' ees''^1 g''_1 bes'' des''' \ottava #1 ees'''^1 g'''_1 bes'''^1_2 des''''^2_3 \bar "|"
    ees''''^3_4 des'''' bes'''^1_2 g'''^3_1 ees'''_4 \ottava #0 des'''^3 bes'' g'' ees'' des''^3 bes' g' \bar "||"
    \break

    % 9.13
    \clef treble \key ees \major
    \textMark \markup \italic "3.  E♭   ·   Diminished seventh"
    ees'4^1_2 ges' a'^0 c'' ees''^1 ges''_1 a''_3 c'''_4 \ottava #1 ees'''^1_2 ges'''^2_1 a'''^1_2 c''''^2_3 \bar "|"
    ees''''^3_4 c''''_3 a'''_2 ges'''^2_1 ees'''^1_\markup \fontsize #-3 \bold \center-column { "4" "E" } \ottava #0 c'''^3_2 a'' ges'' ees'' c''^2 a'^0 ges' \bar "||"
    \break

    % 9.14
    \clef treble \key e \major
    \textMark \markup \italic "4.  Dominant seventh, first inversion of E"
    dis'4^\markup \fontsize #-3 \bold \center-column { "D" "1" }_2 fis'^2 a'^0 b' dis''^1 fis''_1 a'' b'' \ottava #1 dis'''^1 fis'''_1 a'''^1_2 b''' \bar "|"
    dis''''^\markup \fontsize #-3 \bold "(3)"_4 b'''_3 a''' fis'''^3_1 dis'''_4 \ottava #0 b''^\markup \fontsize #-3 \bold \center-column { "E" "4" } a'' fis'' dis'' b' a' fis' \bar "||"
  }
}
