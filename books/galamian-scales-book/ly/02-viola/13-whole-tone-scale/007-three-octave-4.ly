\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch13.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p100 line 5
    \clef alto \key c \major b!4^2_1\sa "G"\sb "G" cis' dis'^4_3 f'^1_4\sa "D" g'_1\sb "D" a'
    b'!^1\sa "D" cis''_1 dis''^3_2 \bar "|" \newMeasure \clef treble f''^4_3 g''^1_1\sa "A"\sb "A" a'' b''^1
    cis'''_1 dis'''^3 f'''^1_1 g''' a''' \bar "|"
    \newMeasure
    \break

    % p100 line 6
    \clef treble \key c \major b'''4 a''' g''' f''' ees'''^3_2 des'''
    b''^1_3 a''^2_2 g'' \bar "|" \newMeasure \clef alto f''^4_4\sa "D"\sb "D" ees'' des'' b'^1
    a'^3_2\sa "D" g' f'_4 ees' des' \bar "||"
    \newMeasure
    \break
  }
}
