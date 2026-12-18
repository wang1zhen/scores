\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch06-va.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \chSixSettings

    % p75 line 1
    \time 12/4 \clef alto \key f \major
    f4^2_1 aes des' f' aes' des'' f'' des'' aes' f' des' aes \bar "|"
    f4^2_1 a^1_4 des'^3_2 f'^1 a'^4_2 des''^2_1 f''_3 des'' a'^4_2 f'^1 des'^3 a^1_4 \bar "|"
    \break

    % p75 line 2
    \time 12/4 \clef alto \key f \major
    f4^2_1 a^4_3 d'! f' a' d''! f'' d'' a' f' d' a \bar "|"
    f4^2_1 a^1_3 ees'^4_2 f'_4 a' ees''^2_1 f''^4_3 ees'' a'^3_2 f' ees'^4_2 a^1_3 \bar "|"
    \break

    % p75 line 3
    \time 12/4 \clef alto \key f \major
    f4^2_1 bes^1_4 d' f' bes' d'' f'' d'' bes' f' d' bes \bar "|"
    f4^2_1 bes des' f' bes' des'' f'' des'' bes' f' des' bes \bar "|"
    \break

    % p75 line 4
    \time 12/4 \clef alto \key f \major
    f4^2_1 bes c' f' bes' c'' f'' c'' bes' f' c' bes \bar "|"
    f4^2_1 a c' f' a' c'' f'' c'' a' f' c' a \bar "||"
    \break

    % p75 line 5: F-sharp
    \time 12/4 \clef alto \key fis \major
    eis4^2_1 gis b eis' gis' b' eis'' b' gis' eis' b gis \bar "|"
    fis4^2_1 a cis' fis' a' cis'' fis'' cis'' a' fis' cis' a \bar "|"
    \break

    % p75 line 6
    \time 12/4 \clef alto \key fis \major
    fis4^2_1 a d' fis' a' d'' fis'' d'' a' fis' d' a \bar "|"
    fis4^2_1 ais^1_4 d'^3_2 fis' ais'^4_2 d''^2_1 fis'' d'' ais'^4_2 fis'_4 d'^3 ais^1_4 \bar "|"
    \break

    % p75 line 7
    \time 12/4 \clef alto \key fis \major
    fis4^2_1 ais^\markup \fontsize #-3 \bold \center-column { \groupFinger "(1" "4" } dis'!^\markup \fontsize #-3 \bold \center-column { \groupFinger "3)" \transparent "4" } fis' ais' dis''! fis'' dis'' ais' fis' dis' ais \bar "|"
    fis4^2_1 ais^1 e'^4_2 fis'^1_4 ais'_2 e''^2_1 fis''^4_3 e'' ais'^3_2 fis' e'^4_2 ais^1_3 \bar "|"
    \break

    % p75 line 8
    \time 12/4 \clef alto \key fis \major
    fis4^2_1 b^1_4 dis' fis' b' dis'' fis'' dis'' b' fis' dis' b \bar "|"
    fis4^2_1 b^1_4 d' fis' b' d'' fis'' d'' b' fis' d' b \bar "|"
    \break

    % p75 line 9
    \time 12/4 \clef alto \key fis \major
    fis4^2_1 b^1_4 cis' fis' b' cis'' fis'' cis'' b' fis' cis' b \bar "|"
    fis4^2_1 ais cis' fis' ais' cis'' fis'' cis'' ais' fis' cis' ais \bar "||"
  }
}
