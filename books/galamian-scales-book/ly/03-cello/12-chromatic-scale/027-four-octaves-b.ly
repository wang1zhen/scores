\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 12, source PDF p60: chromatic scale from B (Three Octave)
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 12/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % p60 line 1
    \clef bass \key c \major b,4^1 c^2 cis^3 d^0 dis^1 e^2 f^3 fis^1 g^2 gis^3 a^0 ais^1
    \bar "|" \clef treble b^2 c'^3 cis'^1 d'^2 dis'^3 e'^1 f'^2 fis'^3 g'^1 gis'^2 a'^3 ais'^1
    \bar "|"
    \break

    % p60 line 2
    \clef treble \key c \major b'4^2 c''^3 cis''^1 d''^2 dis''^3 e''^1 f''^2 fis''^3 g''^1
    gis''^2 a''^3 ais''^1 \bar "|" b''^2 bes''^1 a''^3 aes''^2 g''^1 ges''^3 f''^2 e''^1
    ees''^3 d''^2 des''^1 c''^3 \bar "|"
    \break

    % p60 line 3
    \clef treble \key c \major b'4^2 bes'^1 a'^3 aes'^2 g'^1 ges'^3 f'^2 e'^1 ees'^3 d'^2
    des'^1 c'^3 \bar "|" \clef bass b^2 bes^1 a^0 aes^3 g^2 ges^1 f^3 e^2 ees^1 d^0 des^3 c^2
    \bar "||" \once \override NoteHead.duration-log = #0 b,1^1 \bar "||"
    \break
  }
}
