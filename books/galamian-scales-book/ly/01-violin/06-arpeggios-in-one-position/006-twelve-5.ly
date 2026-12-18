\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch06-vn-arpeggios.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % Every line restates its key; only real key changes show at a line end.
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % p28 line 1
    \clef treble \key d \major
    % diminished triad of D
    cis'4^2_1 e' g' cis'' e'' g'' cis''' g'' e'' cis'' g' e' \bar "|" \newMeasure
    % D minor
    d'4^2_1 f' a' d'' f'' a'' d''' a'' f'' d'' a' f' \bar "|" \newMeasure
    \break

    % p28 line 2
    \clef treble \key d \major
    % D flat submediant six
    d'4^2_1 f' bes' d'' f'' bes'' d''' bes'' f'' d'' bes' f' \bar "|" \newMeasure
    % D augmented
    d'4^2_1 fis'!^1 bes'^3_2 d'' fis''!^4_2 bes''^2_1 d''' bes'' fis''^4_2 d'' bes' fis'^1
    \bar "|" \newMeasure
    \break

    % p28 line 3
    \clef treble \key d \major
    % D relative minor six
    d'4^2_1 fis'^\markup \fontsize #-3 \bold \center-column { \groupFinger "(1" "4" }
    b'!^\markup \fontsize #-3 \bold \center-column { \groupFinger "3)" \transparent "0" } d''
    fis'' b''! d''' b'' fis'' d'' b' fis' \bar "|" \newMeasure
    % D dominant seventh
    d'4^2_1 fis'^1 c''^4_2 d''_4 fis'' c'''^2_1 d'''^4_3 c''' fis''^3 d'' c''^4_2 fis'^1_3
    \bar "|" \newMeasure
    \break

    % p28 line 4
    \clef treble \key d \major
    % D subdominant six-four
    d'4^2_1 g' b' d'' g'' b'' d''' b'' g'' d'' b' g' \bar "|" \newMeasure
    % D minor subdominant six-four
    d'4^2_1 g' bes' d'' g'' bes'' d''' bes'' g'' d'' bes' g' \bar "|" \newMeasure
    \break

    % p28 line 5
    \clef treble \key d \major
    % D suspended fourth
    d'4^2_1 g' a' d'' g'' a'' d''' a'' g'' d'' a' g' \bar "|" \newMeasure
    % D major
    d'4^2_1 fis' a' d'' fis'' a'' d''' a'' fis'' d'' a' fis' \bar "||" \newMeasure
    \once \set Staff.explicitKeySignatureVisibility = #all-visible \key ees \major
    \break

    % p28 line 6
    \clef treble \key ees \major
    % diminished triad of E-flat
    d'4^2_1 f' aes' d'' f'' aes'' d''' aes'' f'' d'' aes' f' \bar "|" \newMeasure
    % E-flat minor
    ees'4^2_\markup \fontsize #-3 \bold \center-column { "1" "G" } ges' bes' ees'' ges'' bes''
    ees''' bes'' ges'' ees'' bes' ges' \bar "|" \newMeasure
    \break

    % p28 line 7
    \clef treble \key ees \major
    % E-flat flat submediant six
    ees'4^2_1 ges' ces'' ees'' ges'' ces''' ees''' ces''' ges'' ees'' ces'' ges' \bar "|"
    \newMeasure
    % E-flat augmented
    ees'4^2_1 g'!^1_4 ces''^3_2 ees'' g''!^4_2 ces'''^2_1 ees''' ces''' g''^4_2 ees''^1 ces''^3
    g'^1_4 \bar "|" \newMeasure
    \break

    % p28 line 8
    \clef treble \key ees \major
    % E-flat relative minor six
    ees'4^2_1 g'^\markup \fontsize #-3 \bold \center-column { \groupFinger "(1" }
    c''!^\markup \fontsize #-3 \bold \center-column { \groupFinger "3)" } ees'' g'' c'''!
    ees''' c''' g'' ees'' c'' g' \bar "|" \newMeasure
    % E-flat dominant seventh
    ees'4^2_1 g'^1 des''^4_2 ees''^1_4 g'' des'''^2_1 ees'''^4_3 des'''^2 g''^3 ees'' des''^4_2
    g'^1_3 \bar "|" \newMeasure
    \break

    % p28 line 9
    \clef treble \key ees \major
    % E-flat subdominant six-four
    ees'4^2_1 aes' c'' ees'' aes'' c''' ees''' c''' aes'' ees'' c'' aes' \bar "|" \newMeasure
    % E-flat minor subdominant six-four
    ees'4^2_1 aes' ces'' ees'' aes'' ces''' ees''' ces''' aes'' ees'' ces'' aes' \bar "|"
    \newMeasure
  }
}
