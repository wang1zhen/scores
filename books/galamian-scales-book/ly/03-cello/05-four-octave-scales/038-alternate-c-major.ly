\version "2.24.4"
\include "ly/shared/exercise.ily"

% C Major, alternate fingering systems (System 1 above, System 2 below)
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key c \major c,4^0 d, e,^1 f,^2_1 g,^4 a,^1 b,^3_1 c^4 \bar "|"
    d^1 e^3_1 f^4 g^1 a^2_1 b^4 c'^1 d'^2_1 \clef treble \bar "|"
    e'^4 f'^1_1 g'^2 a'^3_1 b'^1 c''^2 d''^3_1 e''^1 \bar "|"
    f''^2_1 g''^3 a''^1_1 b''^2 c'''^3 b'' a'' g''^3^\etcMark_2
    \bar "|"
  }
}
