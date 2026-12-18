\version "2.24.4"
\include "ly/shared/exercise.ily"

% C Melodic Minor
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key c \minor c,4^0 d,^1 ees, f, g,^0 a,^1 b, c \bar "|"
    d^0 ees^1 f g a^0 b^1 c' d'^4_1 \clef treble \bar "|"
    ees'^1_2 f'_1 g'_2 a'^1_1 b' c'' d''^1 ees'' \bar "|"
    f''^1 g'' a''^1 b'' c'''^3 bes''! aes''! g''^2
    \break
    % line 2
    \clef treble \key c \minor f''4 ees''^2 d'' c''^3 bes'! aes'! g'^4_2 f' \clef bass \bar "|"
    ees'^1_2 d'^4_1 c'_2 bes! aes!^4 g f ees^4 \bar "|"
    d c bes,!^2 aes,! g,^0 f,^4 ees, d,
    \bar "||"
  }
}
