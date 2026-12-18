\version "2.24.4"
\include "ly/shared/exercise.ily"

% E-Flat Harmonic Minor
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key ees \minor ees,4^1 f, ges, aes,^1 bes,^3 ces d^1_0 ees^2_1 \bar "|"
    f_3 ges^1 aes_1 bes ces'^1 d'^3_1 ees'^4 f'^1_1 \clef treble \bar "|"
    ges'_2 aes'^1_\markup \fontsize #-3 \bold \center-column { "4" "(3)" } bes'_1 ces''^1 d''^2_1 ees''^3 f''^1_1 ges'' \bar "|"
    aes''^1 bes''_1 ces'''^1 d'''_1 ees'''^3_2 d''' ces'''_2 bes''^2
    \break
    % line 2
    \clef treble \key ees \minor aes''4_3 ges''^2 f'' ees''^3_2 d'' ces''_2 bes'^2 aes'_\markup \fontsize #-3 \bold \center-column { "4" "(3)" } \clef bass \bar "|"
    ges'^2 f' ees'^4_2 d'^3_1 ces'^1_4 bes^4 aes ges_4 \bar "|"
    f^4_3 ees^2_1 d^1_0 ces^4 bes, aes, ges,^4 f,
    \bar "||"
  }
}
