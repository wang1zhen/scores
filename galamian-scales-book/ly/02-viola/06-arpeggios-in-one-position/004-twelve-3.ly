\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch06-va.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \chSixSettings

    % p74 line 1
    \time 12/4 \clef alto \key ees \major
    ees4^2_1 g^0_3 c'! ees' g' c''! ees'' c'' g' ees' c' g \bar "|"
    ees4^2_1 g^0_3 des'^4_2 ees'_4 g'_2 des''^2_1 ees''^4_3 des''^2_1 g'^3_2 ees'_4 des'_2 g^0_3 \bar "|"
    \break

    % p74 line 2
    \time 12/4 \clef alto \key ees \major
    ees4^2_1 aes c' ees' aes' c'' ees'' c'' aes' ees' c' aes \bar "|"
    ees4^2_1 aes ces' ees' aes' ces'' ees'' ces'' aes' ees' ces' aes \bar "|"
    \break

    % p74 line 3
    \time 12/4 \clef alto \key ees \major
    ees4^2_1 aes bes ees' aes' bes' ees'' bes' aes' ees' bes aes \bar "|"
    ees4^2_1 g bes ees' g' bes' ees'' bes' g' ees' bes g \bar "||"
    \break

    % p74 line 4: E
    \time 12/4 \clef alto \key e \major
    dis4^2_1 fis^4 a^1 dis'^4 fis' a'^0 dis'' a' fis' dis'^4 a fis \bar "|"
    e4^2_1 g^4 b e' g' b' e'' b' g' e' b g \bar "|"
    \break

    % p74 line 5
    \time 12/4 \clef alto \key e \major
    e4^2_1 g^4 c' e' g' c'' e'' c'' g' e' c' g \bar "|"
    e4^2_1 gis^1_4 c'_2 e' gis'^4_2 c''^2_1 e'' c'' gis'^4_2 e' c'^3_2 gis^1_4 \bar "|"
    \break

    % p74 line 6
    \time 12/4 \clef alto \key e \major
    e4^2_1 gis^1 cis'!^3 e' gis' cis''! e'' cis'' gis' e' cis' gis^1 \bar "|"
    e4^2_1 gis^1_3 d'^0_2 e'^1_4 gis' d''^2_1 e''^4_3 d''_1 gis'_2 e'_4 d'^0_2 gis_3 \bar "|"
    \break

    % p74 line 7
    \time 12/4 \clef alto \key e \major
    e4^2_1 a cis' e' a' cis'' e'' cis'' a' e' cis' a \bar "|"
    e4^2_1 a c' e' a' c'' e'' c'' a' e' c' a \bar "|"
    \break

    % p74 line 8
    \time 12/4 \clef alto \key e \major
    e4^2_1 a^1 b e' a'^4 b' e'' b' a'^0 e' b a \bar "|"
    e4^2_1 gis^4 b e' gis' b' e'' b' gis' e' b gis \bar "||"
    \break

    % p74 line 9: F
    \time 12/4 \clef alto \key f \major
    e4^2_1 g bes e' g' bes' e'' bes' g' e' bes g^0 \bar "|"
    f4^2_1 aes c' f' aes' c'' f'' c'' aes' f' c' aes \bar "|"
  }
}
