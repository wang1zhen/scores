\version "2.24.4"
\include "ly/shared/exercise.ily"

% D Harmonic Minor
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key d \minor d,4^1 e, f, g,^0 a,^1 bes, cis^1 d \bar "|"
    e f^1 g a bes^1_\markup \fontsize #-3 \bold \center-column { "I" } cis'^3 d'^4 e'^1_1 \clef treble \bar "|"
    f'^2 g'^1 a'^2_1 bes'^1 cis''^2_1 d''^3 e''^1_1 f'' \bar "|"
    g''^1 a''_1 bes''^1 cis'''_1 d'''^3_2 cis''' bes''_2 a''^2
    \break
    % line 2
    \clef treble \key d \minor g''4_3 f''^2 e'' d''^3_2 cis'' bes'_2 a'^2 g'_4 \clef bass \bar "|"
    f'^2 e' d'^4_4 cis' bes a^4 g f \bar "|"
    e^4 d cis bes,^2 a,^1 g,^0 f,^4 e,
    \bar "||"
  }
}
