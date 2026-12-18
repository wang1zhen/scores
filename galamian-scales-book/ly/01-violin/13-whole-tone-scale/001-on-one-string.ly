\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch13.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p67 line 1 (the bracket is unlabelled in the source)
    \clef treble \key c \major \positionMark "G" a4^1 g a b cis'^1_1 dis'^2_2 f'^1_3 g'_1 a'
    b'^1\startGroup cis''_1 dis''^3 \bar "|" \newMeasure f''_3 ees'' des'' b'_3\stopGroup a'^3 g'
    f'_3 ees'^4 des'^3 b^2_2 a g \bar "|"
    \newMeasure
    \break

    % p67 line 2
    \clef treble \key c \major ais4^2_2 gis ais c'!^1_3 d'_1 e'! fis'^1 gis'_1 ais' c''!^1_3 d''_1
    e''! \bar "|" \newMeasure fis'' e'' d'' c''_3 bes'^3 aes' ges'_3 e'^3_2 d' c'_3 bes^2 aes
    \bar "|"
    \newMeasure
    \break

    % p67 line 3
    \clef treble \key c \major b!4^2_2 a! b cis'^1 dis'_1 f'!^3_2 g'^1 a'!_1 b'! cis''^1 dis''_1
    f''^3_2 \bar "|" \newMeasure g'' f'' ees'' des''_3 b'^3_2 a' g'_3 f'^3 ees' des'_3 b^2 a
    \bar "|" \newMeasure \wholeNote g1 \bar "||"
    \newMeasure
    \break
  }
}
