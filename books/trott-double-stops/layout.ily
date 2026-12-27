% Each page holds whole studies; shorter pages keep the line spacing of the full ones.
\paper {
  ragged-bottom = ##t
}

\header {
  tagline = ##f
}

bookHeading = #(define-scheme-function (name note) (string? markup?) #{
  \markup \column {
    \fill-line { \fontsize #6 \bold #name }
    \vspace #0.4
    \fill-line { \italic #note }
  }
#})
