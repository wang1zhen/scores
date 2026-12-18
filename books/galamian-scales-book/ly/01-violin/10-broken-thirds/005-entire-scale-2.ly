\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch10-vn-va.ily"

% Entire scales 2: source/01-violin.pdf p60
\score {
  \new Staff \absolute {
    \stemlessScales
    \chTenSettings
    \clef treble \key c \major
    g4_1\fingerR "1" b a c' b d' c' e' d' f' e' g' \bar "|" \newMeasure
    f' a' g' b' a' c'' b' d'' c'' e'' d'' f'' \bar "|" \newMeasure
    e'' g'' f''^1 a''_4 g''_1 b'' a'' c'''^2_4 b''_1 d''' c''' e''' \bar "|" \newMeasure
    \ottava #1 d'''_1 f'''^2 e''' g''' f'''_1 a''' g''' b'''^2 a'''_1 c'''' b''' d'''' \bar "|" \newMeasure
    \break

    \clef treble \key c \major
    e''''^4_4 c''''^3_3 d'''' b''' c'''' a''' b'''_4 g'''^3 a''' f''' g'''_4 e''' \bar "|" \newMeasure
    f''' d'''^3 \ottava #0 e'''_4 c''' d''' b'' c'''_4 a''^3 b'' g'' a''_4 f'' \bar "|" \newMeasure
    g'' e''^1 f'' d'' e'' c'' d'' b' c'' a' b' g' \bar "|" \newMeasure
    a' f' g' e' f' d' e' c' d' b c' a \bar "||"
  }
}
