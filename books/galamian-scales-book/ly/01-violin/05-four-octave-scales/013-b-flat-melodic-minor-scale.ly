\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.extraNatural = ##f
    \override Staff.OttavaBracket.outside-staff-priority = #500
    \clef treble \key bes \minor
    bes4^1_2 c' des' ees' f' g' a' bes'
    \bar "|"
    c'' des'' ees''^1_1 f'' g'' a'' bes'' c'''
    \bar "|"
    des'''^\markup \fontsize #-3 \bold \center-column { \groupFinger "(3" "1" } ees'''^\markup \fontsize #-3 \bold \center-column { "1" \transparent "1" }_1 f'''^1 g'''^\markup \fontsize #-3 \bold \center-column { \groupFinger "3)" \transparent "1" } \ottava #1 a'''^1_1 bes''' c''''^1 des''''_1
    \bar "|"
    ees''''^1 f''''_1 g'''' a'''' bes''''^4_3 aes''''^3_2 ges'''' f''''^3_3
    \bar "|"
    \break

    \clef treble \key bes \minor
    ees'''' des'''' c''''^3_3 bes''' aes''' ges'''^3_4 \ottava #0 f''' ees'''
    \bar "|"
    des'''^3 c'''_3 bes'' aes'' ges'' f'' ees'' des''
    \bar "|"
    c'' bes' aes' ges' f'_2 ees' des' c'^2
    \bar "|"
    \once \override NoteHead.duration-log = #0 bes1
    \bar "||"
  }
}
