\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch13.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p67 line 4
    \clef treble \key c \major g4 a^1_2 b^2_3 cis'^3_4 dis'^1_1\sa "D" f'^2_2 g' a'^0_0 b'^1_2
    cis''_3 dis''_4 f''^1_1 \bar "|" \newMeasure g'' f'' ees''^3_4 des''^2_3 b'^1_2 a'^0_0 g'^3_3
    f' ees' des'^3_4 b^2_3 a_2 \bar "|"
    \newMeasure
    \break

    % p67 line 5
    \clef treble \key c \major b4^2_3 cis'_4 dis'^4_1 f'^1_2 g'^2_3 a'^3_0 b'^1_2\sa "A" cis''_3
    dis''_4 f''^4_1 g''^1 a''^2 \bar "|" \newMeasure b'' a'' g'' f''^4_1 ees''^3_4 des''^2_3
    b'^1_2 a'^3_0 g'^2_3 f' ees'^4 des'_4 \bar "|"
    \newMeasure
    \break

    % p67 line 6
    \clef treble \key c \major ees'4^2_3\sa "G" f' g'^4_1 a'^1\sa "D" b' cis''_1\sb "A"
    dis''^1\sa "A" f''^2_3 g''_4 a''^4_1 b''^1 cis''' \bar "|" \newMeasure dis'''^3_4 cis''' b''
    a''^4_1 g''_4 f'' ees''^1 des''^3_1\sa "D" b'^2_3 a'^1 g'^4\sa "G" f'^3_4 \bar "|"
    \newMeasure
    \break

    % p68 line 1
    \clef treble \key c \major g'4^2_3\sa "G"\sb "G" a' b'_1\sb "D" cis''^1\sa "D" dis''^2
    f''^3_1\sb "A" g''^1\sa "A" a'' b''_4 cis'''^4_1 dis'''^1 f'''^2_3 \bar "|" \newMeasure
    g'''_4 f''' ees''' des'''^4\sa "A" b''^3_4\sb "A" a'' g''^1 f''^3_1\sa "D" ees''_3\sb "D"
    des'' b'^4_1\sa "G" a'^3_4 \bar "|" \newMeasure \wholeNote g'1 \bar "||"
    \newMeasure
    \break

    % p68 line 2
    \clef treble \key c \major gis4^1_1 ais c'^3 d'^0_0 e'^1_2 fis'^2_3 gis'^3_4 ais'^1_1 c''^2_2
    d'' e''^0_0 fis''^1_2 \bar "|" \newMeasure gis''_3 fis'' e''^0_0 d''_3 c'' bes'^1 aes'^3_4
    ges'^2_3 e'^1_2 d'^0_0 c'_3 bes \bar "|"
    \newMeasure
    \break

    % p68 line 3
    \clef treble \key c \major c'4^2_3 d'^3_0 e'_1 fis'^1 gis'^2 ais'^3_1 c''^1_2 d''^2 e''_0
    fis''^4_1 gis''^1 ais''^2_3 \bar "|" \newMeasure c'''^3_4 bes'' aes'' ges''^4_1 e''^3_0
    d''^2_3 c'' bes'^3_1 aes'_3 ges'_2 e'^4_1 d' \bar "|"
    \newMeasure
    \break

    % p68 line 4
    \clef treble \key c \major e'4^2_3\sa "G" fis' gis'_1 ais'^1_2\sa "D" c''^2_3 d''_1
    e''^1_2\sa "A" fis'' gis''_4 ais''^4_1 c'''^1_2 d''' \bar "|" \newMeasure e''' d''' c'''
    bes''^4_1\sa "A" aes''_4 ges'' e''^1_2 d''^3_1\sa "D" c''_3\sb "D" bes' aes'^4\sa "G" ges'_4
    \bar "|"
    \newMeasure
    \break

    % p68 line 5
    \clef treble \key c \major aes'4^2_3\sa "G"\sb "G" bes' c''_1\sb "D" d''^1_2\sa "D" e''
    fis''_1\sb "A" gis''^1\sa "A" ais''_3 c'''^3_4 d'''^4_1 e'''^1 fis''' \bar "|" \newMeasure
    gis''' fis''' e''' d'''^4_1\sa "A" c'''_4 bes'' aes''^1 ges''^3\sa "D" e''^2_3\sb "D" d''^1
    c''^4\sa "G" bes'_4\sb "G" \bar "|" \newMeasure \wholeNote aes'1 \bar "||"
    \newMeasure
    \break
  }
}
