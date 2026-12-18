\version "2.24.4"
\include "ly/shared/exercise.ily"

% F-Sharp Harmonic Minor
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key fis \minor fis,4^1 gis, a, b,^1 cis d eis^1 fis \bar "|"
    gis a^0 b^1 cis'^3 \clef treble d'^1_4 eis'^3_1 fis'^4_2 gis'^1_1 \bar "|"
    a' b'^1 cis''_1 d''^1 eis''^2_1 fis''^3 gis''^1_1 a'' \bar "|"
    b''^1_3 cis'''_1 d'''^1 eis'''_1 fis'''^3_2 eis''' d'''_2 cis'''^2
    \break
    % line 2
    \clef treble \key fis \minor b''4_3 a''^2 gis'' fis''^3_2 eis'' d''_2 cis''^2 b'_3 \bar "|"
    a'^2 gis' fis'^4_2 eis' d'_4 cis'^3_3 b a^0 \clef bass \bar "|"
    gis^4 fis eis d^4 cis b, a,^4 gis,
    \bar "||"
  }
}
