\version "2.24.4"
\include "ly/shared/exercise.ily"

% F Major
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key f \major f,4^4 g,^0 a,^1 bes, c d^0 e^1 f \bar "|"
    g a^0 bes^1 c'^2 \clef treble d'^1 e' f' g'^1 \bar "|"
    a' bes'^1 c'' d''^1 e'' f'' g''^1 a'' \bar "|"
    bes''^1 c''' d'''^1 e''' f'''^3 e''' d''' c'''^2
    \break
    % line 2
    \clef treble \key f \major bes''4 a''^2 g'' f''^3 e'' d'' c''^2 bes' \bar "|"
    a'^2 g' f'^4 e' d' c'^2 bes a^0 \clef bass \bar "|"
    g^4 f e d^0 c^4 bes, a, g,^0
    \bar "||"
  }
}
