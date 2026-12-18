\version "2.24.4"
\include "ly/shared/exercise.ily"

% G-Sharp Harmonic Minor
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key gis \minor gis,4^1 ais, b, cis^1 dis e fisis^1_\markup \fontsize #-3 \bold \center-column { "1" "II" } gis_2 \bar "|"
    ais_1 b^\markup \fontsize #-3 \bold \center-column { "I" "1" }_2 cis'^2_4 dis'^4_\markup \fontsize #-3 \bold \center-column { "1" "I" } \clef treble e'^1_2 fisis'^3_1 gis'^4 ais'^1_1 \bar "|"
    b' cis''^1_3 dis''_1 e''^1 fisis''^2_1 gis''^3 ais''^1_1 b'' \bar "|"
    cis'''^1 dis'''_1 e'''^1 fisis'''_1 gis'''^3_2 fisis''' e'''_2 dis'''^2
    \break
    % line 2
    \clef treble \key gis \minor cis'''4_3 b''^2 ais'' gis''^3_2 fisis'' e''_2 dis''^2 cis''_3 \bar "|"
    b'^2 ais' gis'^4_2 fisis'^3 e'^1_2 dis'^4 cis'_\markup \fontsize #-3 \bold \center-column { "4" "II" } b \clef bass \bar "|"
    ais^\markup \fontsize #-3 \bold \center-column { "II" "4" } gis_2 fisis e^4_4 dis cis b,^4 ais,
    \bar "||"
  }
}
