\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.extraNatural = ##f
    \override Staff.OttavaBracket.outside-staff-priority = #500
    \clef treble \key a \minor
    a4 b c' d' e' fis' gis' a'
    \bar "|"
    b' c'' d''^1 e''_1 fis'' gis'' a'' b''
    \bar "|"
    c'''^\markup \fontsize #-3 \bold \center-column { \groupFinger "(3" "1" } d'''^\markup \fontsize #-3 \bold \center-column { "1" \transparent "1" } e'''^1_1 fis'''^\markup \fontsize #-3 \bold \center-column { \groupFinger "3)" \transparent "1" } \ottava #1 gis'''^1 a'''_1 b'''^1 c''''
    \bar "|"
    d''''^1_1 e'''' fis'''' gis'''' a''''^4_4 g''''^3_3 f'''' e''''^3_3
    \bar "|"
    \break

    \clef treble \key a \minor
    d'''' c'''' b'''^3_3 a''' \ottava #0 g''' f'''^3_4 e''' d'''
    \bar "|"
    c'''^3 b''_4 a'' g'' f'' e'' d'' c''
    \bar "|"
    b' a' g' f' e' d' c' b^2
    \bar "||"
  }
}
