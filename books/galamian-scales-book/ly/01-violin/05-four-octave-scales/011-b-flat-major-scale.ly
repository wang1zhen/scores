\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.extraNatural = ##f
    \override Staff.OttavaBracket.outside-staff-priority = #500
    \clef treble \key bes \major
    bes4^1_2 c' d' ees' f' g' a' bes'
    \bar "|"
    c'' d'' ees''^1_1 f'' g'' a'' bes'' c'''
    \bar "|"
    d'''^\markup \fontsize #-3 \bold \center-column { \groupFinger "(3" "1" } ees'''^\markup \fontsize #-3 \bold \center-column { "1" \transparent "1" }_1 f'''^1 g'''^\markup \fontsize #-3 \bold \center-column { \groupFinger "3)" \transparent "1" } \ottava #1 a'''^1_1 bes''' c''''^1 d''''_1
    \bar "|"
    ees''''^1 f''''_3 g''''_2 a'''' bes''''^4_3 a''''^4_3 g'''' f''''_3
    \bar "|"
    \break

    \clef treble \key bes \major
    ees''''_2 d''''^3 c''''_3 bes''' a'''^3 g'''_3 \ottava #0 f''' ees'''^4
    \bar "|"
    d'''_4 c''' bes'' a''^2 g'' f'' ees'' d''_3
    \bar "|"
    c'' bes' a' g' f' ees' d' c'
    \bar "||"
  }
}
