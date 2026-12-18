\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch10-vn-va.ily"

% Entire scales 1: source/01-violin.pdf p60
\score {
  \new Staff \absolute {
    \stemlessScales
    \chTenSettings
    \clef treble \key c \major
    a4 c' b d' c' e' d' f' e' g' f' a' \bar "|" \newMeasure
    g' b' a' c'' b' d'' c'' e'' d'' f'' e'' g'' \bar "|" \newMeasure
    f'' a''^3 g''^1 b''_4 a''_1 c'''^\markup \fontsize #-3 \bold "(4)" b'' d'''^2_4 c'''_1 e''' d''' f''' \bar "|" \newMeasure
    e'''_1 g'''^2 \ottava #1 f''' a''' g'''_1 b''' a''' c''''^2 b'''_1 d'''' c'''' e'''' \bar "|" \newMeasure
    \break

    \clef treble \key c \major
    f''''^4_4 d''''^3_3 e'''' c'''' d'''' b''' c''''_4 a'''^3 b''' g''' a'''_4 f''' \bar "|" \newMeasure
    \ottava #0 g''' e'''^3 f'''_4 d''' e''' c''' d'''_4 b''^3 c''' a'' b''_4 g'' \bar "|" \newMeasure
    a'' f''^1 g'' e'' f'' d'' e'' c'' d'' b' c'' a' \bar "|" \newMeasure
    b' g' a' f' g' e' f' d' e' c' d' b \bar "||"
  }
}
