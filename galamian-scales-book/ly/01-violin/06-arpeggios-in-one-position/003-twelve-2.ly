\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch06-vn-arpeggios.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % Every line restates its key; only real key changes show at a line end.
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % p25 line 1
    \clef treble \key aes \major
    % A-flat subdominant six-four
    aes4 des'^4_3 f'^2_1 aes' des'' f'' aes'' f'' des'' aes' f' des' \bar "|" \newMeasure
    % A-flat minor subdominant six-four
    aes4\extBefore des'^4_3 fes'^2_1 aes' des'' fes''^0_4 aes''^3 fes''^0 des'' aes' fes'
    des'\extAfter \bar "|" \newMeasure
    \break

    % p25 line 2
    \clef treble \key aes \major
    % A-flat suspended fourth
    aes4 des'^4_3 ees'_4 aes' des'' ees'' aes'' ees'' des'' aes' ees' des' \bar "|" \newMeasure
    % A-flat major
    aes4\extBefore c'^3_2 ees' aes' c'' ees'' aes'' ees'' c'' aes' ees' c' \bar "||"
    \newMeasure \once \set Staff.explicitKeySignatureVisibility = #all-visible \key a \major
    \break

    % p25 line 3
    \clef treble \key a \major
    % diminished triad of A
    gis4 b^2_3 d'^0_0 gis'^4_4 b'_2 d''^3_4 gis''_3 d''_4 b' gis'_4 d' b_3 \bar "|" \newMeasure
    % A minor
    a4^1_2 c'^3_4 e'_2 a'^0_0 c''_3 e''^0_0 a''_4 e''_0 c''_3 a'^0_0 e'_2 c'_4 \bar "|"
    \newMeasure
    \break

    % p25 line 4
    \clef treble \key a \major
    % A flat submediant six
    a4^1_2 c'^3_4 f'_3 a'^0_0 c''_3 f''_\markup \fontsize #-3 \bold \center-column { "2" "E" }
    a''_4 f'' c''_3 a'^0_0 f'_3 c'_4 \bar "|" \newMeasure
    % A augmented
    a4^1_2 cis'!^4_4 f'^2_3 a'^0_0 cis''!^3_3\startGroup f''^1_1 a''^4_4 f'' cis''^3\stopGroup
    a'^0_0 f'^2_3 cis'^4_4 \bar "|" \newMeasure
    \break

    % p25 line 5
    \clef treble \key a \major
    % A relative minor six
    a4^1_2 cis'^3_4 fis'!_3 a'^0_0 cis''_3 fis''!_2 a''_4 fis'' cis''_3 a'_0 fis'_3 cis'_4
    \bar "|" \newMeasure
    % A dominant seventh
    a4_2 cis'^4_4 g'^3_3 a'^0_0 cis''_3 g''^1_2 a''^3_4 g''^1_2 cis''^2_3 a'^0_0 g'_3 cis'^4_4
    \bar "|" \newMeasure
    \break

    % p25 line 6
    \clef treble \key a \major
    % A subdominant six-four
    a4^1_2 d'^4_0 fis'_3 a'^0_0 d''_4 fis''_2 a''_4 fis'' d'' a'^0_0 fis'_3 d'^0_0 \bar "|"
    \newMeasure
    % A minor subdominant six-four
    a4_2 d'^4_0 f'_3 a'^0_0 d''_4 f''_2 a''_4 f'' d'' a'_0 f'_3 d'^0_0 \bar "|" \newMeasure
    \break

    % p25 line 7
    \clef treble \key a \major
    % A suspended fourth
    a4_2 d'^4_0 e'_2 a'^0_0 d''_4 e''_0 a''_4 e''_0 d''_4 a'_0 e'_2 d'^0_0 \bar "|" \newMeasure
    % A major
    a4^1_2 cis'^3_4 e'_2 a'_0 cis''_3 e''_0 a''_4 e'' cis''_3 a' e'_2 cis'_4 \bar "||"
    \newMeasure \once \set Staff.explicitKeySignatureVisibility = #all-visible \key bes \major
    \break

    % p25 line 8
    \clef treble \key bes \major
    % diminished triad of B-flat
    a4_1\extOpen c'^3_2 ees' a'^0_3 c'' ees'' a'' ees'' c'' a' ees' c' \bar "|" \newMeasure
    % B-flat minor
    bes4^2_1 des' f' bes' des'' f'' bes'' f'' des'' bes' f' des' \bar "|" \newMeasure
    \break

    % p25 line 9
    \clef treble \key bes \major
    % B-flat flat submediant six
    bes4^2_1 des' ges' bes' des'' ges'' bes'' ges'' des'' bes' ges' des' \bar "|" \newMeasure
    % B-flat augmented
    bes4^2_1 d'!^0_\markup \fontsize #-3 \bold \center-column { "0" "(4)" } ges'_2 bes'
    d''!^\markup \fontsize #-3 \bold \center-column { "(4)" "3" } ges'' bes'' ges'' d'' bes'
    ges' d' \bar "|" \newMeasure
  }
}
