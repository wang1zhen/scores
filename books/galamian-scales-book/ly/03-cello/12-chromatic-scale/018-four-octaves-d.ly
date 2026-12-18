\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 12, source PDF p56: chromatic scale from D
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 12/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % p56 line 1
    \clef bass \key c \major
    d,4^\markup \fontsize #-3 \bold \center-column { \groupFinger "(1" "2" }
    dis,^\markup \fontsize #-3 \bold \center-column { \groupFinger "2)" "3" } e,^1 f,^2 fis,^3
    g,^0 gis,^1 a,^2 ais,^3 b,^1 c^2 cis^3 \bar "|" d^0 dis^1 e^2 f^3 fis^1 g^2 gis^3 a^0 ais^1
    b^2 c'^3 cis'^1 \bar "|"
    \break

    % p56 line 2
    \clef treble \key c \major d'4^2 dis'^3 e'^1 f'^2 fis'^3 g'^1 gis'^2 a'^3 ais'^1 b'^2 c''^3
    cis''^1 \bar "|" d''^2 dis''^3 e''^1 f''^2 fis''^3 g''^1 gis''^2 a''^3 ais''^1 b''^2 c'''^3
    cis'''^1 \bar "|"
    \break

    % p56 line 3
    \clef treble \key c \major d'''4^2 des'''^1 c'''^3 b''^2 bes''^1 a''^3 aes''^2 g''^1
    ges''^3 f''^2 e''^1 ees''^3 \bar "|" d''^2 des''^1 c''^3 b'^2 bes'^1 a'^3 aes'^2 g'^1
    ges'^3 f'^2 e'^1 ees'^3 \bar "|"
    \break

    % p56 line 4
    \clef bass \key c \major d'4^2 des'^1 c'^3 b^2 bes^1 a^0 aes^3 g^2 ges^1 f^3 e^2 ees^1
    \bar "|" d^0 des^3 c^2 b,^1 bes,^3 a,^2 aes,^1 g,^0 ges,^3 f,^2 e,^1
    ees,^\markup \fontsize #-3 \bold \center-column { "(2)" "3" } \bar "||"
    \break
  }
}
