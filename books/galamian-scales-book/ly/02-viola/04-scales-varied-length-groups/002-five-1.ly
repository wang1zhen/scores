\version "2.24.4"
\include "ly/shared/exercise.ily"

% Groups of five, exercise 1.
\score {
  \new Staff \absolute {
    \stemlessScales
    \clef alto \key c \major d4 e f g a \bar "|" b c'^1 d' e' f' \bar "|" g'_1 a' b'^1 c'' d''
    \bar "|" \clef treble e'' f'' g''_1 a''^1 b'' \bar "|" c'''^1_1 d''' e'''^1 f'''_1 g'''
    \bar "|"
    \break

    \clef treble \key c \major a'''^\markup \fontsize #-2 "*" g''' f''' e'''_2 d'''^3 \bar "|"
    c'''_3 b'' a''^3 g''_2 f'' \bar "|" \clef alto e''^4_4 d'' c'' b' a' \bar "|" g' f' e' d'
    c' \bar "|" b a g f e \bar "||"
    \break
  }
}
