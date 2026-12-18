\version "2.24.4"
\include "ly/shared/exercise.ily"

% F-Sharp Major
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key fis \major fis,4^1 gis,^2 ais,^4 b,^1 cis dis eis^1 fis \bar "|"
    gis ais^1_\markup \fontsize #-3 \bold \center-column { "I" } b cis' \clef treble dis'^1 eis' fis' gis'^1 \bar "|"
    ais' b'^1 cis'' dis''^1 eis'' fis'' gis''^1 ais'' \bar "|"
    b''^1 cis''' dis'''^1 eis''' fis'''^3 eis''' dis''' cis'''^2
    \break
    % line 2
    \clef treble \key fis \major b''4 ais''^2 gis'' fis''^3 eis'' dis'' cis''^2 b' \bar "|"
    ais'^2 gis' fis'^4 eis' dis' cis'^4_\markup \fontsize #-3 \bold \center-column { "(I)" } b ais \clef bass \bar "|"
    gis^4 fis eis dis^4 cis b, ais,^4 gis,
    \bar "||"
  }
}
