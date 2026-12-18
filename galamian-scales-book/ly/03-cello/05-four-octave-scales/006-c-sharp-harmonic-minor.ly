\version "2.24.4"
\include "ly/shared/exercise.ily"

% C-Sharp Harmonic Minor
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key cis \minor cis,4^1 dis, e, fis,^1 gis, a, bis,^1 cis \bar "|"
    dis e^1 fis gis a^0 bis^1 cis'^2 dis'^4_1 \clef treble \bar "|"
    e'^1_2 fis'_4 gis'_1 a'^1 bis'_1 cis'' dis''^1_1 e'' \bar "|"
    fis''^1 gis''_1 a''^1 bis''_1 cis'''^3_2 bis'' a''_2 gis''^2
    \break
    % line 2
    \clef treble \key cis \minor fis''4_3 e''^2 dis'' cis''^3_2 bis' a'_2 gis'^4 fis'_4 \clef bass \bar "|"
    e' dis'^4_1 cis'^2_2 bis^1 a^0 gis^4 fis e \bar "|"
    dis^4 cis bis, a,^4 gis, fis, e,^4 dis,
    \bar "||"
  }
}
