\version "2.24.4"
\include "ly/shared/exercise.ily"

% B-Flat Harmonic Minor
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key bes \minor bes,4^1 c^3 des^4 ees^1 f ges a^1_0 bes_1 \bar "|"
    c'_3 des'^1_4 ees'^2_1 f'_3 \clef treble ges'^1_4 a'^2_1 bes'^3_2 c''^1_1 \bar "|"
    des'' ees''^1 f''_1 ges''^1 a''_1 bes'' c'''^1_1 des''' \bar "|"
    ees'''^1 f'''_1 ges'''^1 a'''_1 bes'''^3_2 a''' ges'''_2 f'''^2
    \break
    % line 2
    \clef treble \key bes \minor ees'''4_3 des'''^2 c''' bes''^3_2 a'' ges''_2 f''^2 ees''_3 \bar "|"
    des''^2 c'' bes'^3_2 a'^2 ges'^1_4 f'^4_3 ees'^2 des'_4 \clef bass \bar "|"
    c'^4_3 bes^2 a_0 ges^4_4 f ees des^4 c
    \bar "||"
  }
}
