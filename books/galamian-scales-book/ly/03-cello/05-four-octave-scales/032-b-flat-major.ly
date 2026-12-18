\version "2.24.4"
\include "ly/shared/exercise.ily"

% B-Flat Major
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key bes \major bes,4^2_1 c^4_2 d^0_4 ees^1 f g a^0 bes^1 \bar "|"
    c'^2 d'^1 ees' f' \clef treble g'^1 a' bes' c''^1 \bar "|"
    d'' ees''^1 f'' g''^1 a'' bes'' c'''^1 d''' \bar "|"
    ees'''^1 f''' g'''^1 a''' bes'''^3 a''' g''' f'''^2
    \break
    % line 2
    \clef treble \key bes \major ees'''4 d'''^2 c''' bes''^3 a'' g'' f''^2 ees'' \bar "|"
    d''^2 c'' bes'^3 a' g' f'^4 ees' d' \clef bass \bar "|"
    c'^2 bes a^0 g^4 f ees d^0_4 c^4_2
    \bar "||"
  }
}
