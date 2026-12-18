\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.extraNatural = ##f
    \override Staff.OttavaBracket.outside-staff-priority = #500
    \clef alto \key ees \minor
    ees4^1_2 f ges aes bes c' d' ees'
    \bar "|"
    f' ges' aes'^1_1 bes' c'' d'' ees'' f''
    \bar "|"
    \clef treble ges''^1 aes''^2_1 bes'' c'''^2 d'''^1_1 ees''' f'''^1 ges'''_1
    \bar "|"
    aes'''^1 bes'''_1 c'''' d'''' ees''''^4_3 des''''^3_2 ces'''' bes'''^3_3
    \bar "|"
    \break

    \clef treble \key ees \minor
    aes''' ges''' f'''^3_3 ees''' des''' ces'''^3_4 bes'' aes''
    \bar "|"
    ges''^3 f''_3 \clef alto ees'' des'' ces'' bes' aes' ges'
    \bar "|"
    f' ees' des' ces' bes_2 aes ges f^2
    \bar "|"
    \once \override NoteHead.duration-log = #0 ees1
    \bar "||"
  }
}
