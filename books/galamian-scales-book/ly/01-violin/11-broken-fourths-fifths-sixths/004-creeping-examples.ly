\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch11-intervals.ily"

% Footnote examples a)-e): source/01-violin.pdf p62-64
hideNote = { \once \hide NoteHead \once \hide Stem \once \override NoteColumn.ignore-collision = ##t }

\score {
  \new Staff \with \intervalExample \absolute {
    \cadenzaOn
    \clef treble
    \textMark "a)" e'4^1 a'^4 f'^1 b'^4 \bar "||"
    \textMark "b)"
    << { \voiceOne e'4^1 a'^4 f'^1 b'^4 }
       \new Voice { \voiceTwo \hideNote e'4( \ghost e'8[_1)\glissando \ghost f'8]_1( \hideNote f'4) s4 } >>
    \bar "||"
    \textMark "c)"
    << { \voiceOne b'4^1\extUp e''^3 c''^1\extUp f''^3 }
       \new Voice { \voiceTwo \hideNote b'4( \ghost b'8[_1)\glissando \ghost c''8]_1( \hideNote c''4) s4 } >>
    \bar "||"
    \textMark "d)"
    << { \voiceOne g''4^4 d''^1 f''^4 c''^1 }
       \new Voice { \voiceTwo s4 \hideNote d''4( \ghost d''8[)\glissando \ghost c''8]_1( \hideNote c''4) } >>
    \bar "||"
    \textMark "e)"
    << { \voiceOne d''4^1 g''^4 c''^1 f''^4 }
       \new Voice { \voiceTwo \hideNote d''4( \ghost d''8[)\glissando \ghost c''8]( \hideNote c''4) s4 } >>
    \bar "|."

  }
  \layout { \context { \Score \override SpacingSpanner.uniform-stretching = ##f } }
}
