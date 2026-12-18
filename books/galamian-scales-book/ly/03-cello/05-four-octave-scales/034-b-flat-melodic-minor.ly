\version "2.24.4"
\include "ly/shared/exercise.ily"

% B-Flat Melodic Minor
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key bes \minor bes,4^1 c des ees^1 f g a^1_0 bes_1 \bar "|"
    c'_\markup \fontsize #-3 \bold \center-column { "2" "(3)" } des'^1_1 ees'_2 f'_4 \clef treble g'^1 a' bes' c''^1 \bar "|"
    des'' ees''^1 f'' g''^1 a'' bes'' c'''^1 des''' \bar "|"
    ees'''^1 f''' g'''^1 a''' bes'''^3 aes'''! ges'''! f'''^2
    \break
    % line 2
    \clef treble \key bes \minor ees'''4 des'''^2 c''' bes''^3 aes''! ges''! f''^2 ees'' \bar "|"
    des''^2 c'' bes'^3 aes'! ges'! f'^4 ees' des' \clef bass \bar "|"
    c'^4 bes aes! ges!^4 f ees des^4 c
    \bar "||"
  }
}
