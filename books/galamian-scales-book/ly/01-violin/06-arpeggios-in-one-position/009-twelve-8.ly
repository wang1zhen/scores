\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch06-vn-arpeggios.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % Every line restates its key; only real key changes show at a line end.
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % p31 line 1
    \clef treble \key g \major
    % G relative minor six
    g'4^2_1 b'^\markup \fontsize #-3 \bold \center-column { "(4)" "1" } e''!^3 g'' b'' e'''!
    g''' e''' b'' g'' e'' b'^\markup \fontsize #-3 \bold \center-column { "(4)" "1" } \bar "|"
    \newMeasure
    % G dominant seventh
    g'4^2_1 b'^1 f''^4_2 g''^1_4 b'' f'''^2_1 g'''^4_3 f''' b'' g'' f''_2 b'^1_3 \bar "|"
    \newMeasure
    \break

    % p31 line 2
    \clef treble \key g \major
    % G subdominant six-four
    g'4^2_1 c'' e'' g'' c''' e''' g''' e''' c''' g'' e'' c'' \bar "|" \newMeasure
    % G minor subdominant six-four
    g'4^2_1 c'' ees'' g'' c''' ees''' g''' ees''' c''' g'' ees'' c'' \bar "|" \newMeasure
    \break

    % p31 line 3
    \clef treble \key g \major
    % G suspended fourth
    g'4^2_1 c'' d'' g'' c''' d''' g''' d''' c''' g'' d'' c'' \bar "|" \newMeasure
    % G major
    g'4^2_1 b' d'' g'' b'' d''' g''' d''' b'' g'' d'' b'
    \bar "|" \newMeasure <c' g' e'' c'''>4 \bar "||"
  }
}
