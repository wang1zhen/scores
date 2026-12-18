\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch06-va.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \chSixSettings

    % p76 line 1: G
    \time 12/4 \clef alto \key g \major
    fis4^2_1 a c' fis' a' c'' fis'' c'' a' fis' c' a \bar "|"
    g4^2_1 bes d' g' bes' d'' g'' d'' bes' g' d' bes \bar "|"
    \break

    % p76 line 2
    \time 12/4 \clef alto \key g \major
    g4^2_1 bes ees' g' bes' ees'' g'' ees'' bes' g' ees' bes \bar "|"
    g4^2_1 b^1 ees'^3_2 g' b'^4_2 ees''^2_1 g'' ees'' b'^4_2 g' ees' b^1 \bar "|"
    \break

    % p76 line 3
    \time 12/4 \clef alto \key g \major
    g4^2_1 b^4 e' g' b' e'' g'' e'' b' g' e' b \bar "|"
    g4^2_1 b^1 f'^4_2 g'_4 b' f''^2_1 g''^4_3 f'' b'^3 g' f'^4_2 b^1_3 \bar "|"
    \break

    % p76 line 4
    \time 12/4 \clef alto \key g \major
    g4^2_1 c' e' g' c'' e'' g'' e'' c'' g' e' c' \bar "|"
    g4^2_1 c' ees' g' c'' ees'' g'' ees'' c'' g' ees' c' \bar "|"
    \break

    % p76 line 5
    \time 12/4 \clef alto \key g \major
    g4^2_1 c' d' g' c'' d'' g'' d'' c'' g' d' c' \bar "|"
    g4^2_1 b d' g' b' d'' g'' d'' b' g' d' b \bar "||"
    \break

    % p76 line 6: A-flat
    \time 12/4 \clef alto \key aes \major
    g4^2_1 bes des' g' bes' des'' g'' des'' bes' g' des' bes \bar "|"
    aes4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } ces' ees' aes' ces'' ees'' aes'' ees'' ces'' aes' ees' ces' \bar "|"
    \break

    % p76 line 7
    \time 12/4 \clef alto \key aes \major
    aes4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } ces' fes' aes' ces'' fes'' aes'' fes'' ces'' aes' fes' ces' \bar "|"
    aes4^2_1 c'^1_4 fes'^3_2 aes' c''^4_2 fes''^2_1 aes'' fes'' c''^4_2 aes'^1 fes'^3 c'^1_4 \bar "|"
    \break

    % p76 line 8
    \time 12/4 \clef alto \key aes \major
    aes4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } c'^\markup \fontsize #-3 \bold \center-column { \groupFinger "(1" } f'!^\markup \fontsize #-3 \bold \center-column { \groupFinger "3)" } aes' c'' f''! aes'' f'' c'' aes' f' c' \bar "|"
    aes4^2_1 c'^1 ges'^4_2 aes'^1_4 c'' ges''^2_1 aes''^4_3 ges''^2 c''^3 aes' ges'^4_2 c'^1_3 \bar "|"
    \break

    % p76 line 9
    \time 12/4 \clef alto \key aes \major
    aes4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } des' f' aes' des'' f'' aes'' f'' des'' aes' f' des' \bar "|"
    aes4^2_1 des' fes' aes' des'' fes'' aes'' fes'' des'' aes' fes' des' \bar "|"
  }
}
