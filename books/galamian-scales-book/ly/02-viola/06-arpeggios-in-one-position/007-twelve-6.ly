\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch06-va.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \chSixSettings

    % p77 line 1
    \time 12/4 \clef alto \key aes \major
    aes4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } des' ees' aes' des'' ees'' aes'' ees'' des'' aes' ees' des' \bar "|"
    aes4^2_1 c' ees' aes' c'' ees'' aes'' ees'' c'' aes' ees' c' \bar "||"
    \break

    % p77 line 2: A
    \time 12/4 \clef alto \key a \major
    gis4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } b d' gis' b' d'' gis'' d'' b' gis' d' b \bar "|"
    a4^2_1 c' e' a' c'' e'' a'' e'' c'' a' e' c' \bar "|"
    \break

    % p77 line 3
    \time 12/4 \clef alto \key a \major
    a4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } c' f' a' c'' f'' a'' f'' c'' a' f' c' \bar "|"
    a4^2_1 cis'^1_4 f'^3_2 a' cis''^4_2 f''^2_1 a'' f'' cis''^4_2 a'^1 f'^3_2 cis'^1_4 \bar "|"
    \break

    % p77 line 4
    \time 12/4 \clef alto \key a \major
    a4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } cis'^\markup \fontsize #-3 \bold \center-column { "(4)" "1" } fis'!^3 a' cis'' fis''! a'' fis'' cis'' a' fis' cis'^\markup \fontsize #-3 \bold \center-column { "(4)" "1" } \bar "|"
    a4^2_1 cis'^1 g'^4_2 a'_4 cis'' g''^2_1 a''^4_3 g'' cis''^4_2 a'^1 g'^3_2 cis'^1_3 \bar "|"
    \break

    % p77 line 5
    \time 12/4 \clef alto \key a \major
    a4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } d' fis' a' d'' fis'' a'' fis'' d'' a' fis' d' \bar "|"
    a4^2_1 d' f' a' d'' f'' a'' f'' d'' a' f' d' \bar "|"
    \break

    % p77 line 6
    \time 12/4 \clef alto \key a \major
    a4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } d' e' a' d'' e'' a'' e'' d'' a' e' d' \bar "|"
    a4^2_1 cis' e' a' cis'' e'' a'' e'' cis'' a' e' cis' \bar "||"
    \break

    % p77 line 7: B-flat
    \time 12/4 \clef alto \key bes \major
    a4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } c' ees' a' c'' ees'' a'' ees'' c'' a' ees' c' \bar "|"
    bes4^\markup \fontsize #-3 \bold \center-column { "C" "2" }_\markup \fontsize #-3 \bold \center-column { "1" "C" } des' f' bes' des'' f'' bes'' f'' des'' bes' f' des' \bar "|"
    \break

    % p77 line 8
    \time 12/4 \clef alto \key bes \major
    bes4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } des' ges' bes' des'' ges'' bes'' ges'' des'' bes' ges' des' \bar "|"
    bes4^2_1 d'^1_4 ges'^3_2 bes' d''^4_2 ges''^2_1 bes''_3 ges'' d''^4_2 bes' ges'^3_2 d'^1_4 \bar "|"
    \break

    % p77 line 9
    \time 12/4 \clef alto \key bes \major
    bes4^2_\markup \fontsize #-3 \bold \center-column { "1" "C" } d'^\markup \fontsize #-3 \bold \center-column { "(4)" "1" } g'!^3 bes' d'' g''! bes'' g'' d'' bes' g' d'^\markup \fontsize #-3 \bold \center-column { "(4)" "1" } \bar "|"
    bes4^\markup \fontsize #-3 \bold \center-column { "C" "2" }_1 d'^1 aes'^4_2 bes'_4 d'' aes''^2_1 bes''^4_3 aes''^2_1 d''_2 bes'_4 aes'_2 d'^1_3 \bar "|"
  }
}
