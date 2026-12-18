\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.extraNatural = ##f
    \override Staff.OttavaBracket.outside-staff-priority = #500
    \clef alto \key c \major
    c4 d e f g a b c'_1
    \bar "|"
    d'^0_2 e' f' g'_1 a'^0 b' c'' d''
    \bar "|"
    \clef treble e''^1 f'' g''^1_1 a'' b''^1 c'''_1 d'''^1 e'''
    \bar "|"
    f'''^1_1 g''' a''' b''' c''''^4_4 b'''^4_4 a''' g'''
    \bar "|"
    \break

    \clef treble \key c \major
    f''' e'''^3_3 d''' c''' b''^3_3 a'' g'' f''_3
    \bar "|"
    \clef alto e'' d'' c'' b'^3 a' g' f' e'
    \bar "|"
    d' c' b^2_2 a g f e d
    \bar "||"
  }
}
