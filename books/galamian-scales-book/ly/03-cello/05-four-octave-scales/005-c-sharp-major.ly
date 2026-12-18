\version "2.24.4"
\include "ly/shared/exercise.ily"

% C-Sharp Major
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key cis \major cis,4^1 dis, eis, fis,^1 gis, ais, bis,^1 cis \bar "|"
    dis eis^1 fis gis ais^1_\markup \fontsize #-3 \bold \center-column { "I" } bis cis' dis'^1 \clef treble \bar "|"
    eis'^\markup \fontsize #-3 \bold \center-column { "(2)" "3" } fis'^1 gis'^2 ais'^1 bis' cis'' dis''^1 eis'' \bar "|"
    fis''^1 gis'' ais''^1 bis'' cis'''^3 bis'' ais'' gis''^2
    \break
    % line 2
    \clef treble \key cis \major fis''4 eis''^2 dis'' cis''^3 bis' ais' gis'^2 fis' \clef bass \bar "|"
    eis'^\markup \fontsize #-3 \bold \center-column { "(2)" "3" } dis' cis'^4 bis ais gis^4 fis eis \bar "|"
    dis^4 cis bis, ais,^4 gis, fis, eis,^4 dis,
    \bar "||"
  }
}
