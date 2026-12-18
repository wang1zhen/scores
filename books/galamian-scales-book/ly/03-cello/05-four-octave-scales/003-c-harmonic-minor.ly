\version "2.24.4"
\include "ly/shared/exercise.ily"

% C Harmonic Minor
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key c \minor c,4^0 d,^1 ees, f, g,^0 aes,^1 b,^4_3 c^1_4 \bar "|"
    d_0 ees_1 f^1 g aes_1 b^1 c' d'^4_1 \clef treble \bar "|"
    ees'^1 f' g'_1 aes'^1 b'_1 c'' d''^1_1 ees'' \bar "|"
    f''^1 g''_1 aes''^1 b''_1 c'''^3_2 b'' aes''_2 g''^2
    \break
    % line 2
    \clef treble \key c \minor f''4^1_3 ees''^2 d'' c''^3_2 b' aes'_2 g'^4 f'_4 \clef bass \bar "|"
    ees' d'^4_1 c'_4 b aes^4 g_4 f ees^4 \bar "|"
    d_0 c_4 b,^4_3 aes,^1_1 g,^0 f,^4 ees, d,
    \bar "||"
  }
}
