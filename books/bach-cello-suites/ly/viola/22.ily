\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。第 10 页

"viola-22" = \absolute {
  \clef alto \key d \minor \numericTimeSignature \time 4/4 \partial 16
  \voiceOne
  \oneVoice a'16^0\upbow\f | % 0
  \voiceOne <f' a'>8 bes'16(\upbow a') \oneVoice g'( f') e'(\upbow d') d'(^2\> cis' d' e') a8\tenuto\upbow\! bes16\staccato\mf g\staccato | % 1
  f16( a d') f e8\staccato cis'\staccato \voiceOne d'8. e'16\upbow\< \oneVoice f' g' a' bes'\! | % 2
  \voiceOne <fis' c''!>8 \slurDown d''16( ees'') \slurNeutral \oneVoice d''( c'') bes'( a') c''(^4\> bes') a'( g') d''8.^4\! f'!16^2\upbow\mp | % 3
  e'16( g' bes' d'') c''( bes') a'( g') bes'(^4\> a') g'( f')\! <f' a'>8. <f' a'>16\upbow_\markup \italic "cresc." | % 4
  b'16 f'( e' d') e' cis''( d'' cis'') <d' d''^2>8.(\mf e''16)\tenuto f''( e'' d'' e'') | % 5
  d''16(^3_\markup \italic "dim." c'' b' c'') b'( a' gis' a') gis'8(\> fis'16 e')\! e''(\p c'' a'^4 g'!) | % 6
  <f'! e''>16 a'(^4 f' d') \hold "3" <b d'>16\startTextSpan f'(^2 d' b)\stopTextSpan gis( b^2 e' gis' b') d'' c'' b' | % 7
  c''16( a' f' e') d'( f' e' d') gis'8.^1^\trillParen a'16\upbow b'( d'')\flageolet e'^1 d' | % 8
  c'16( e' a' d'') \voiceOne b'8.(^\trillParen a'16)\upbow_\markup \italic "cresc." \voiceTwo dis'8~ dis'32 e' fis'( gis' \oneVoice a' b' c''^2 d''! c'' b'^1 c'' a') | % 9
  d'!16\tenuto gis'(^1_\fing "(2)" a' b' a' gis') fis'^2 e' <c' e' a'>8\f f'!16( e') d'(^4 c') b( a) | % 10
  <gis d' b'>8 e'16(^1 f') e'( d') c'( b) <a e' d''> b'! c'' a'\upbow e'8\staccato gis'\staccato | % 11
  \barLength 15/16 a8.\tenuto cis'16\upbow e' g'!\> f' e' f' a'^0 d''^1\! gis'^2 a'8.^2 \bar ":|.|:" % 12
  \continueBar \partial 16 e'16^1\upbow\f | % 13
  \barLength 4/4 \voiceOne e'8. f'16\upbow \oneVoice g'( e') f'(^2_\fing "(1)"\upbow a') cis'(^1_\markup \italic "dim." d' e') bes^2\upbow a8.\trill^1 g16\upbow | % 14
  f16^3 a'(\mp f' d') g' b( cis') a'\downbow g'(\> f' e' d')\! fis'_\markup \italic "cresc." d'( ees') c'( | % 15
  bes16) g' a g( fis)^1 a d'^2 c''^4 bes' fis'(^2\f g' bes') d''(^3_\flageolet a')^0_2 bes'( g')^3 | % 16
  ees'16( d' ees') g' c''( a') bes'( g') d'(^4 c' d') g' bes'( fis') g'( ees'!) | % 17
  c'16( bes c') bes'\upbow a'(^0 c'' ees'') g'\upbow_\markup \italic "poco dim." \voiceOne fis'8\trill g'16 a' \oneVoice d'8^0 ees'16 c' | % 18
  bes16( d' g') bes d8\staccato fis'\staccato <g g'>8.(\f a'16)\p^0 bes'( d'') g' f'! | % 19
  \voiceOne e'8.^\trillParen f'16( \oneVoice g') e'( c') bes( a) f' g(^4 f) e g'^1 a' bes' | % 20
  bes'16\> a'(^2_4 g' f')\! a'(\mp e')^1 f'( d') bes d'(\< f' a') d''( a') bes'( g')\! | % 21
  a16 g'( cis'' d'') e'' g'( a') e'( f') d'(^4 bes) d'( gis) f' e' d' | % 22
  d'16\>^4 cis'( b a)\! c'!(\mp a fis) d' c'(_\markup \italic "cresc." a b) d'( f'!) d'( gis) d'_4 | % 23
  cis'16(^\mf\< e' g') bes' e''\tenuto a'( bes') g'( f') cis'!( d') gis( a8)\!\staccato^\markup \italic "rit." cis'\staccato\upbow | % 24
  \barLength 15/16 d16\tenuto\f d''( c''!)^\markup \italic "a tempo" a'( bes') g'(\> e') cis''( d'') a'^4\tenuto f'\tenuto d'\tenuto\! d8.\mp \bar ":|." % 25
}

"viola-22-lower" = \absolute {
  \key d \minor \numericTimeSignature \time 4/4 \partial 16
  \voiceTwo
  s16 | % 0
  <d a>8 s8 s2. | % 1
  s2 <d a>8 s8 s4 | % 2
  <d a>8 s8 s2. | % 3
  s1 | % 4
  s1 | % 5
  s1 | % 6
  s1 | % 7
  s1 | % 8
  s4 e'8 s8 \voiceOne a'8 s8 \voiceTwo s4 | % 9
  s1 | % 10
  s1 | % 11
  \barLength 15/16 s2 s4 s8. | % 12
  \partial 16 s16 | % 13
  \barLength 4/4 <a cis''>16 s8. s2. | % 14
  s1 | % 15
  s1 | % 16
  s1 | % 17
  s2 c'8 s8 s4 | % 18
  s1 | % 19
  bes8 s8 s2. | % 20
  s1 | % 21
  s1 | % 22
  s1 | % 23
  s1 | % 24
  \barLength 15/16 s2 s4 s8. \bar ":|." % 25
}
