\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch09-vn-va.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p93 line 1
    \clef alto \key c \major
    % Diminished
    \barLabel "Diminished" d4 f!_2 b^1_1 d'_2 f'!^1_3 b'^3_2 d''^4_3 b' f'_3 d'^3_2 b_1 f^3_2 \bar "|" \newMeasure
    % Augmented
    \barLabel "Augmented" dis4^1_1 g^3_1 b^1 dis'_1 g'^1_2 b'^2_3 dis''^3_4 b' g' dis'^3 b_3 g^3 \bar "|" \newMeasure
    \break

    % p93 line 2
    \clef alto \key c \major
    % C Major
    \barLabel "C Major" c4 e_1 g^1 c'_1 e'^1_2 g'_3 c''_4 g' e' c'^4 g_3 e^2 \bar "|" \newMeasure
    % end
    \once \override NoteHead.duration-log = #0 c1 \bar "||"
  }
}
