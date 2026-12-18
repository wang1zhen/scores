\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch06-vn-arpeggios.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % Every line restates its key; only real key changes show at a line end.
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % p26 line 1
    \clef treble \key bes \major
    % B-flat relative minor six
    bes4^2_1 d'^0_3 g'! bes' d'' g'' bes'' g'' d'' bes' g' d' \bar "|" \newMeasure
    % B-flat dominant seventh
    bes4^2_1 d'^0_3 aes'^4_2 bes'_4 d''_2 aes''^2_1 bes''^4_3 aes''^2_1 d''^3_2 bes'_4 aes'_2
    d'^0_3 \bar "|" \newMeasure
    \break

    % p26 line 2
    \clef treble \key bes \major
    % B-flat subdominant six-four
    bes4^2_1 ees' g' bes' ees'' g'' bes'' g'' ees'' bes' g' ees' \bar "|" \newMeasure
    % B-flat minor subdominant six-four
    bes4^2_1 ees' ges' bes' ees'' ges'' bes'' ges'' ees'' bes' ges' ees' \bar "|" \newMeasure
    \break

    % p26 line 3
    \clef treble \key bes \major
    % B-flat suspended fourth
    bes4^2_1 ees' f' bes' ees'' f'' bes'' f'' ees'' bes' f' ees' \bar "|" \newMeasure
    % B-flat major
    bes4^2_1 d' f' bes' d'' f'' bes'' f'' d'' bes' f' d' \bar "||" \newMeasure
    \once \set Staff.explicitKeySignatureVisibility = #all-visible \key b \major
    \break

    % p26 line 4
    \clef treble \key b \major
    % diminished triad of B
    ais4^2_1 cis'^4 e'^1 ais'^4 cis'' e''^0 ais'' e'' cis'' ais'^4 e' cis' \bar "|" \newMeasure
    % B minor
    b4^2_1 d'^4 fis' b' d'' fis'' b'' fis'' d'' b' fis' d' \bar "|" \newMeasure
    \break

    % p26 line 5
    \clef treble \key b \major
    % B flat submediant six
    b4^2_1 d'^4 g' b' d'' g'' b'' g'' d'' b' g' d' \bar "|" \newMeasure
    % B augmented
    b4^2_1 dis'!^1_4 g'_2 b' dis''!^4_2 g''^2_1 b'' g'' dis''^4_2 b' g'^3_2 dis'^1_4 \bar "|"
    \newMeasure
    \break

    % p26 line 6
    \clef treble \key b \major
    % B relative minor six
    b4^2_1 dis'^1 gis'!^3 b' dis'' gis''! b'' gis'' dis'' b' gis' dis'^1 \bar "|" \newMeasure
    % B dominant seventh
    b4^2_1 dis'^1_3 a'^0_2 b'^1_4 dis'' a''^2_1 b''^4_3 a''^1 dis''_2 b'_4 a'^0_2 dis'_3
    \bar "|" \newMeasure
    \break

    % p26 line 7
    \clef treble \key b \major
    % B subdominant six-four
    b4^2_1 e' gis' b' e'' gis'' b'' gis'' e'' b' gis' e' \bar "|" \newMeasure
    % B minor subdominant six-four
    b4^2_1 e' g' b' e'' g'' b'' g'' e'' b' g' e' \bar "|" \newMeasure
    \break

    % p26 line 8
    \clef treble \key b \major
    % B suspended fourth
    b4^2_1 e'^1 fis' b' e''^4 fis'' b'' fis'' e''^0 b' fis' e' \bar "|" \newMeasure
    % B major
    b4^2_1 dis'^4 fis' b' dis'' fis'' b'' fis'' dis'' b' fis' dis' \bar "||" \newMeasure
    \once \set Staff.explicitKeySignatureVisibility = #all-visible \key c \major
    \break

    % p26 line 9
    \clef treble \key c \major
    % diminished triad of C
    b4^2_1 d' f' b' d'' f'' b'' f'' d'' b' f' d'^0 \bar "|" \newMeasure
    % C minor
    c'4^2_1 ees' g' c'' ees'' g'' c''' g'' ees'' c'' g' ees' \bar "|" \newMeasure
  }
}
