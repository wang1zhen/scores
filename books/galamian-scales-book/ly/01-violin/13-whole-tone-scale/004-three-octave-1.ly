\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch13.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p68 line 6
    \clef treble \key c \major a4^2_1 b cis' dis'^1_4 f'_1\sb "D" g' a'^0 b'^2_4 cis''^3_1\sb "A"
    \bar "|" \newMeasure dis''^4_2 f''^1_3\sa "E" g''_4 a''^1_1\sb "E" b'' cis''' dis'''^1_1 f''' g'''
    \bar "|"
    \newMeasure
    \break

    % p68 line 7
    \clef treble \key c \major a'''4 g''' f''' ees''' des'''^3_3 b''^2_2 a'' g''^2_4 f'' \bar "|"
    \newMeasure ees''^4 des''^3_1 b'^2_4 a'^0 g'^3 f' ees'_4 des'^4_3 b^3_2 \bar "||"
    \newMeasure
    \break
  }
}
