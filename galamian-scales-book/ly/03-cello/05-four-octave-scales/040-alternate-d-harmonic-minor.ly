\version "2.24.4"
\include "ly/shared/exercise.ily"

% D Harmonic Minor, alternate fingering systems (System 1 above, System 2 below)
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key d \minor d,4^1_1 e, f,^1 g,_1 a, bes,^1 cis_1 d \bar "|"
    e^1 f_1 g a^1 bes_1 cis' d'^1 e'_1 \clef treble \bar "|"
    f' g'^1_1 a' bes'_1 cis''^1 d'' e''_1 f''^1 \bar "|"
    g''_1 a'' bes''^1_1 cis''' d'''^3_3 cis''' bes'' a''^3^\etcMark_2
    \bar "|"
  }
}
