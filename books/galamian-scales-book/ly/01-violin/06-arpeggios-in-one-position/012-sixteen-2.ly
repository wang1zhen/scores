\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch06-vn-arpeggios.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % Every line restates its key; only real key changes show at a line end.
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % p32 line 1
    \clef treble \key a \major
    % A added second
    a4 b cis' e' a' b' cis'' e'' a'' e'' cis'' b' a' e' cis' b \bar "|" \newMeasure
    % A dominant seventh
    a4 cis' e' g' a' cis'' e'' g'' a'' g'' e'' cis'' a' g' e' cis' \bar "|" \newMeasure
    \break

    % p32 line 2
    \clef treble \key a \major
    % diminished seventh of A
    a4 c' dis'^1 fis' a' c'' dis''^4 fis'' a'' fis'' dis'' c'' a' fis' dis' c' \bar "||"
    \newMeasure \once \set Staff.explicitKeySignatureVisibility = #all-visible \key bes \major
    % dominant seventh of B-flat
    a4^1 c'_2 ees'^1_4 f'_1 a' c'' ees'' f'' a'' f'' ees'' c'' a' f' ees' c' \bar "|"
    \newMeasure
    \break

    % p32 line 3
    \clef treble \key bes \major
    % B-flat added second
    bes4^2_1 c' d' f' bes' c'' d'' f'' bes'' f'' d'' c'' bes' f' d' c' \bar "|" \newMeasure
    % B-flat dominant seventh
    bes4^2_1 d' f' aes' bes' d'' f'' aes'' bes'' aes'' f'' d'' bes' aes' f' d' \bar "|"
    \newMeasure
    \break

    % p32 line 4
    \clef treble \key bes \major
    % diminished seventh of B-flat
    bes4^2_1 des' e'_4 g' bes'_4 des''_1 e''^0_3 g'' bes''_2 g''_1 e'' des''_1 bes'_4 g' e'_4
    des'_3 \bar "||" \newMeasure \once \set Staff.explicitKeySignatureVisibility = #all-visible
    \key b \major
    % dominant seventh of B
    ais4^1 cis'_2 e'_4 fis'_1 ais'^4 cis'' e'' fis'' ais'' fis'' e'' cis'' ais' fis' e'^4 cis'
    \bar "|" \newMeasure
    \break

    % p32 line 5
    \clef treble \key b \major
    % B added second
    b4^2_1 cis' dis' fis' b' cis'' dis'' fis'' b'' fis'' dis'' cis'' b' fis' dis' cis' \bar "|"
    \newMeasure
    % B dominant seventh
    b4^2_1 dis'^4 fis' a'^0 b' dis'' fis'' a'' b'' a'' fis'' dis'' b' a' fis' dis' \bar "|"
    \newMeasure
    \break

    % p32 line 6
    \clef treble \key b \major
    % diminished seventh of B
    b4_1 d'^0_3 eis'^2_4 gis'^4 b'^1 d''_1 eis''^1_3 gis''^2_1 b''_2 gis''_1 eis''_3 d''_1 b'_4
    gis'^4 eis'^2_4 d'^0_3 \bar "||" \newMeasure
    \once \set Staff.explicitKeySignatureVisibility = #all-visible \key c \major
    % dominant seventh of C
    b4^\markup \fontsize #-3 \bold \center-column { "(2)" "1" }_1
    d'^\markup \fontsize #-3 \bold \center-column { "(0)" "3" }_2
    f'^\markup \fontsize #-3 \bold \center-column { "(2)" \transparent "0" }_4 g'_1 b' d'' f''
    g'' b'' g'' f'' d'' b' g' f' d' \bar "|" \newMeasure
    \break

    % p32 line 7
    \clef treble \key c \major
    % C added second
    c'4^2_1 d' e' g' c'' d'' e'' g'' c''' g'' e'' d'' c'' g' e' d' \bar "|" \newMeasure
    % C dominant seventh
    c'4^2_1 e' g' bes' c'' e'' g'' bes'' c''' bes'' g'' e'' c'' bes' g' e' \bar "|" \newMeasure
    \break

    % p32 line 8
    \clef treble \key c \major
    % diminished seventh of C
    c'4^2_1 ees'^4 fis'^1_4 a'^3 c'' ees''_1 fis''_3 a''_1 c'''_2 a'' fis''^4_3 ees''^3_1 c''_4
    a' fis'_4 ees'_3 \bar "||" \newMeasure
    \once \set Staff.explicitKeySignatureVisibility = #all-visible \key des \major
    % dominant seventh of D-flat
    c'4^\markup \fontsize #-3 \bold \center-column { "(2)" "1" }_1
    ees'^\markup \fontsize #-3 \bold \center-column { "(4)" "3" }_2
    ges'^\markup \fontsize #-3 \bold \center-column { "(2)" "1" }_4 aes'_1 c'' ees'' ges''
    aes'' c''' aes'' ges'' ees'' c'' aes' ges' ees' \bar "|" \newMeasure
    \break

    % p32 line 9
    \clef treble \key des \major
    % D-flat added second
    des'4^2_1 ees' f' aes' des'' ees'' f'' aes'' des''' aes'' f'' ees'' des'' aes' f' ees'
    \bar "|" \newMeasure
    % D-flat dominant seventh
    des'4^2_1 f' aes' ces'' des'' f'' aes'' ces''' des''' ces''' aes'' f'' des'' ces'' aes' f'
    \bar "|" \newMeasure
    \break

    % p32 line 10
    \clef treble \key des \major
    % diminished seventh of D-flat
    des'4^2_1 e'^4_3 g'^1_4 bes'_2 des''^1 e''^3_1 g''^4 bes''^2_1 des'''_2 bes''_1 g''^4_3
    e''^3 des''^1_4 bes' g'^1_4 e'^4_3 \bar "||" \newMeasure
    \once \set Staff.explicitKeySignatureVisibility = #all-visible \key d \major
    % dominant seventh of D
    cis'4^\markup \fontsize #-3 \bold \center-column { "(2)" "1" }_1
    e'^\markup \fontsize #-3 \bold \center-column { "(4)" "3" }_2
    g'^\markup \fontsize #-3 \bold \center-column { "(2)" "1" }_4 a'_1 cis'' e'' g'' a'' cis'''
    a'' g'' e'' cis'' a' g' e' \bar "|" \newMeasure
  }
}
