\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch10-vn-va.ily"

% On one string: source/02-viola.pdf p86
\score {
  \new Staff \absolute {
    \stemlessScales
    \chTenSettings
    \clef alto \key f \major \positionMark "C"
    d4^1 f e_1 g^4 f^1 a_4 g_1 bes^4 a^1 c'_4 bes_1 d' \bar "|" \newMeasure
    c'^1 e'_4 d'_1 f' e'^1 g' f'_1 a' g'^1 bes' a'_2 c'' \bar "|" \newMeasure
    d''^4_4 bes'^3_3 c'' a' bes'_4 g' a'^4 f'_1 g'_4 e' f'^4 d' \bar "|" \newMeasure
    e'_4 c' d'^4 bes c'_4 a bes^4 g a_4 f g^4 e \bar "||"
    \break

    \clef alto \key f \major \positionMark "G"
    a4 c' bes d'^2_4 c' e'_3 d' f'^2 e' g'_3 f' a'^2 \bar "|" \newMeasure
    g' bes'_3 a' c''^2 bes' d''_3 c'' e''^2 d'' f''_3 e'' g'' \bar "|" \newMeasure
    a''^4_4 f''^3_3 g'' e'' f'' d''_3 e'' c''^2 d'' bes'_3 c'' a'^2 \bar "|" \newMeasure
    bes' g'_3 a' f'^2 g' e'_3 f' d'^2 e' c'_3 d' bes^2 \bar "||"
    \break

    \clef alto \key f \major \positionMark "D"
    e'4^1 g' f'_1 a' g'^3 bes'^2 a' c''_2 bes' d'' c'' e''^2 \bar "|" \newMeasure
    \clef treble d'' f''_2 e'' g'' f'' a''^2 g'' bes''_2 a''^1 c''' bes'' d''' \bar "|" \newMeasure
    e'''^4_4 c'''^3_3 d''' bes'' c''' a'' bes''^3 g''_3 a'' f''^3 g'' e'' \bar "|" \newMeasure
    \clef alto f'' d''_3 e'' c''^3 d'' bes' c'' a'_3 bes' g'^3 a' f' \bar "||"
    \break

    \clef treble \key f \major \positionMark "A"
    bes'4 d'' c''^1 e''_4 d''^1_2 f'' e''^1_2 g'' f''^1_2 a'' g''^1_2 bes'' \bar "|" \newMeasure
    a''^1_2 c''' bes''^1_2 d''' c'''^1_2 e''' d'''^1_2 f''' e'''^1_2 g''' f'''^1_2 a''' \bar "|" \newMeasure
    bes'''^3_4 g'''^2_3 a''' f''' g'''^3_4 e''' f'''^3_4 d''' e'''^3_4 c''' d'''^3_4 bes'' \bar "|" \newMeasure
    c'''^3_4 a'' bes''^3_4 g'' a''^3_4 f'' g''^3_4 e'' f''^3_4 d'' e''^3_4 c'' \bar "||"
  }
}
