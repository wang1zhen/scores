\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 12, source PDF p79: chromatic scale in one position from C4
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 12/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % p79 line 7
    \clef treble \key c \major c'4^\thumbSign_\thumbSign cis'^1_1 d'^1_2 dis'^2_3 e'^2_1 f'^3_2
    fis'^3_3 g'^\thumbSign_\thumbSign gis'^1_1 a'^1_2 ais'^2_3 b'^2_1 \bar "|" c''^3_2
    cis''^3_3 d''^\thumbSign_\thumbSign dis''^1_1 e''^1_2 f''^2_3 fis''^2_1 g''^3_2 gis''^3_3
    a''^\thumbSign_\thumbSign ais''^1_1 b''^2_2 \bar "|"
    \break

    % p79 line 8
    \clef treble \key c \major c'''4^3_3 b''^2_2 bes''^1_1 a''^\thumbSign_\thumbSign aes''^3_3
    g''^3_2 ges''^2_1 f''^2_3 e''^1_2 ees''^1_1 d''^\thumbSign_\thumbSign des''^3_3 \bar "|"
    c''^3_2 b'^2_1 bes'^2_3 a'^1_2 aes'^1_1 g'^\thumbSign_\thumbSign ges'^3_3 f'^3_2 e'^2_1
    ees'^2_3 d'^1_2 des'^\thumbSign_1 \bar "||" \once \override NoteHead.duration-log = #0 c'1
    \bar "||"
    \break
  }
}
