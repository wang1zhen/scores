% Shared engraving defaults for all preface snippets.
\layout {
  indent = 0\mm
  ragged-right = ##t
  \context {
    \Score
    \omit BarNumber
  }
  \context {
    \Staff
    \override Clef.full-size-change = ##t
  }
}
