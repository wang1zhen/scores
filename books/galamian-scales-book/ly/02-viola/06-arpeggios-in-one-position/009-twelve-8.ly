\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch06-va.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \chSixSettings

    % p79 line 1
    \time 12/4 \clef alto \key c \major
    c'4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } e'^\markup \fontsize #-3 \bold \center-column { "(4)" "1" } a'!^3 c'' e'' \clef treble a''! c''' a'' \clef alto e'' c'' a' e'^\markup \fontsize #-3 \bold \center-column { "(4)" "1" } \bar "|"
    c'4^2_1 e'^1 bes'^4_2 c''^1_4 e'' \clef treble bes''^2_1 c'''^4_3 bes'' \clef alto e'' c'' bes'_2 e'^1_3 \bar "|"
    \break

    % p79 line 2
    \time 12/4 \clef alto \key c \major
    c'4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } f' a' c'' \clef treble f'' a'' c''' a'' f'' \clef alto c'' a' f' \bar "|"
    c'4^2_1 f' aes' c'' \clef treble f'' aes'' c''' aes'' f'' \clef alto c'' aes' f' \bar "|"
    \break

    % p79 line 3
    \time 12/4 \clef alto \key c \major
    c'4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } f' g' c'' \clef treble f'' g'' c''' g'' f'' \clef alto c'' g' f' \bar "|"
    c'4^2_1 e' g' c'' e'' \clef treble g'' c''' g'' \clef alto e'' c'' g' e' \bar "|"
    \time 1/4 <f c' a' f''>4 \bar "||"
  }
}
