\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch06-va.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \chSixSettings

    % p72 line 1: C
    \time 12/4 \clef alto \key f \major
    c4 ees^2_1 g^0_3 c' ees' g' c'' g' ees' c' g^0_3 ees \bar "|"
    c4 ees^2_1 aes c' ees' aes' c'' aes' ees' c' aes ees \bar "|"
    c4 e^2_1 aes^1_4 c' e'_4 aes'^4_3 c'' aes' e' c' aes e \bar "|"
    \break

    % p72 line 2
    \time 12/4 \clef alto \key f \major
    c4 e^2_1 a! c' e' a'! c'' a' e' c' a e \bar "|"
    c4 e^2_1 bes^1_4_\extStart c'^3_2 e'_4 bes'^4_3 c''^2_1 bes'^4_3 e'^1_4 c'^3_2 bes^1_4 e^2_1 \bar "|"
    \break

    % p72 line 3
    \time 12/4 \clef alto \key f \major
    c4 f^3_2 a c' f' a'^0 c'' a' f' c' a f \bar "|"
    c4 f^3_2 aes c' f' aes' c'' aes' f' c' aes f \bar "|"
    \break

    % p72 line 4
    \time 12/4 \clef alto \key f \major
    c4 f^3_2 g^0 c' f' g' c'' g' f' c' g f \bar "|"
    c4 e^2_1 g c' e' g' c'' g' e' c' g e \bar "||"
    \break

    % p72 line 5: D-flat
    \time 12/4 \clef alto \key des \major
    c4 ees^2_1 ges c' ees' ges' c'' ges' ees' c' ges ees \bar "|"
    des4^1_\markup \starFinger { "1" }_\extBefore fes^3_2 aes_4 des' fes' aes' des'' aes' fes' des' aes_4 fes_2_\extAfter \bar "|"
    \break

    % p72 line 6
    \time 12/4 \clef alto \key des \major
    des4_1 fes^3_2 beses_1 des' fes'_1 beses'^0_4 des''^3_2 beses'^0 fes'^2 des'_3 beses fes \bar "|"
    des4_\extBefore f^3_2 beses^1_4 des'^4_3 f' beses' des''^3 beses'_2 f' des'_3 beses^1_4 f^3_2_\extAfter \bar "|"
    \break

    % p72 line 7
    \time 12/4 \clef alto \key des \major
    des4_1 f^3_2 bes!^2_1 des'_3 f' bes'! des'' bes' f' des' bes f \bar "|"
    des4 f^3_3 ces'^2_2 des'^4_3 f'_1 ces''^1_4 des''^3_2 ces''^1_4 f'^2_1 des'_3 ces'^2_2 f^3_3 \bar "|"
  }
}
