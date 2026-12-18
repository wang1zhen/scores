\version "2.24.4"

\include "ly/shared/fingerings.ily"
% Common engraving settings for stemless exercises.
% The enclosing \lilypondfile call controls the staff size of each snippet.

\paper {
  indent = 0\mm
  short-indent = 0\mm
  ragged-last = ##f
  ragged-bottom = ##t
  print-page-number = ##f
  page-breaking = #ly:one-page-breaking
}

stemlessScales = {
  \fingerPlacement
  % Match native Fingering centering, including notes with accidentals.
  \override TextScript.parent-alignment-X = #CENTER
  \override TextScript.self-alignment-X = #CENTER
  \omit Stem
  \omit Beam
  \omit Flag
  \omit Dots
  \omit TupletBracket
  \omit TupletNumber
  \override NoteHead.duration-log = #2
  \override NoteHead.font-size = #-0.15
  \override Accidental.font-size = #-0.35
  \cadenzaOn
}
