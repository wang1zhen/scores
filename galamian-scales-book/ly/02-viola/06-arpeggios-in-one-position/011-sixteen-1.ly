\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch06-va.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \chSixSettings

    % p79 line 4
    \time 16/4 \clef alto \key c \major
    c4 d e g^0 c' d'^0 e' g' c'' g' e' d' c' g e d \bar "|"
    c4 e g^0 bes c' e' g' bes' c'' bes' g' e' c' bes g e \bar "|"
    \break

    % p79 line 5
    \time 16/4 \clef alto \key c \major
    c4 ees fis^4 a c' ees' fis' a' c'' a' fis' ees' c' a fis ees \bar "||"
    \key des \major c4 ees ges aes c' ees' ges' aes' c'' aes' ges' ees' c' aes ges ees \bar "|"
    \break

    % p79 line 6
    \time 16/4 \clef alto \key des \major
    des4 ees f aes des' ees' f' aes' des'' aes' f' ees' des' aes f ees \bar "|"
    des4 f aes ces' des' f' aes' ces'' des'' ces'' aes' f' des' ces' aes f \bar "|"
    \break

    % p79 line 7
    \time 16/4 \clef alto \key des \major
    des4 e g bes des' e' g' bes' des'' bes' g' e' des' bes g e \bar "||"
    \key d \major cis4 e^2 g^0 a cis' e' g' a' cis'' a' g' e' cis' a g e \bar "|"
  }
}
