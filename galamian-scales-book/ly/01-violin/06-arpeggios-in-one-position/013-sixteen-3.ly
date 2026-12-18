\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch06-vn-arpeggios.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % Every line restates its key; only real key changes show at a line end.
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % p33 line 1
    \clef treble \key d \major
    % D added second
    d'4^2_1 e' fis' a' d'' e'' fis'' a'' d''' a'' fis'' e'' d'' a' fis' e' \bar "|" \newMeasure
    % D dominant seventh
    d'4^2_1 fis' a' c'' d'' fis'' a'' c''' d''' c''' a'' fis'' d'' c'' a' fis' \bar "|"
    \newMeasure
    \break

    % p33 line 2
    \clef treble \key d \major
    % diminished seventh of D
    d'4^2_1 f' gis'_4 b' d''^1 f''_1 gis''^4_3 b''_1 d'''_2 b''_1 gis''_3 f''_1 d''_4 b' gis'
    f' \bar "||" \newMeasure \once \set Staff.explicitKeySignatureVisibility = #all-visible
    \key ees \major
    % dominant seventh of E-flat
    d'4^\markup \fontsize #-3 \bold \center-column { "(2)" "1" }
    f'^\markup \fontsize #-3 \bold \center-column { "(4)" "3" }_2
    aes'^\markup \fontsize #-3 \bold \center-column { "(2)" \transparent "0" }_4 bes'_1 d'' f''
    aes'' bes'' d''' bes'' aes'' f'' d'' bes' aes' f' \bar "|" \newMeasure
    \break

    % p33 line 3
    \clef treble \key ees \major
    % E-flat added second
    ees'4^2_\markup \fontsize #-3 \bold \center-column { "1" "G" } f' g' bes' ees'' f'' g''
    bes'' ees''' bes'' g'' f'' ees'' bes' g' f' \bar "|" \newMeasure
    % E-flat dominant seventh
    ees'4^2_1 g' bes' des'' ees'' g'' bes'' des''' ees''' des''' bes'' g'' ees'' des'' bes' g'
    \bar "|" \newMeasure
    \break

    % p33 line 4
    \clef treble \key ees \major
    % diminished seventh of E-flat
    ees'4^2_1 ges' a'^1_4 c'' ees''^1 ges''_1 a''^4_3 c'''_1 ees'''_2 c''' a''^4_3 ges''^3_1
    ees''_4 c'' a'^1_4 ges'^4_3 \bar "||" \newMeasure
    \once \set Staff.explicitKeySignatureVisibility = #all-visible \key e \major
    % dominant seventh of E
    dis'4^\markup \fontsize #-3 \bold \center-column { "G" "(2)" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "G" }
    fis'^\markup \fontsize #-3 \bold \center-column { "(4)" "3" }_2
    a'^\markup \fontsize #-3 \bold \center-column { "(2)" "1" }_4 b' dis'' fis'' a'' b'' dis'''
    b'' a'' fis'' dis'' b' a' fis' \bar "|" \newMeasure
    \break

    % p33 line 5
    \clef treble \key e \major
    % E added second
    e'4^2_\markup \fontsize #-3 \bold \center-column { "1" "G" } fis' gis' b' e'' fis'' gis''
    b'' e''' b'' gis'' fis'' e'' b' gis' fis' \bar "|" \newMeasure
    % E dominant seventh
    e'4^2_1 gis' b' d'' e'' gis'' b'' d''' e''' d''' b'' gis'' e'' d'' b' gis' \bar "|"
    \newMeasure
    \break

    % p33 line 6
    \clef treble \key e \major
    % diminished seventh of E
    e'4^2_1 g' ais'^1_4 cis'' e''^1 g''_1 ais''^4_3 cis'''_1 e'''^4_2 cis'''_1 ais''^4_3
    g''^3_1 e''_4 cis'' ais'^1 g'^4 \bar "||" \newMeasure
    \once \set Staff.explicitKeySignatureVisibility = #all-visible \key f \major
    % dominant seventh of F
    e'4^\markup \fontsize #-3 \bold \center-column { "G" "(2)" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "G" }
    g'_2 bes'_4 c''_1 e'' g'' bes'' c''' e''' c''' bes'' g'' e'' c'' bes' g' \bar "|"
    \newMeasure
    \break

    % p33 line 7
    \clef treble \key f \major
    % F added second
    f'4^2_1 g' a' c'' f'' g'' a'' c''' f''' c''' a'' g'' f'' c'' a' g' \bar "|" \newMeasure
    % F dominant seventh
    f'4^2_1 a' c'' ees'' f'' a'' c''' ees''' f''' ees''' c''' a'' f'' ees'' c'' a' \bar "|"
    \newMeasure
    \break

    % p33 line 8
    \clef treble \key f \major
    % diminished seventh of F
    f'4^2_1 aes' b'_4 d'' f'' aes''_1 b''_3 d'''_1 f'''_2 d'''_1 b''_3 aes''_1 f''_4 d'' b'
    aes'_3 \bar "||" \newMeasure \once \set Staff.explicitKeySignatureVisibility = #all-visible
    \key fis \major
    % dominant seventh of F-sharp
    eis'4^\markup \fontsize #-3 \bold \center-column { "G" "(2)" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "G" }
    gis'_2 b'_4 cis''_1 eis'' gis'' b'' cis''' eis''' cis''' b'' gis'' eis'' cis'' b' gis'
    \bar "|" \newMeasure
    \break

    % p33 line 9
    \clef treble \key fis \major
    % F-sharp added second
    fis'4^2_1 gis' ais' cis'' fis'' gis'' ais'' cis''' fis''' cis''' ais'' gis'' fis'' cis''
    ais' gis' \bar "|" \newMeasure
    % F-sharp dominant seventh
    fis'4^2_1 ais' cis'' e'' fis'' ais'' cis''' e''' fis''' e''' cis''' ais'' fis'' e'' cis''
    ais' \bar "|" \newMeasure
    \break

    % p33 line 10
    \clef treble \key fis \major
    % diminished seventh of F-sharp
    fis'4^2_1 a' bis' dis'' fis'' a'' bis''^1_3 dis'''^2_1 fis'''_2 dis''' bis''^1_3 a''^3_1
    fis''_4 dis'' bis' a' \bar "|" \newMeasure
    % F-sharp major seventh
    fis'4^2_1 ais'! cis'' eis'' fis'' ais'' cis''' eis''' fis''' eis''' cis''' ais'' fis''
    eis'' cis'' ais'
    \bar "|" \newMeasure \once \override NoteHead.duration-log = #0 fis'1 \bar "||"
  }
}
