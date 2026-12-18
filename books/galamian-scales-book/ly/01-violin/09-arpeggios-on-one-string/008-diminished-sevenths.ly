\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch09-vn-va.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p57 dim line 1
    \clef treble \key c \major
    % G
    \barLabel "G" g4 bes^1_2 des'^3_1 e'^1 g'_1 bes'^1_2 des''^2_1 e''^3_2 \bar "|" \newMeasure
    % G
    g''4^4_3 e'' des'' bes'_2 g'^3_1 e'_3 des'^4 bes_2 \bar "|" \newMeasure
    % A-flat
    aes4 b!^1 d'!_1 f'^1 aes'_1 b'!^1_2 d''!^2_1 f''^3_2 \bar "|" \newMeasure
    \break

    % p57 dim line 2
    \clef treble \key c \major
    % A-flat
    aes''4^4_3 f'' d'' b'_2 aes'^3_1 f'_3 d'^4 b_2 \bar "|" \newMeasure
    % A
    a!4 c'^1 ees'_1 fis'^1 a'_1 c''^1_2 ees''^2_1 fis''^3_2 \bar "|" \newMeasure
    % A
    a''4^4_3 fis'' ees'' c''_2 a'^3_1 fis'_2 ees'^4 c'_2 \bar "|" \newMeasure
    \break

    % p57 dim line 3
    \clef treble \key c \major
    % A-sharp
    ais4_1 cis'^1 e'!_1 g'^1 ais'^2_1 cis''^1_2 e''!^2_1 g''^3_2 \bar "|" \newMeasure
    % A-sharp
    ais''4^4_3 g'' e'' cis''_2 ais'^2_1 g'^1_3 e'^3 cis'_2 \bar "|" \newMeasure
    % end
    \once \override NoteHead.duration-log = #0 d'1 \bar "||"
  }
}
