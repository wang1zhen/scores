\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch06-va.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \chSixSettings

    % p73 line 1
    \time 12/4 \clef alto \key des \major
    des4 ges^4_3 bes^2_1 des' ges' bes' des'' bes' ges' des' bes ges \bar "|"
    des4_\extBefore ges^4_3 beses^2_1 des' ges' beses'^0_4 des''^3 beses'^0 ges' des' beses ges_\extAfter \bar "|"
    \break

    % p73 line 2
    \time 12/4 \clef alto \key des \major
    des4 ges^4_3 aes_4 des' ges' aes' des'' aes' ges' des' aes ges \bar "|"
    des4_\extBefore f^3_2 aes des' f' aes' des'' aes' f' des' aes f \bar "||"
    \break

    % p73 line 3: D
    \time 12/4 \clef alto \key d \major
    cis4 e^2_3 g^0_0 cis'^4_4 e'_2 g'^3_4 cis''_3 g'_4 e' cis'_4 g e_3 \bar "|"
    d4^1_2 f^3_4 a_2 d'^0_0 f'_3 a'^0_0 d''_4 a'_0 f'_3 d'^0_0 a^2_2 f_4 \bar "|"
    \break

    % p73 line 4
    \time 12/4 \clef alto \key d \major
    d4^1_2 f^3_4 bes_3 d'^0_0 f'_3 bes'_\markup \fontsize #-3 \bold \center-column { "2" "A" } d''_4 bes' f'_3 d'^0_0 bes_3 f_4 \bar "|"
    d4^1_2 fis^4_4 bes^2_3 d'^0_0 fis'^3_3\startGroup bes'^1_1 d''^4_4 bes' fis'^3\stopGroup d'^0_0 bes^2_3 fis_4 \bar "|"
    \break

    % p73 line 5
    \time 12/4 \clef alto \key d \major
    d4^1_2 fis^3_4 b!_3 d'^0_0 fis'_3 b'!_2 d''_4 b' fis'_3 d'_0 b_3 fis_4 \bar "|"
    d4_2 fis^4_4 c'^3_3 d'^0_0 fis'_3 c''^1_2 d''^3_4 c''^1_2 fis'^2_3 d'^0_0 c'_3 fis^4_4 \bar "|"
    \break

    % p73 line 6
    \time 12/4 \clef alto \key d \major
    d4^1_2 g^4_0 b_3 d'^0_0 g'_4 b'_2 d''_4 b' g' d'^0_0 b_3 g^0_0 \bar "|"
    d4_2 g^4_0 bes_3 d'^0_0 g'_4 bes'_2 d''_4 bes' g' d'_0 bes_3 g^0_0 \bar "|"
    \break

    % p73 line 7
    \time 12/4 \clef alto \key d \major
    d4_2 g^4_0 a_2 d'^0_0 g'_4 a'_0 d''_4 a'_0 g'_4 d'_0 a_2 g^0_0 \bar "|"
    d4^1_2 fis^3_4 a_2 d'_0 fis'_3 a'_0 d''_4 a' fis'_3 d' a_2 fis_4 \bar "||"
    \break

    % p73 line 8: E-flat
    \time 12/4 \clef alto \key ees \major
    d4_1_\extStart f^3_2 aes d'^0_3 f' aes' d'' aes' f' d' aes f \bar "|"
    ees4^2_1 ges bes ees' ges' bes' ees'' bes' ges' ees' bes ges \bar "|"
    \break

    % p73 line 9
    \time 12/4 \clef alto \key ees \major
    ees4^2_1 ges ces' ees' ges' ces'' ees'' ces'' ges' ees' ces' ges \bar "|"
    ees4^2_1 g^0_\markup \fontsize #-3 \bold \center-column { "0" "(4)" } ces'_2 ees' g'^\markup \fontsize #-3 \bold \center-column { "(4)" "3" } ces'' ees'' ces'' g' ees' ces' g \bar "|"
  }
}
