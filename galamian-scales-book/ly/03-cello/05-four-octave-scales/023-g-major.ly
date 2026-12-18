\version "2.24.4"
\include "ly/shared/exercise.ily"

% G Major
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key g \major g,4^0 a,^1 b, c d^0 e^1 fis g \bar "|"
    a^0 b^1 c' d' \clef treble e'^1 fis' g' a'^1 \bar "|"
    b' c''^1 d'' e''^1 fis'' g'' a''^1 b'' \bar "|"
    c'''^1 d''' e'''^1 fis''' g'''^3 fis''' e''' d'''^2
    \break
    % line 2
    \clef treble \key g \major c'''4 b''^2 a'' g''^3 fis'' e'' d''^2 c'' \bar "|"
    b'^2 a' g'^4 fis' e' d'^4 c' b \clef bass \bar "|"
    a^0 g^4 fis e d^0 c^4 b, a,
    \bar "||"
  }
}
