\version "2.24.4"
\include "ly/shared/exercise.ily"

% F-Sharp Melodic Minor
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key fis \minor fis,4^1 gis, a, b,^1 cis dis eis^1 fis \bar "|"
    gis a^0 b^1 cis'^3 \clef treble dis'^1 eis'^3 fis'^4 gis'^1 \bar "|"
    a' b'^1 cis'' dis''^1 eis'' fis'' gis''^1 a'' \bar "|"
    b''^1 cis''' dis'''^1 eis''' fis'''^3 e'''! d'''! cis'''^2
    \break
    % line 2
    \clef treble \key fis \minor b''4 a''^2 gis'' fis''^3 e''! d''! cis''^2 b' \bar "|"
    a'^2 gis' fis'^4 e'! d'! cis'^3 b^1 a^0 \clef bass \bar "|"
    gis^4 fis e! d!^4 cis b, a,^4 gis,
    \bar "||"
  }
}
