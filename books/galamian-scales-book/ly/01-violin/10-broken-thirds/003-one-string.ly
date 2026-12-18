\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch10-vn-va.ily"

% On one string: source/01-violin.pdf p59-60
\score {
  \new Staff \absolute {
    \stemlessScales
    \chTenSettings
    \clef treble \key c \major \positionMark "G"
    a4^1 c' b_1 d'^4 c'^1 e'_4 d'_1 f'^4 e'^1 g'_4 f'_1 a' \bar "|" \newMeasure
    g'^1 b'_4 a'_1 c'' b'^1 d'' c''_1 e'' d''^1 f'' e''_2 g'' \bar "|" \newMeasure
    a''^4_4 f''^3_3 g'' e'' f''_4 d'' e''^4 c''_1 d''_4 b' c''^4 a' \bar "|" \newMeasure
    b'_4 g' a'^4 f' g'_4 e' f'^4 d' e'_4 c' d'^4 b \bar "||"
    \break

    \clef treble \key c \major \positionMark "D"
    e'4 g' f' a'^2_4 g' b'_3 a' c''^2 b' d''_3 c'' e''^2 \bar "|" \newMeasure
    d'' f''_3 e'' g''^2 f'' a''_3 g'' b''^2 a'' c'''_3 b'' d''' \bar "|" \newMeasure
    e'''^4_4 c'''^3_3 d''' b'' c''' a''_3 b'' g''^2 a'' f''_3 g'' e''^2 \bar "|" \newMeasure
    f'' d''_3 e'' c''^2 d'' b'_3 c'' a'^2 b' g'_3 a' f'^2 \bar "||"
    \break

    \clef treble \key c \major \positionMark "A"
    b'4^1 d'' c''_1 e'' d''^3 f''^2 e'' g''_2 f'' a'' g'' b''^2 \bar "|" \newMeasure
    a'' c'''_2 b'' d''' c''' e'''^2 d''' f'''_2 e'''^1 g''' f''' a''' \bar "|" \newMeasure
    b'''^4_4 g'''^3_3 a''' f''' g''' e''' f'''^3 d'''_3 e''' c'''^3 d''' b'' \bar "|" \newMeasure
    c''' a''_3 b'' g''^3 a'' f'' g'' e''_3 f'' d''^3 e'' c'' \bar "||"
    \break

    \clef treble \key c \major \positionMark "E"
    f''4 a'' g''^1 b''_4 a''^1_2 c''' b''^1_2 d''' c'''^1_2 e''' d'''^1_2 f''' \bar "|" \newMeasure
    e'''^1_2 g''' \ottava #1 f'''^1_2 a''' g'''^1_2 b''' a'''^1_2 c'''' b'''^1_2 d'''' c''''^1_2 e'''' \bar "|" \newMeasure
    f''''^3_4 d''''^2_3 e'''' c'''' d''''^3_4 b''' c''''^3_4 a''' b'''^3_4 g''' a'''^3_4 f''' \bar "|" \newMeasure
    \ottava #0 g'''^3_4 e''' f'''^3_4 d''' e'''^3_4 c''' d'''^3_4 b'' c'''^3_4 a'' b''^3_4 g'' \bar "||"
  }
}
