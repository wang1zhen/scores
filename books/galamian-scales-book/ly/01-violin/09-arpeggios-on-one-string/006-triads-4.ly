\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch09-vn-va.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p57 line 1
    \clef treble \key c \major
    % F-sharp diminished
    a4 c'!_2 fis'^1_1 a'_2 c''!^1_3 fis''^3_2 a''^4_3 fis'' c''_3 a'^3_2 fis'_1 c'^3_2 \bar "|" \newMeasure
    % F-sharp augmented
    ais4^1_1 d'^3_1 fis'^1 ais'_1 d''^1_2 fis''^2_3 ais''^3_4 fis'' d'' ais'^3 fis'_3 d'^3 \bar "|" \newMeasure
    \break

    % p57 line 2
    \clef treble \key c \major
    % G major closing
    g4 b_1 d'^1 g'_1 b'^1_2 d''_3 g''_4 d'' b' g'^4 d'_3 b^2 \bar "|" \newMeasure
    % end
    \once \override NoteHead.duration-log = #0 g1 \bar "||"
  }
}
