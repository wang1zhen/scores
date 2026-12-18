\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch13.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p100 line 1
    \clef alto \key c \major f4^2_1 g a b^1_4 cis'_1\sb "G" dis'^3_2 f'^1_3\sa "D" g'_4
    a'_1\sb "D" \bar "|" \newMeasure b' cis''^1 dis''^2_4 \clef treble f''^1\sb "A" g'' a''
    b''^1_1 cis''' dis'''^3_3 \bar "|"
    \newMeasure
    \break

    % p100 line 2
    \clef treble \key c \major f'''4 ees''' des''' b'' a''^3_3 g'' f''
    \clef alto ees''^2_4\sb "D" des'' \bar "|" \newMeasure b'!^4_2 a'^3_1 g'_4\sb "G" f' ees'^3 des'
    b^1_4\sb "C" a^4_3 g \bar "||"
    \newMeasure
    \break
  }
}
