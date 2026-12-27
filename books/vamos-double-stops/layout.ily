\version "2.24.4"

\header { tagline = ##f }

% Each block ends with a double bar; the next one opens its repeat on a new line.
\defineBarLine ".|:" #'("||" ".|:" ".|")

\layout {
  \context {
    \Score
    \omit BarNumber
    \override RehearsalMark.self-alignment-X = #LEFT
    \override RehearsalMark.padding = #0.8
  }
}

% Two positions, twelve systems, fill a page.
\paper {
  ragged-bottom = ##t
  system-system-spacing.basic-distance = #11
  system-system-spacing.minimum-distance = #6
  system-system-spacing.padding = #0.6
}

% Extra breaks for the MuseScore scores, which are wider. They mean nothing here.
sheetBreak = {}
sheetPage = {}
