\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch02-finger-lines.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % four-finger line 1
    \clef alto \key c \major \positionMark "C" d4 e f g^4 a^1 b c' d'^4 e'^1 f' g' a' \bar "|" b'^4
    a'^4_\fg \markup \groupFinger "(3" g' f' e'_4 d'^4 c' b a_\fg \markup \groupFinger "4)" g^4 f e
    \bar "|"
    \break

    % four-finger line 2
    \clef alto \key c \major e4^1 f g a b^1 c' d' e' f'^1 g' a' b' \bar "|" c''^4
    b'^4_\fg \markup \groupFinger "(3" a' g' f'_4 e'^4 d' c' b_\fg \markup \groupFinger "4)" a^4 g
    f \bar "|"
    \break

    % four-finger line 3
    \clef alto \key c \major f4^1 g a b c'^1 d' e' f' g'^1 a' b' c'' \bar "|" d''^4
    c''^4_\fg \markup \groupFinger "(3" b' a' g'_4 f'^4 e' d' c'_\fg \markup \groupFinger "4)" b^4
    a g \bar "|"
    \break

    % four-finger line 4
    \clef alto \key c \major f4^1 g a b c'^1 d' e' f' g'^1 a' b' c'' \bar "|" b'^4 a' g' f' e'^4 d'
    c' b a^4 g f e \bar "||"
    \break
  }
}
