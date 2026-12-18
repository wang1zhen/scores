\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch09-vn-va.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p93 dom line 1
    \clef alto \key f \major
    % C7
    \barLabel "C" c4 e^1\fr "2" "(1" g\fr "1" "2" bes!^1\fr "" "4)" c'_1 e'^1_3 g'^2_2 bes'!^3_3 \bar "|" \newMeasure
    % C7
    c''4^4 bes'! g' e'_3 c'^4 bes!_4 g e^2_1 \bar "|" \newMeasure
    % F7
    c4 ees^1_1 f a^1 c'_1 ees'^1_2 f'_1 a'^3_2 \bar "|" \newMeasure
    \break

    % p93 dom line 2
    \clef alto \key f \major
    % F7
    c''4^4_3 a' f' ees'_2 c'^4_1 a^3_4 f ees^2 \bar "|" \newMeasure
    % B-flat7
    d4_1 f^1 aes_1 bes!^1 d'_1 f'^1_2 aes'^2_1 bes'! \bar "|" \newMeasure
    % B-flat7
    d''4^4_3 bes'!_2 aes' f'_2 d'^4_1 bes!_4 aes f^3 \bar "|" \newMeasure
  }
}
