\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch09-vn-va.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p93 dim line 1
    \clef alto \key c \major
    % C
    \barLabel "C" c4 ees^1_2 ges^3_1 a^1 c'_1 ees'^1_2 ges'^2_1 a'^3_2 \bar "|" \newMeasure
    % C
    c''4^4_3 a' ges' ees'_2 c'^3_1 a_3 ges^4 ees_2 \bar "|" \newMeasure
    % D-flat
    des4 e!^1 g!_1 bes^1 des'_1 e'!^1_2 g'!^2_1 bes'^3_2 \bar "|" \newMeasure
    \break

    % p93 dim line 2
    \clef alto \key c \major
    % D-flat
    des''4^4_3 bes' g' e'_2 des'^3_1 bes_3 g^4 e_2 \bar "|" \newMeasure
    % D
    d!4 f^1 aes_1 b!^1 d'!_1 f'^1_2 aes'^2_1 b'!^3_2 \bar "|" \newMeasure
    % D
    d''4^4_3 b' aes' f'_2 d'^3_1 b_2 aes^4 f_2 \bar "|" \newMeasure
    \break

    % p93 dim line 3
    \clef alto \key c \major
    % D-sharp
    dis4_1 fis^1 a_1 c'^1 dis'^2_1 fis'^1_2 a'^2_1 c''^3_2 \bar "|" \newMeasure
    % D-sharp
    dis''4^4_3 c'' a' fis'_2 dis'^2_1 c'^1_3 a^3 fis_2 \bar "|" \newMeasure
    % end
    \once \override NoteHead.duration-log = #0 g1 \bar "||"
  }
}
