\version "2.24.4"
\include "ly/shared/exercise.ily"

% A Major
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key a \major a,4^1 b, cis d^0 e^1 fis gis a^0 \bar "|"
    b^1 cis'^3 d'^1_4 e'^3_1 \clef treble fis'^1_3 gis'_1 a' b'^1_1 \bar "|"
    cis'' d''^1 e'' fis''^1 gis'' a'' b''^1 cis''' \bar "|"
    d'''^1 e''' fis'''^1 gis''' a'''^3 gis''' fis''' e'''^2
    \break
    % line 2
    \clef treble \key a \major d'''4 cis'''^2 b'' a''^3 gis'' fis'' e''^2 d'' \bar "|"
    cis''^2 b' a'^3_2 gis' fis'_3 e'^3 d'^1_4 cis'^3_3 \clef bass \bar "|"
    b^1 a^0 gis^4 fis e d^0 cis^4 b,
    \bar "||"
  }
}
