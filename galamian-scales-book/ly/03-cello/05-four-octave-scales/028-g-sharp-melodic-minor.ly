\version "2.24.4"
\include "ly/shared/exercise.ily"

% G-Sharp Melodic Minor
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key gis \minor gis,4^1 ais, b, cis^1 dis eis fisis^1 gis \bar "|"
    ais b^1 cis' dis' \clef treble eis'^1 fisis'^\markup \fontsize #-3 \bold \center-column { \groupFinger "(2" "3" } gis'^\markup \fontsize #-3 \bold \center-column { \groupFinger "3)" "4" } ais'^1 \bar "|"
    b' cis''^1 dis'' eis''^1 fisis'' gis'' ais''^1 b'' \bar "|"
    cis'''^1 dis''' eis'''^1 fisis''' gis'''^3 fis'''! e'''! dis'''^2
    \break
    % line 2
    \clef treble \key gis \minor cis'''4 b''^2 ais'' gis''^3 fis''! e''! dis''^2 cis'' \bar "|"
    b'^2 ais' gis'^4 fis'! e'! dis'^4 cis' b \clef bass \bar "|"
    ais^4 gis fis! e!^4 dis cis b,^4 ais,
    \bar "||"
  }
}
