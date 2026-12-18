\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch06-va.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \chSixSettings

    % p81 line 1
    \time 16/4 \clef alto \key g \major
    g4^2_1 a b d' g' a' b' d'' g'' d'' b' a' g' d' b a \bar "|"
    g4^2_1 b d' f' g' b' d'' f'' g'' f'' d'' b' g' f' d' b \bar "|"
    \break

    % p81 line 2
    \time 16/4 \clef alto \key g \major
    g4^2_1 bes cis'_4 e' g'^1 bes'_1 cis''^4_3 e''_1 g''_2 e''_1 cis''_3 bes'_1 g'_4 e' cis' bes \bar "||"
    \key aes \major g4^\markup \fontsize #-3 \bold \center-column { "(2)" "1" } bes^\markup \fontsize #-3 \bold \center-column { "(4)" "3" }_2 des'^\markup \fontsize #-3 \bold \center-column { "(2)" }_4 ees'_1 g' bes' des'' ees'' g'' ees'' des'' bes' g' ees' des' bes \bar "|"
    \break

    % p81 line 3
    \time 16/4 \clef alto \key aes \major
    aes4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } bes c' ees' aes' bes' c'' ees'' aes'' ees'' c'' bes' aes' ees' c' bes \bar "|"
    aes4^2_1 c' ees' ges' aes' c'' ees'' ges'' aes'' ges'' ees'' c'' aes' ges' ees' c' \bar "|"
    \break

    % p81 line 4
    \time 16/4 \clef alto \key aes \major
    aes4^2_1 ces' d'^1_4 f' aes'^1 ces''_1 d''^4_3 f''_1 aes''_2 f'' d''^4_3 ces''^3_1 aes'_4 f' d'^1_4 ces'^4_3 \bar "||"
    \key a \major gis4^\markup \fontsize #-3 \bold \center-column { "C" "(2)" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "C" } b^\markup \fontsize #-3 \bold \center-column { "(4)" "3" }_2 d'^\markup \fontsize #-3 \bold \center-column { "(2)" "1" }_4 e' gis' b' d'' e'' gis'' e'' d'' b' gis' e' d' b \bar "|"
    \break

    % p81 line 5
    \time 16/4 \clef alto \key a \major
    a4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } b cis' e' a' b' cis'' e'' a'' e'' cis'' b' a' e' cis' b \bar "|"
    a4^2_1 cis' e' g' a' cis'' e'' g'' a'' g'' e'' cis'' a' g' e' cis' \bar "|"
    \break

    % p81 line 6
    \time 16/4 \clef alto \key a \major
    a4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } c' dis'^1_4 fis' a'^1 c''_1 dis''^4_3 fis''_1 a''^4_2 fis''_1 dis''^4_3 c''^3_1 a'_4 fis' dis'^1 c'^4 \bar "||"
    \key bes \major a4^\markup \fontsize #-3 \bold \center-column { "C" "(2)" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "C" } c'_2 ees'_4 f'_1 a' c'' ees'' f'' a'' f'' ees'' c'' a' f' ees' c' \bar "|"
    \break

    % p81 line 7
    \time 16/4 \clef alto \key bes \major
    bes4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } c' d' f' bes' c'' d'' f'' bes'' f'' d'' c'' bes' f' d' c' \bar "|"
    bes4^\markup \fontsize #-3 \bold \center-column { "C" "2" }_1 d' f' aes' bes' d'' f'' aes'' bes'' aes'' f'' d'' bes' aes' f' d' \bar "|"
    \break

    % p81 line 8
    \time 16/4 \clef alto \key bes \major
    bes4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } des' e'_4 g' bes' des''_1 e''_3 g''_1 bes''_2 g''_1 e''_3 des''_1 bes'_4 g' e' des'_3 \bar "||"
    \key b \major ais4^\markup \fontsize #-3 \bold \center-column { "C" "(2)" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "C" } cis'_2 e'_4 fis'_1 ais' cis'' e'' fis'' ais'' fis'' e'' cis'' ais' fis' e' cis' \bar "|"
    \break

    % p81 line 9
    \time 16/4 \clef alto \key b \major
    b4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } cis' dis' fis' b' cis'' dis'' fis'' b'' fis'' dis'' cis'' b' fis' dis' cis' \bar "|"
    b4^2_1 dis' fis' a' b' dis'' fis'' a'' b'' a'' fis'' dis'' b' a' fis' dis' \bar "|"
    \break

    % p81 line 10
    \time 16/4 \clef alto \key b \major
    b4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } d' eis' gis' b' d'' eis''^1_3 gis''^2_1 b''_2 gis'' eis''^1_3 d''^3_1 b'_4 gis' eis' d' \bar "|"
    b4^2_1 dis' fis' ais' b' dis'' fis'' ais'' b'' ais'' fis'' dis'' b' ais' fis' dis' \bar "|"
    \time 1/4 \once \override NoteHead.duration-log = #0 b4 \bar "||"
  }
}
