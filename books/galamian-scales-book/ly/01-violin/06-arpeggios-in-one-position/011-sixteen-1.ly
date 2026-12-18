\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch06-vn-arpeggios.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % Every line restates its key; only real key changes show at a line end.
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % p31 line 4
    \clef treble \key g \major
    % G added second
    g4 a b d'^0 g' a'^0 b' d'' g'' d'' b' a' g' d' b a \bar "|" \newMeasure
    % G dominant seventh
    g4 b d'^0 f' g' b' d'' f'' g'' f'' d'' b' g' f' d' b \bar "|" \newMeasure
    \break

    % p31 line 5
    \clef treble \key g \major
    % diminished seventh of G
    g4 bes cis'^4 e' g' bes' cis'' e'' g'' e'' cis'' bes' g' e' cis'^4 bes \bar "||"
    \newMeasure \once \set Staff.explicitKeySignatureVisibility = #all-visible \key aes \major
    % dominant seventh of A-flat
    g4 bes des' ees' g' bes' des'' ees'' g'' ees'' des'' bes' g' ees' des' bes \bar "|"
    \newMeasure
    \break

    % p31 line 6
    \clef treble \key aes \major
    % A-flat added second
    aes4 bes c' ees' aes' bes' c'' ees'' aes'' ees'' c'' bes' aes' ees' c' bes \bar "|"
    \newMeasure
    % A-flat dominant seventh
    aes4 c' ees' ges' aes' c'' ees'' ges'' aes'' ges'' ees'' c'' aes' ges' ees' c' \bar "|"
    \newMeasure
    \break

    % p31 line 7
    \clef treble \key aes \major
    % diminished seventh of A-flat
    aes4 b d' f' aes' b' d'' f'' aes'' f'' d'' b' aes' f' d' b \bar "||" \newMeasure
    \once \set Staff.explicitKeySignatureVisibility = #all-visible \key a \major
    % dominant seventh of A
    gis4 b^2 d'^0 e' gis' b' d'' e'' gis'' e'' d'' b' gis' e' d' b \bar "|" \newMeasure
  }
}
