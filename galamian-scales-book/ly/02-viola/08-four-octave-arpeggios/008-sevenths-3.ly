\version "2.24.4"
\include "ly/shared/ch08-vn-va.ily"

\score {
  \new Staff \absolute {
    \chEightSetup

    \clef alto \key d \major
    d4^2_1 f^4 gis^1 b d'^1_0 f' gis'^4_1 b' \bar "|"
    \clef treble d''^1_4 f''_2 gis''^4_1 b''^2_2 d'''^1_3 f'''^2_1 gis'''^1_2 b'''^2_3 \bar "|"
    d''''^3_\markup \fontsize #-3 \bold \center-column { "4" "(3)" } b'''_3 gis'''_2 f'''^2_1 d'''^1_4 b''^\markup \fontsize #-3 \bold \center-column { "A" "3" }_3 gis'' f''^\markup \fontsize #-3 \bold \center-column { "D" "4" }_4 \bar "|"
    \clef alto d'' b'^3 gis' f' d'_0 b^3 gis f^4 \bar "||"
    \break

    \clef alto \key ees \major
    d4^1 f aes bes d'^1_0 f'_1 aes' bes'_1 \bar "|"
    \clef treble d''^1 f'' aes'' bes''_1 d'''^1 f'''^2_1 aes'''^1_2 bes''' \bar "|"
    d''''^3_4 bes'''^2 aes''' f'''^2 d'''^1_4 bes''^4 aes'' f'' \bar "|"
    \clef alto d''^\markup \fontsize #-3 \bold \center-column { "A" "3" } bes'_4 aes' f' d'_0 bes aes f \bar "||"
    \break

    \clef alto \key ees \major
    ees4^1_1 f g bes ees'^1 f' g' bes'_1 \bar "|"
    \clef treble ees''^1 f'' g'' bes''_1 ees'''^1_3 f'''_1 g'''^1 bes'''^2_3 \bar "|"
    ees''''^3_4 bes''' g''' f'''^2 ees'''_3 bes''^4_1 g'' f'' \bar "|"
    \clef alto ees'' bes'_4 g'^2 f' ees' bes g f \bar "||"
    \break

    \clef alto \key ees \major
    ees4^1_1 g bes des' ees'^1 g' bes'_1 des''^2 \bar "|"
    \clef treble ees''^1 g'' bes''_1 des'''^2_2 ees'''^1 g'''^2_1 bes'''^3_2 des''''^4_3 \bar "|"
    ees''''^4_3 des''''^4_3 bes'''^3_2 g'''^2_1 ees'''^1_3 \strLone "A" des''' \strBelowEnd^\markup \fontsize #-3 \bold \center-column { "A" "4" } bes''^3_1 g''_3 \bar "|"
    \clef alto ees''^3 des'' bes' g' ees' des' bes g \bar "||"
    \break

    \clef alto \key ees \major
    ees4^1_2 ges^3_4 a^4_1 c' ees'^\markup \fontsize #-3 \bold \center-column { "G" "1" } ges'^3 a'^4_1 c'' \bar "|"
    \clef treble ees''^1_4 ges''^3_2 a''^4_1 c'''^2_2 ees'''^1_3 ges'''^2_1 a'''^1_2 c''''^2_3 \bar "|"
    ees''''^3_\markup \fontsize #-3 \bold \center-column { "4" "(3)" } c''''^2_3 a'''^1_2 ges'''^2_1 ees'''^1_4 c'''^4_3 a''^3_1 ges''_4 \strLone "A" \bar "|"
    \clef alto ees'' \strBelowEnd^\markup \fontsize #-3 \bold \center-column { "A" "3" }_3 c'' a'_0 ges'_2 ees' c' a ges \bar "||"
    \break

    \clef alto \key e \major
    dis4^1 fis_1 a b dis'^1 fis' a' b'_1 \bar "|"
    \clef treble dis''^1 fis'' a''_\markup \fontsize #-3 \bold "(2)" b''_1 dis'''^1 fis'''^2_1 a'''^1_2 b''' \bar "|"
    dis''''^3_4 b'''^2 a''' fis'''^2 dis'''^1_4 b''^4 a'' fis''_3 \bar "|"
    \clef alto dis''^3 b' a' fis' dis' b a fis \bar "||"
    \break

    \clef alto \key e \major
    e4^1_1 fis gis b e'^1 fis' gis' b'_1 \bar "|"
    \clef treble e''^1 fis'' gis'' b''_1 e'''^1_3 fis'''_1 gis'''^1 b'''^2_3 \bar "|"
    e''''^3_\markup \fontsize #-3 \bold \center-column { "4" \pstack "3" "0" } b'''_\markup \fontsize #-3 \bold \center-column { \transparent "1" \groupFinger "3)" } gis''' fis'''^2 e'''_3 b''^4_1 gis'' fis'' \bar "|"
    \clef alto e'' b'_4 gis'^2 fis' e' b gis fis \bar "|"
    \wholeNote e1 \bar "||"
  }
}
