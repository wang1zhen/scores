\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.extraNatural = ##f
    \override Staff.OttavaBracket.outside-staff-priority = #500
    \clef treble \key g \minor
    g4 a bes c' d'^0 e' fis' g'
    \bar "|"
    a'^0 bes' c'' d''_1 e''^0 fis'' g'' a''
    \bar "|"
    bes''^1 c''' d'''^1_1 e''' fis'''^1 \ottava #1 g'''_1 a'''^1 bes'''_1
    \bar "|"
    c''''^1 d''''_1 e'''' fis'''' g''''^4_3 f''''^3_2 ees'''' d''''^3_3
    \bar "|"
    \break

    \clef treble \key g \minor
    c'''' bes''' a'''^3_3 g''' \ottava #0 f''' ees'''^4_4 d''' c'''
    \bar "|"
    bes'' a''^3_3 g'' f'' ees'' d'' c'' bes'
    \bar "|"
    a' g' f' ees' d' c' bes a
    \bar "||"
  }
}
