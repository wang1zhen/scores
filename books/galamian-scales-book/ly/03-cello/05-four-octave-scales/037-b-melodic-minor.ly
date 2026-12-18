\version "2.24.4"
\include "ly/shared/exercise.ily"

% B Melodic Minor
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key b \minor b,4^1_2 cis^3_4 d^4_0 e^1_1 fis gis ais^1_\markup \fontsize #-3 \bold \center-column { "I" } b \bar "|"
    cis' d'^1 e' fis' \clef treble gis'^1 ais' b' cis''^1 \bar "|"
    d'' e''^1 fis'' gis''^1 ais'' b'' cis'''^1 d''' \bar "|"
    e'''^1 fis''' gis'''^1 ais''' b'''^3 a''' g''' fis'''^2
    \break
    % line 2
    \clef treble \key b \minor e'''4 d'''^2 cis''' b''^3 a'' g'' fis''^2 e'' \bar "|"
    d''^2 cis'' b'^3 a' g' fis'^4 e' d' \clef bass \bar "|"
    cis'^3 b^1 a^0 g^4 fis e d^\markup \fontsize #-3 \bold \center-column { "(0)" "4" }_0 cis^3_4
    \bar "||"
    \once \override NoteHead.duration-log = #0 b,1^1_2 \bar "||"
  }
}
