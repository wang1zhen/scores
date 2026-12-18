\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 6, source PDF p90: bars 125-129
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 12/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    % line 63
    \clef tenor \key e \major
    e4^1 gis^3 d'^2 e'^\thumbSign gis'^3_2 d''^2_1
    e''^4_3 d''^2_1 gis'^3_2 e'^\thumbSign d'^2 gis^3
    \bar "|"
    e4^1 a^\thumbSign cis'^2 e'^\thumbSign a'^3 cis''^1
    e''^3 cis''^1 a'^3 e'^\thumbSign cis'^2 a^\thumbSign
    \bar "|"
    \break
    % line 64
    \clef tenor \key e \major
    e4^1 a^\thumbSign c'^2 e'^\thumbSign a'^3_4 c''^1_1
    e''^3_4 c''^1_1 a'^3_4 e'^\thumbSign c'^2 a^\thumbSign
    \bar "|"
    e4^1 a^\thumbSign b^1 e'^\thumbSign a'^3 b'^\thumbSign
    e''^3 b'^\thumbSign a'^3 e'^\thumbSign b^1 a^\thumbSign
    \bar "|"
    \break
    % line 65
    \clef tenor \key e \major
    e4^1 gis^3 b^1 e'^\thumbSign gis'^2 b'^\thumbSign
    e''^3 b'^\thumbSign gis'^2 e'^\thumbSign b^1 gis^3
    \bar "||"
    \once \override NoteHead.duration-log = #0
    <a, e cis' a'>4 s4*5
    \bar "|."
  }
}
