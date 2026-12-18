\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch13.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p98 line 1 (the bracket is unlabelled in the source)
    \clef alto \key c \major \positionMark "C" d4^1 c d e fis^1_1 gis^2_2 bes^1_3 c'_1 d'
    e'^1\startGroup fis'_1 gis'^3 \bar "|" \newMeasure bes'_3 aes' ges' e'_3\stopGroup d'^3 c'
    bes_3 aes^4 ges^3 e^2_2 d c \bar "|"
    \newMeasure
    \break

    % p98 line 2
    \clef alto \key c \major dis4^2_2 cis dis f!^1_3 g_1 a! b!^1 cis'_1 dis' f'!^1_3 g'_1
    a'! \bar "|" \newMeasure b'! a' g' f'_3 ees'^3 des' b!_3 a^3_2 g f_3 ees^2 des
    \bar "|"
    \newMeasure
    \break

    % p98 line 3
    \clef alto \key c \major e!4^2_2 d! e fis^1 gis_1 bes^3_2 c'^1 d'!_1 e'! fis'^1 gis'_1
    bes'^3_2 \bar "|" \newMeasure c'' bes' aes' ges'_3 e'^3_2 d' c'_3 bes^3 aes ges_3 e^2 d
    \bar "|" \newMeasure \wholeNote c1 \bar "||"
    \newMeasure
    \break
  }
}
