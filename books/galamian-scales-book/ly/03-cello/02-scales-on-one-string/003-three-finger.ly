\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch02-finger-lines.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % three-finger line 1
    \clef tenor \key c \major e4^1_\fth f^2 g^4_2 a^1_\fth b c'^3_2 d'^1_\fth e' f'^3_2 g'^1_\fth
    a' b'^3_2 \bar "|" a'^2_1 b'^3_2 a' g' f'^3_2 e' d' c'^3_2 b a g^3_2 f \bar "||"
    \break

    % three-finger line 2
    \clef tenor \key c \major f4^1_\fth g^2 a^4_2 b^1_\fth c' d' e'^1_\fth f' g' a'^1_\fth b' c''
    \bar "|" b'^2_1 c''^3_2 b' a' g'^3_2 f' e' d'^3_2 c' b a^3_2 g \bar "||"
    \break

    % three-finger line 3
    \clef tenor \key c \major g4^1_\fth a b^3_2 c'^1_\fth d' e'^3_2 f'^1_\fth g' a'^3_2 b'^1_\fth
    c'' d''^3_2 \bar "|" c''^2_1 d''^3_2 c'' b'^1_\fth a'^3_2 g' f'^1_\fth e'^3_2 d' c'^1_\fth
    b^3_2 a \bar "||"
    \break

    % three-finger line 4
    \clef tenor \key c \major a4^1_\fth b c'^3_2 d'^1_\fth e' f'^3_2 g'^1_\fth a' b'^3_2 c''^1_\fth
    d'' e''^3_2 \bar "|" d''^3_2 c'' b'^1_\fth a'^3_2 g' f'^1_\fth e'^3_2 d' c'^1_\fth b^3_2 a
    g^1_\fth \bar "||"
    \break
  }
}
