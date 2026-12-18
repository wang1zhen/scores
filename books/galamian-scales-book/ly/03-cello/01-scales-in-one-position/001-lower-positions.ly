\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % line 1
    \clef bass \key c \major d,4^\thumbSign_\markup \cue "C-string" e,^1 f,^2 g,^3
    a,^\thumbSign_\markup \cue "G-string" b,^1 c^2 d^3 \bar "|" e^\thumbSign_\markup \cue "D-string"
    f^1 g^2 a^3 b^\thumbSign_\markup \cue "A-string" c'^1 d'^2 e'^3 \bar "|" d' e' d' c' b a g f
    \bar "|" e d c b, a, g, f, e, \bar "||"
    \break

    % line 2
    \clef bass \key c \major e,4^\thumbSign f, g, a, b,^\thumbSign c d e \bar "|" f^\thumbSign g a b
    c'^\thumbSign d' e' f' \bar "|" e' f' e' d' c' b a g \bar "|" f e d c b, a, g, f, \bar "||"
    \break

    % line 3
    \clef bass \key c \major f,4^\thumbSign g, a, b, c^\thumbSign d e f \bar "|" g^\thumbSign a b c'
    d'^\thumbSign e' f' g' \bar "|" f' g' f' e' d' c' b a \bar "|" g f e d c b, a, g, \bar "||"
    \break

    % line 4
    \clef bass \key c \major g,4^\thumbSign a, b, c d^\thumbSign e f g \bar "|" a^\thumbSign b c' d'
    \clef tenor e'^\thumbSign f' g' a' \bar "|" g' a' g' f' e' d' c' b \clef bass \bar "|" a g f e d
    c b, a, \bar "||"
    \break

    % line 5
    \clef bass \key c \major a,4^\thumbSign b, c d e^\thumbSign f g a \clef tenor \bar "|"
    b^\thumbSign c' d' e' f'^\thumbSign g' a' b' \bar "|" a' b' a' g' f' e' d' c' \clef bass
    \bar "|" b a g f e d c b, \bar "||"
    \break

    % line 6
    \clef bass \key c \major b,4^\thumbSign c d e f^\thumbSign g a b \clef tenor \bar "|"
    c'^\thumbSign d' e' f' g'^\thumbSign a' b' c'' \bar "|" b' c'' b' a' g' f' e' d' \clef bass
    \bar "|" c' b a g f e d c \bar "||"
    \break

    % line 7
    \clef bass \key c \major c4^\thumbSign d e f g^\thumbSign a b c' \clef tenor \bar "|"
    d'^\thumbSign e' f' g' a'^\thumbSign b' c'' d'' \bar "|" c'' d'' c'' b' a' g' f' e' \clef bass
    \bar "|" d' c' b a g f e d \bar "||"
    \break
  }
}
