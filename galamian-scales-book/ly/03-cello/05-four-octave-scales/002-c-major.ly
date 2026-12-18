\version "2.24.4"
\include "ly/shared/exercise.ily"

% C Major
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key c \major c,4^0 d,^1 e, f, g,^0 a,^1 b, c \bar "|"
    d^0 e^1 f g a^0 b^1 c' d'^4_1 \clef treble \bar "|"
    e'^1_\markup \fontsize #-3 \bold \center-column { "3" "(2)" } f'_1 g'_2 a'^1_1 b' c'' d''^1 e'' \bar "|"
    f''^1 g'' a''^1 b'' c'''^3 b'' a'' g''^2
    \break
    % line 2
    \clef treble \key c \major f''4 e''^2 d'' c''^3 b' a' g'^4_2 f'_1 \clef bass \bar "|"
    e'^1_\markup \fontsize #-3 \bold \center-column { "3" "(2)" } d'^4_1 c'^2_2 b a^0 g^4 f e \bar "|"
    d^0 c^4 b, a, g,^0 f,^4 e, d,
    \bar "||"
  }
}
