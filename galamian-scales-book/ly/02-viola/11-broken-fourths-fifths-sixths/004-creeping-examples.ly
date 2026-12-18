\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch11-intervals.ily"

% Footnote examples a)-e): source/02-viola.pdf p87-89
hideNote = { \once \hide NoteHead \once \hide Stem \once \override NoteColumn.ignore-collision = ##t }

\score {
  \new Staff \with \intervalExample \absolute {
    \cadenzaOn
    \clef alto
    \textMark "a)" a4^1 d'^4 b^1 e'^4 \bar "||"
    \textMark "b)"
    << { \voiceOne a4^1 d'^4 b^1 e'^4 }
       \new Voice { \voiceTwo \hideNote a4( \ghost a8[_1)\glissando \ghost b8]_1( \hideNote b4) s4 } >>
    \bar "||"
    \textMark "c)"
    << { \voiceOne e'4^1\extUp a'^3 f'^1\extUp b'^3 }
       \new Voice { \voiceTwo \hideNote e'4( \ghost e'8[_1)\glissando \ghost f'8]_1( \hideNote f'4) s4 } >>
    \bar "||"
    \textMark "d)"
    << { \voiceOne c''4^4 g'^1 b'^4 f'^1 }
       \new Voice { \voiceTwo s4 \hideNote g'4( \ghost g'8[)\glissando \ghost f'8]_1( \hideNote f'4) } >>
    \bar "||"
    \textMark "e)"
    << { \voiceOne g'4^1 c''^4 f'^1 b'^4 }
       \new Voice { \voiceTwo \hideNote g'4( \ghost g'8[)\glissando \ghost f'8]( \hideNote f'4) s4 } >>
    \bar "|."

  }
  \layout { \context { \Score \override SpacingSpanner.uniform-stretching = ##f } }
}
