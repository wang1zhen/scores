\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch06-va.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \chSixSettings

    % p80 line 1
    \time 16/4 \clef alto \key d \major
    d4 e fis a d' e' fis' a' d'' a' fis' e' d' a fis e \bar "|"
    d4 fis a c' d' fis' a' c'' d'' c'' a' fis' d' c' a fis \bar "|"
    \break

    % p80 line 2
    \time 16/4 \clef alto \key d \major
    d4 f gis^1 b d' f' gis'^4 b' d'' b' gis' f' d' b gis f \bar "||"
    \key ees \major d4^1 f_2 aes^1_4 bes_1 d' f' aes' bes' d'' bes' aes' f' d' bes aes f \bar "|"
    \break

    % p80 line 3
    \time 16/4 \clef alto \key ees \major
    ees4^2_1 f g bes ees' f' g' bes' ees'' bes' g' f' ees' bes g f \bar "|"
    ees4^2_1 g bes des' ees' g' bes' des'' ees'' des'' bes' g' ees' des' bes g \bar "|"
    \break

    % p80 line 4
    \time 16/4 \clef alto \key ees \major
    ees4^2_1 ges a_4 c' ees'_4 ges'_1 a'^0_3 c'' ees''_2 c''_1 a' ges'_1 ees'_4 c' a_4 ges_3 \bar "||"
    \key e \major dis4^1 fis_2 a_4 b_1 dis'^4 fis' a' b' dis'' b' a' fis' dis' b a fis \bar "|"
    \break

    % p80 line 5
    \time 16/4 \clef alto \key e \major
    e4^2_1 fis gis b e' fis' gis' b' e'' b' gis' fis' e' b gis fis \bar "|"
    e4^2_1 gis^4 b d'^0 e' gis' b' d'' e'' d'' b' gis' e' d' b gis \bar "|"
    \break

    % p80 line 6
    \time 16/4 \clef alto \key e \major
    e4_1 g^0_3 ais^2_4 cis'^4 e'^1 g'_1 ais'^1_3 cis''^2_1 e''_2 cis''_1 ais'_3 g'_1 e'_4 cis'^4 ais^2_4 g^0_3 \bar "||"
    \key f \major e4^\markup \fontsize #-3 \bold \center-column { "(2)" "1" }_1 g^\markup \fontsize #-3 \bold \center-column { "(0)" "3" }_2 bes^\markup \fontsize #-3 \bold \center-column { "(2)" "1" }_4 c'_1 e' g' bes' c'' e'' c'' bes' g' e' c' bes g \bar "|"
    \break

    % p80 line 7
    \time 16/4 \clef alto \key f \major
    f4^2_1 g a c' f' g' a' c'' f'' c'' a' g' f' c' a g \bar "|"
    f4^2_1 a c' ees' f' a' c'' ees'' f'' ees'' c'' a' f' ees' c' a \bar "|"
    \break

    % p80 line 8
    \time 16/4 \clef alto \key f \major
    f4^2_1 aes^4 b^1_4 d'^3 f' aes'_1 b'^1_3 d''^2_1 f''_2 d''_1 b'^4_3 aes'^3_1 f'_4 d' b_4 aes_3 \bar "||"
    \key ges \major f4^\markup \fontsize #-3 \bold \center-column { "(2)" "1" }_1 aes^\markup \fontsize #-3 \bold \center-column { "(4)" "3" }_2 ces'^\markup \fontsize #-3 \bold \center-column { "(2)" "1" }_4 des'_1 f' aes' ces'' des'' f'' des'' ces'' aes' f' des' ces' aes \bar "|"
    \break

    % p80 line 9
    \time 16/4 \clef alto \key ges \major
    ges4^2_1 aes bes des' ges' aes' bes' des'' ges'' des'' bes' aes' ges' des' bes aes \bar "|"
    ges4^2_1 bes des' fes' ges' bes' des'' fes'' ges'' fes'' des'' bes' ges' fes' des' bes \bar "|"
    \break

    % p80 line 10
    \time 16/4 \clef alto \key ges \major
    ges4^2_1 beses^4_3 c'^1_4 ees'_2 ges'^1 beses'^3_1 c''^4 ees''^2_1 ges''_2 ees''_1 c''^4_3 beses'^3 ges'^1_4 ees' c'^1_4 beses^4_3 \bar "||"
    \key g \major fis4^\markup \fontsize #-3 \bold \center-column { "(2)" "1" }_1 a^\markup \fontsize #-3 \bold \center-column { "(4)" "3" }_2 c'^\markup \fontsize #-3 \bold \center-column { "(2)" "1" }_4 d'_1 fis' a' c'' d'' fis'' d'' c'' a' fis' d' c' a \bar "|"
  }
}
