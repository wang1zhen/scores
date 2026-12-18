\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch06-va.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \chSixSettings

    % p78 line 1
    \time 12/4 \clef alto \key bes \major
    bes4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } ees' g' bes' ees'' g'' bes'' g'' ees'' bes' g' ees' \bar "|"
    bes4^2_1 ees' ges' bes' ees'' ges'' bes'' ges'' ees'' bes' ges' ees' \bar "|"
    \break

    % p78 line 2
    \time 12/4 \clef alto \key bes \major
    bes4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } ees' f' bes' ees'' f'' bes'' f'' ees'' bes' f' ees' \bar "|"
    bes4^2_1 d' f' bes' d'' f'' bes'' f'' d'' bes' f' d' \bar "||"
    \break

    % p78 line 3: B
    \time 12/4 \clef alto \key b \major
    ais4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } cis' e' ais' cis'' e'' ais'' e'' cis'' ais' e' cis' \bar "|"
    b4^2_1 d' fis' b' d'' fis'' b'' fis'' d'' b' fis' d' \bar "|"
    \break

    % p78 line 4
    \time 12/4 \clef alto \key b \major
    b4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } d' g' b' d'' g'' b'' g'' d'' b' g' d' \bar "|"
    b4^2_1 dis'^1 g'^3_2 b' dis''^4_2 g''^2_1 b''_3 g'' dis''^4_2 b'^1 g'^3_2 dis'^1 \bar "|"
    \break

    % p78 line 5
    \time 12/4 \clef alto \key b \major
    b4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } dis'^\markup \fontsize #-3 \bold \center-column { "(4)" "1" } gis'!^3 b' dis'' gis''! b'' gis'' dis'' b' gis' dis'^\markup \fontsize #-3 \bold \center-column { "(4)" "1" } \bar "|"
    b4^2_1 dis'^1 a'^4_2 b'_4 dis'' a''^2_1 b''^4_3 a''^2 dis''_2 b'_4 a'_2 dis'^1_3 \bar "|"
    \break

    % p78 line 6
    \time 12/4 \clef alto \key b \major
    b4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } e' gis' b' e'' gis'' b'' gis'' e'' b' gis' e' \bar "|"
    b4^2_1 e' g' b' e'' g'' b'' g'' e'' b' g' e' \bar "|"
    \break

    % p78 line 7
    \time 12/4 \clef alto \key b \major
    b4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } e' fis' b' e'' fis'' b'' fis'' e'' b' fis' e' \bar "|"
    b4^2_1 dis' fis' b' dis'' fis'' b'' fis'' dis'' b' fis' dis' \bar "||"
    \break

    % p78 line 8: C (an octave higher)
    \time 12/4 \clef alto \key c \major
    b4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } d' f' b' d'' f'' b'' f'' d'' b' f' d' \bar "|"
    c'4^2_1 ees' g' c'' ees'' g'' c''' g'' ees'' c'' g' ees' \bar "|"
    \break

    % p78 line 9
    \time 12/4 \clef alto \key c \major
    c'4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } ees' aes' c'' ees'' aes'' c''' aes'' ees'' c'' aes' ees' \bar "|"
    c'4^2_1 e'^1 aes'^\markup \fontsize #-3 \bold \center-column { "(4)" "3" }_2 c'' e''^4_2 aes''_1 c'''_3 aes'' e''^4_2 c'' aes'^3 e'^1 \bar "|"
  }
}
