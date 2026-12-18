\version "2.24.4"
\include "ly/shared/exercise.ily"

% F Harmonic Minor
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key f \minor f,4^1 g,^3 aes,^4 bes,^1 c des e^1_1 f_2 \bar "|"
    g_1 aes^1_2 bes c'^4_1 \clef treble des'^1_2 e'^3_1 f'^4 g'^1_1 \bar "|"
    aes' bes'^1 c''_1 des''^1_2 e''_1 f'' g''^1_1 aes'' \bar "|"
    bes''^1 c'''_1 des'''^1 e'''_1 f'''^3_2 e''' des'''_2 c'''^2
    \break
    % line 2
    \clef treble \key f \minor bes''4_3 aes''^2 g'' f''^3_2 e'' des''_2 c''^2 bes'_3 \bar "|"
    aes'^2 g' f'^4_2 e'_1 des'_2 c'^4_1 bes_4 aes \clef bass \bar "|"
    g^4 f^2_2 e des^4 c bes, aes,^4 g,
    \bar "||"
  }
}
