\version "2.24.4"
\include "ly/shared/exercise.ily"

% D Melodic Minor, alternate fingering systems (System 1 above, System 2 below)
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key d \minor d,4^1_1 e, f,^1 g,_1 a, b,^1 cis_1 d \bar "|"
    e^1 f_1 g a^1 b_1 cis' d'^1 e'_1 \clef treble \bar "|"
    f' g'^1_1 a' b'_1 cis''^1 d''_3 e''_1 f''^1 \bar "|"
    g''_1 a'' b''^1_1 cis''' d'''^3_3 c'''! bes''! a''^3^\etcMark_2
    \bar "|"
  }
}
