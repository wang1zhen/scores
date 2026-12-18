\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch06-vn-arpeggios.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % Every line restates its key; only real key changes show at a line end.
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % p24 line 1
    \clef treble \key c \major
    % G minor
    g4 bes^2_1 d'^0_3 g' bes' d'' g'' d'' bes' g' d'^0_3 bes \bar "|" \newMeasure
    % G flat submediant six
    g4 bes^2_1 ees' g' bes' ees'' g'' ees'' bes' g' ees' bes \bar "|" \newMeasure
    % G augmented
    g4 b!^2_1 ees'^1_4 g' b'!_4 ees''^4_3 g'' ees'' b' g' ees' b \bar "|" \newMeasure
    \break

    % p24 line 2
    \clef treble \key c \major
    % G relative minor six
    g4 b^2_1 e'! g' b' e''! g'' e'' b' g' e' b \bar "|" \newMeasure
    % G dominant seventh
    g4 b^2_1\extOpen f'^1_4 g'^3_2 b'_4 f''^4_3 g''^2_1 f''^4_3 b'^1_4 g'^3_2 f'^1_4 b^2_1
    \bar "|" \newMeasure
    \break

    % p24 line 3
    \clef treble \key c \major
    % G subdominant six-four
    g4 c'^3_2 e' g' c'' e''^0 g'' e'' c'' g' e' c' \bar "|" \newMeasure
    % G minor subdominant six-four
    g4 c'^3_2 ees' g' c'' ees'' g'' ees'' c'' g' ees' c' \bar "|" \newMeasure
    \break

    % p24 line 4
    \clef treble \key c \major
    % G suspended fourth
    g4 c'^3_2 d'^0 g' c'' d'' g'' d'' c'' g' d' c' \bar "|" \newMeasure
    % G major
    g4 b^2_1 d' g' b' d'' g'' d'' b' g' d' b \bar "||" \newMeasure
    \once \set Staff.explicitKeySignatureVisibility = #all-visible \key aes \major
    \break

    % p24 line 5
    \clef treble \key aes \major
    % diminished triad of A-flat
    g4 bes^2_1 des' g' bes' des'' g'' des'' bes' g' des' bes \bar "|" \newMeasure
    % A-flat minor
    aes4^1_1\extBeforeStar ces'^3_2 ees'_4 aes' ces'' ees'' aes'' ees'' ces'' aes' ees'_4
    ces'_2\extAfter \bar "|" \newMeasure
    \break

    % p24 line 6
    \clef treble \key aes \major
    % A-flat flat submediant six
    aes4_1 ces'^3_2 fes'_1 aes' ces''_1 fes''^0_4 aes''^3_2 fes''^0 ces''^2 aes'_3 fes' ces'
    \bar "|" \newMeasure
    % A-flat augmented
    aes4\extBefore c'^3_2 fes'^1_4 aes'^4_3 c'' fes''^0_0 aes''_2 fes'' c'' aes'_3 fes'^1_4
    c'^3_2\extAfter \bar "|" \newMeasure
    \break

    % p24 line 7
    \clef treble \key aes \major
    % A-flat relative minor six
    aes4_1 c'^3_2 f'!^2_1 aes'_3 c'' f''! aes'' f'' c'' aes' f' c' \bar "|" \newMeasure
    % A-flat dominant seventh
    aes4 c'^3_3 ges'^2_2 aes'^4_3 c''_1 ges''^1_4 aes''^3_2 ges''^1_4 c''^2_1 aes'_3 ges'^2_2
    c'^3_3 \bar "|" \newMeasure
  }
}
