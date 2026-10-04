\version "2.24.4"

% Shared engraving settings for the Galamian Chapter 3 reconstruction.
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
