\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch06-vn-arpeggios.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % Every line restates its key; only real key changes show at a line end.
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % p27 line 1
    \clef treble \key c \major
    % C flat submediant six
    c'4^2_1 ees' aes' c'' ees'' aes'' c''' aes'' ees'' c'' aes' ees' \bar "|" \newMeasure
    % C augmented
    c'4^2_1 e'!^1_4 aes'^3_2 c''^1 e''!^4_2 aes''^2_1 c'''_3 aes'' e''^4_2 c''^1 aes'^3 e'^1_4
    \bar "|" \newMeasure
    \break

    % p27 line 2
    \clef treble \key c \major
    % C relative minor six
    c'4^2_1 e'^4_3 a'! c'' e'' a'' c''' a'' e'' c'' a' e' \bar "|" \newMeasure
    % C dominant seventh
    c'4^2_1 e'^1_3 bes'^4_2 c''_4 e'' bes''^2_1 c'''^4_3 bes'' e''^3_2 c'' bes'^4_2 e'^1_3
    \bar "|" \newMeasure
    \break

    % p27 line 3
    \clef treble \key c \major
    % C subdominant six-four
    c'4^2_1 f'^1_4 a' c'' f'' a'' c''' a'' f'' c'' a' f' \bar "|" \newMeasure
    % C minor subdominant six-four
    c'4^2_1 f' aes' c'' f'' aes'' c''' aes'' f'' c'' aes' f' \bar "|" \newMeasure
    \break

    % p27 line 4
    \clef treble \key c \major
    % C suspended fourth
    c'4^2_1 f' g' c'' f'' g'' c''' g'' f'' c'' g' f' \bar "|" \newMeasure
    % C major
    c'4^2_1 e' g' c'' e'' g'' c''' g'' e'' c'' g' e' \bar "||" \newMeasure
    \once \set Staff.explicitKeySignatureVisibility = #all-visible \key cis \major
    \break

    % p27 line 5
    \clef treble \key cis \major
    % diminished triad of C-sharp
    bis4^2_1 dis' fis' bis' dis'' fis'' bis'' fis'' dis'' bis' fis' dis' \bar "|" \newMeasure
    % C-sharp minor
    cis'4^2_1 e' gis' cis'' e'' gis'' cis''' gis'' e'' cis'' gis' e' \bar "|" \newMeasure
    \break

    % p27 line 6
    \clef treble \key cis \major
    % C-sharp flat submediant six
    cis'4^2_1 e' a' cis'' e'' a'' cis''' a'' e'' cis'' a' e' \bar "|" \newMeasure
    % C-sharp augmented
    cis'4^2_1 eis'!^1_4 a'^3_2 cis'' eis''!^4_2 a''^2_1 cis''' a'' eis''^4_2 cis''_4 a'^3
    eis'^1_4 \bar "|" \newMeasure
    \break

    % p27 line 7
    \clef treble \key cis \major
    % C-sharp relative minor six
    cis'4^2_1 eis'^\markup \fontsize #-3 \bold \center-column { \groupFinger "(1" "4" }
    ais'!^\markup \fontsize #-3 \bold \center-column { \groupFinger "3)" \transparent "0" }
    cis'' eis'' ais''! cis''' ais'' eis'' cis'' ais' eis' \bar "|" \newMeasure
    % C-sharp dominant seventh
    cis'4^2_1 eis'^1 b'^4_2 cis''^1_4 eis''_2 b''^2_1 cis'''^4_3 b'' eis''^3_2 cis'' b'^4_2
    eis'^1_3 \bar "|" \newMeasure
    \break

    % p27 line 8
    \clef treble \key cis \major
    % C-sharp subdominant six-four
    cis'4^2_1 fis'^1_4 ais' cis'' fis'' ais'' cis''' ais'' fis'' cis'' ais' fis' \bar "|"
    \newMeasure
    % C-sharp minor subdominant six-four
    cis'4^2_1 fis'^1_4 a' cis'' fis'' a'' cis''' a'' fis'' cis'' a' fis' \bar "|" \newMeasure
    \break

    % p27 line 9
    \clef treble \key cis \major
    % C-sharp suspended fourth
    cis'4^2_1 fis'^1_4 gis' cis'' fis'' gis'' cis''' gis'' fis'' cis'' gis' fis' \bar "|"
    \newMeasure
    % C-sharp major
    cis'4^2_1 eis' gis' cis'' eis'' gis'' cis''' gis'' eis'' cis'' gis' eis' \bar "||"
    \newMeasure \once \set Staff.explicitKeySignatureVisibility = #all-visible \key d \major
  }
}
