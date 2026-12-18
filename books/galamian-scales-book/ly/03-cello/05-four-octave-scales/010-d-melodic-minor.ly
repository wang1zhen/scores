\version "2.24.4"
\include "ly/shared/exercise.ily"

% D Melodic Minor
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key d \minor d,4^1 e, f, g,^0 a,^1 b, cis d^0 \bar "|"
    e^1 f g a^0 b^1 cis' d' e'^1 \clef treble \bar "|"
    f'^2 g'^1 a'^2 b'^1 cis'' d'' e''^1 f'' \bar "|"
    g''^1 a'' b''^1 cis''' d'''^3 c'''! bes''! a''^2
    \break
    % line 2
    \clef treble \key d \minor g''4 f''^2 e'' d''^3 c''! bes'! a'^2 g' \clef bass \bar "|"
    f'^2 e' d'^4 c'! bes! a^0 g^4 f \bar "|"
    e d^0 c!^4 bes,! a, g,^0 f,^4 e,
    \bar "||"
  }
}
