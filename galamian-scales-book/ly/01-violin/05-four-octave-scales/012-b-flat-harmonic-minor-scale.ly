\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.extraNatural = ##f
    \override Staff.OttavaBracket.outside-staff-priority = #500
    \clef treble \key bes \minor
    bes4^1_2 c' des'^1 ees' f' ges' a' bes'
    \bar "|"
    c'' des'' ees''_1 f'' ges'' a'' bes'' c'''
    \bar "|"
    des'''^1 ees'''_1 f''' ges'''^1 \ottava #1 a'''_1 bes'''^1 c'''' des''''^1_1
    \bar "|"
    ees'''' f''''^\markup \fontsize #-3 \bold \center-column { \groupFinger "(1)" "3" } ges''''^2_2 a'''' bes''''^3_3 a''''^3_3 ges'''' f''''^3_3
    \bar "|"
    \break

    \clef treble \key bes \minor
    ees'''' des'''' c''''^3_3 bes''' a''' ges'''^3_3 \ottava #0 f''' ees'''
    \bar "|"
    des'''^4_4 c''' bes'' a'' ges'' f'' ees'' des''
    \bar "|"
    c''_2 bes' a' ges' f' ees' des' c'^2
    \bar "||"
  }
}
