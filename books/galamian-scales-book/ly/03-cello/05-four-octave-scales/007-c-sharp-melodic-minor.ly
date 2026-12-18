\version "2.24.4"
\include "ly/shared/exercise.ily"

% C-Sharp Melodic Minor
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key cis \minor cis,4^1 dis, e, fis,^1 gis, ais, bis,^1 cis \bar "|"
    dis e^1 fis gis ais^1_\markup \fontsize #-3 \bold \center-column { "I" } bis cis' dis'^1 \clef treble \bar "|"
    e'^2 fis'^1 gis'^2 ais'^1 bis' cis'' dis''^1 e'' \bar "|"
    fis''^1 gis'' ais''^1 bis'' cis'''^3 b''! a''! gis''^2
    \break
    % line 2
    \clef treble \key cis \minor fis''4 e''^2 dis'' cis''^3 b'! a'! gis'^2_4 fis' \clef bass \bar "|"
    e'^2_1 dis'_4 cis'^2_2 b! a!^0 gis^4 fis e \bar "|"
    dis^4 cis b,! a,!^4 gis, fis, e,^4 dis,
    \bar "||"
  }
}
