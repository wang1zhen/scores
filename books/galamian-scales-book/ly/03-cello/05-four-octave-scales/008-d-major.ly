\version "2.24.4"
\include "ly/shared/exercise.ily"

% D Major
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key d \major d,4^1 e, fis, g,^0 a,^1 b, cis d^0 \bar "|"
    e^1 fis g a^0 b^1 cis' d' e'^1 \clef treble \bar "|"
    fis'^\markup \fontsize #-3 \bold \center-column { "(2)" "3" } g'^1 a'^2 b'^1 cis'' d'' e''^1 fis'' \bar "|"
    g''^1 a'' b''^1 cis''' d'''^3 cis''' b'' a''^2
    \break
    % line 2
    \clef treble \key d \major g''4 fis''^2 e'' d''^3 cis'' b' a'^2 g' \clef bass \bar "|"
    fis'^\markup \fontsize #-3 \bold \center-column { "(2)" "3" } e' d'^4 cis' b a^0 g^4 fis \bar "|"
    e d^0 cis^4 b, a, g,^0 fis,^4 e,
    \bar "||"
  }
}
