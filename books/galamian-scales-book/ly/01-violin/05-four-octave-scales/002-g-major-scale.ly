\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.extraNatural = ##f
    \override Staff.OttavaBracket.outside-staff-priority = #500
    \clef treble \key g \major
    g4 a b c' d' e' fis' g'
    \bar "|"
    a'^0_0 b' c'' d''_1 e''^0 fis'' g'' a''
    \bar "|"
    b''^1 c''' d'''^1_1 e''' fis'''^1 \ottava #1 g'''_1 a'''^1 b'''
    \bar "|"
    c''''^1_1 d'''' e'''' fis'''' g''''^4_4 fis''''^4_4 e'''' d''''
    \bar "|"
    \break

    \clef treble \key g \major
    c'''' b'''^3_3 a''' g''' \ottava #0 fis'''^3_3 e''' d''' c'''_3
    \bar "|"
    b'' a'' g'' fis''^3 e'' d'' c'' b'
    \bar "|"
    a' g' fis'^2_2 e' d' c' b a
    \bar "||"
  }
}
