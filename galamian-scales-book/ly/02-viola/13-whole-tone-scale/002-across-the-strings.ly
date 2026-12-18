\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch13.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p98 line 4
    \clef alto \key c \major c4 d^1_2 e^2_3 fis^3_4 gis^1_1\sa "G" ais^2_2 c' d'^0_0 e'^1_2
    fis'_3 gis'_4 ais'^1_1 \bar "|" \newMeasure c'' bes' aes'^3_4 ges'^2_3 e'^1_2 d'^0_0 c'^3_3
    bes aes ges^3_4 e^2_3 d_2 \bar "|"
    \newMeasure
    \break

    % p98 line 5
    \clef alto \key c \major e4^2_3 fis_4 gis^4_1 ais^1_2 c'^2_3 d'^3_0 e'^1_2\sa "D" fis'_3
    gis'_4 ais'^4_1 c''^1 d''^2 \bar "|" \newMeasure e'' d'' c'' bes'^4_1 aes'^3_4 ges'^2_3
    e'^1_2 d'^3_0 c'^2_3 bes aes^4 ges_4 \bar "|"
    \newMeasure
    \break

    % p98 line 6
    \clef alto \key c \major aes4^2_3\sa "C" bes c'^4_1 d'^1\sa "G" e' fis'_1\sb "D"
    gis'^1\sa "D" ais'^2_3 c''_4 d''^4_1 e''^1 fis'' \bar "|" \newMeasure gis''^3_4 fis'' e''
    d''^4_1 c''_4 bes' aes'^1 ges'^3_1\sa "G" e'^2_3 d'^1 c'^4\sa "C" bes^3_4 \bar "|"
    \newMeasure
    \break

    % p99 line 1
    \clef alto \key c \major c'4^2_3\sa "C"\sb "C" d' e'_1\sb "G" fis'^1\sa "G" gis'^2
    ais'^3_1\sb "D" c''^1\sa "D" d'' e''_4 \clef treble fis''^4_1 gis''^1 ais''^2_3 \bar "|" \newMeasure
    c'''_4 bes'' aes'' ges''^4\sa "D" \clef alto e''^3_4\sb "D" d'' c''^1 bes'^3_1\sa "G" aes'_3\sb "G"
    ges' e'^4_1\sa "C" d'^3_4 \bar "|" \newMeasure \wholeNote c'1 \bar "||"
    \newMeasure
    \break

    % p99 line 2
    \clef alto \key c \major cis4^1_1 dis f^3 g^0_0 a^1_2 b!^2_3 cis'^3_4 dis'^1_1 f'^2_2
    g' a'^0_0 b'!^1_2 \bar "|" \newMeasure cis''_3 b' a'^0_0 g'_3 f' ees'^1 des'^3_4
    b^2_3 a^1_2 g^0_0 f_3 ees \bar "|"
    \newMeasure
    \break

    % p99 line 3
    \clef alto \key c \major f4^2_3 g^3_0 a_1 b^1 cis'^2 dis'^3_1 f'^1_2 g'^2 a'_0
    b'^4_1 cis''^1 dis''^2_3 \bar "|" \newMeasure f''^3_4 dis'' cis'' b'^4_1 a'^3_0
    g'^2_3 f' ees'^3_1 des'_3 b_2 a^4_1 g \bar "|"
    \newMeasure
    \break

    % p99 line 4
    \clef alto \key c \major a4^2_3\sa "C" b cis'_1 dis'^1_2\sa "G" f'^2_3 g'_1
    a'^1_2\sa "D" b' cis''_4 dis''^4_1 f''^1_2 g'' \bar "|" \newMeasure a'' g'' f''
    ees''^4_1\sa "D" des''_4 b' a'^1_2 g'^3_1\sa "G" f'_3\sb "G" ees' des'^4\sa "C" ces'_4
    \bar "|"
    \newMeasure
    \break

    % p99 line 5
    \clef alto \key c \major des'4^2_3\sa "C"\sb "C" ees' f'_1\sb "G" g'^1_2\sa "G" a'
    b'!_1\sb "D" cis''^1\sa "D" dis''_3 \clef treble f''^3_4 g''^4_1 a''^1 b''! \bar "|" \newMeasure
    cis''' b''! a'' g''^4_1\sa "D" f''_4 \clef alto ees'' des''^1 ces''^3\sa "G" a'^2_3\sb "G" g'^1
    f'^4\sa "C" ees'_4\sb "C" \bar "|" \newMeasure \wholeNote des'1 \bar "||"
    \newMeasure
    \break
  }
}
