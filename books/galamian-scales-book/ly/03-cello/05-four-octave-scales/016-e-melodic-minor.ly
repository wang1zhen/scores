\version "2.24.4"
\include "ly/shared/exercise.ily"

% E Melodic Minor
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key e \minor e,4^1_2 fis,^3_4 g,^4_0 a,^1_1 b, cis dis^1 e \bar "|"
    fis g^1 a b cis'^1 dis' e' fis'^1 \clef treble \bar "|"
    g' a'^1 b' cis''^1 dis'' e'' fis''^1 g'' \bar "|"
    a''^1 b'' cis'''^1 dis''' e'''^3 d''' c''' b''^2
    \break
    % line 2
    \clef treble \key e \minor a''4 g''^2 fis'' e''^3 d'' c'' b'^2 a' \clef bass \bar "|"
    g'^2 fis' e'^4 d' c' b^4 a^2 g^1 \bar "|"
    fis^3 e^1 d^0 c^4 b, a, g,^4_0 fis,^3_4
    \bar "||"
  }
}
