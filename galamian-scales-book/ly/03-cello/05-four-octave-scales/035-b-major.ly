\version "2.24.4"
\include "ly/shared/exercise.ily"

% B Major
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key b \major b,4^1 cis dis e^1 fis gis ais^1_\markup \fontsize #-3 \bold \center-column { "I" } b \bar "|"
    cis' dis'^1 e' fis' \clef treble gis'^1 ais' b' cis''^1 \bar "|"
    dis'' e''^1 fis'' gis''^1 ais'' b'' cis'''^1 dis''' \bar "|"
    e'''^1 fis''' gis'''^1 ais''' b'''^3 ais''' gis''' fis'''^2
    \break
    % line 2
    \clef treble \key b \major e'''4 dis'''^2 cis''' b''^3 ais'' gis'' fis''^2 e'' \bar "|"
    dis''^2 cis'' b'^3 ais' gis' fis'^4 e' dis' \clef bass \bar "|"
    cis'^4_\markup \fontsize #-3 \bold \center-column { "(I)" } b ais gis^4 fis e dis^4 cis
    \bar "||"
  }
}
