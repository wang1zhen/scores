\version "2.24.4"
\include "ly/shared/exercise.ily"

% E Major
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key e \major e,4^1 fis, gis, a,^1 b, cis dis^1 e \bar "|"
    fis gis^1 a b cis'^1 dis' e' fis'^1 \clef treble \bar "|"
    gis'^\markup \fontsize #-3 \bold \center-column { "(3)" "2" } a'^1 b' cis''^1 dis'' e'' fis''^1 gis'' \bar "|"
    a''^1 b'' cis'''^1 dis''' e'''^3 dis''' cis''' b''^2
    \break
    % line 2
    \clef treble \key e \major a''4 gis''^2 fis'' e''^3 dis'' cis'' b'^2 a' \clef bass \bar "|"
    gis'^\markup \fontsize #-3 \bold \center-column { "(3)" "2" } fis' e'^4 dis' cis' b^4 a gis \bar "|"
    fis^4 e dis cis^4 b, a, gis,^4 fis,
    \bar "||"
  }
}
