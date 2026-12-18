\version "2.24.4"
\include "ly/shared/exercise.ily"

% G Harmonic Minor
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key g \minor g,4^0 a,^1 bes, c_1 d^0 ees^1 fis_1 g \bar "|"
    a^0_1 bes^1 c' d'^4_1 \clef treble ees'^1_2 fis'^3_1 g'^4 a'^1_1 \bar "|"
    bes' c''^1 d''_1 ees''^1 fis''^2_1 g''^3 a''^1_1 bes'' \bar "|"
    c'''^1_3 d'''_1 ees'''^1 fis'''_1 g'''^3_2 fis''' ees'''_2 d'''^2
    \break
    % line 2
    \clef treble \key g \minor c'''4_3 bes''^2 a'' g''^3_2 fis'' ees''_2 d''^2 c''_3 \bar "|"
    bes'^2 a' g'^4_2 fis' ees'_2 d'^4 c'_4 bes \clef bass \bar "|"
    a^0 g^4_2 fis ees_4 d^0 c^4 bes,^2_2 a,
    \bar "||"
  }
}
