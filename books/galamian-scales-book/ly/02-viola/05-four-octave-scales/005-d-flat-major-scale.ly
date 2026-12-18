\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.extraNatural = ##f
    \override Staff.OttavaBracket.outside-staff-priority = #500
    \clef alto \key des \major
    des4 ees f ges aes bes c' des'
    \bar "|"
    ees' f' ges'^1 aes'_1 bes' c'' des'' ees''
    \bar "|"
    \clef treble f''^1 ges'' aes''^1_1 bes'' c'''^1 des'''_1 ees'''^1 f'''
    \bar "|"
    ges'''^1_1 aes''' bes''' c'''' des''''^4_4 c''''^4_4 bes''' aes'''
    \bar "|"
    \break

    \clef treble \key des \major
    ges''' f'''^3_3 ees''' des''' c'''^3_3 bes'' aes'' ges''^4_4
    \bar "|"
    \clef alto f'' ees'' des'' c''^2 bes' aes' ges' f'
    \bar "|"
    ees' des' c'_3 bes aes ges f ees
    \bar "||"
  }
}
