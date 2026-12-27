\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。第 10–11 页

"viola-23" = \absolute {
  \clef alto \key d \minor \numericTimeSignature \time 3/4 \partial 16
  \voiceOne
  \oneVoice d''16\f | % 0
  d''16\tenuto a'^4 f' a' d' f'(^1 g' a') bes'( a') bes'( g') | % 1
  \voiceTwo cis'4~ \oneVoice cis'16 d'(^0 e' f') g'( f' g') e' | % 2
  f'16 d' e' c'! bes(_\markup \italic "poco dim." a bes) a'( g' f' e' d') | % 3
  cis'16 e' a( b cis' d' e' f'^1 g') bes'!( a') e'^1 | % 4
  f'16 a'_\markup \italic "cresc." d'( e' f' g' a' bes' c'') bes'( d'') c'' | % 5
  \voiceOne <f' c''>4~ \oneVoice c''16\> bes'(\upbow a' g') f'(\downbow ees' d' ees')\! | % 6
  d'16\upbow bes(\p\downbow a bes) d'^0\upbow bes e'! bes f' bes g'( bes) | % 7
  e16(_3 g_0 c')^1 d' e' f' g' a' bes'( a') bes'( g') | % 8
  a'16\mf f'(^2 e' f') a'^0 f' bes' f' c'' f' d'' f' | % 9
  cis'16( e'_\markup \italic "cresc." a')^0 b' cis'' d''^1 e'' f'' g''( f'') g''( e'') | % 10
  d'16(\f^0 a'^2 f'') e'' d''^3 c'' d'' c'' b' a' b' a' | % 11
  gis'16(^1 a' b') e'^1 f' e' f' d' e' c' d' b | % 12
  c'16\tenuto\p^1 a'( b' c'' b' a' gis' a') d'\mf^0 a'^2 e' a' | % 13
  f'16\p a'( b' c'' b' a' gis' a') f'\mf a' e' a' | % 14
  dis'16^3 a'(\p b' c'' b' a' gis' a') e'\f a' e' gis' | % 15
  \barLength 11/16 a'16 e' cis' e' a(^1 cis' e') gis' a'8.^4 \bar ":|.|:" % 16
  \continueBar \partial 16 e''16\f | % 17
  \barLength 3/4 e''16 cis'' a'^4 cis'' e' f'( g' a') bes'( g') cis''( g') | % 18
  <f'_1 d''^2>4~ <f' d''>16 a'^0_\markup \italic "poco dim." d''^2 e'' f'' d'' a'^0 c''!^2 | % 19
  b'16\mf f' d' f' g d' f' g' b' f' d'' f' | % 20
  e'16 g' c'( d' e' f' g' a' bes'!) d''_\markup \italic "dim." c'' g' | % 21
  \voiceTwo f'16 \oneVoice c'' bes'( a' g' f' ees' d' ees') c'' f'( ees') | % 22
  \voiceOne d'4~\mp d'16\< e'!\! f' g' a' bes' c'' d'' \oneVoice | % 23
  e'16 bes( a g) a f' g^4 f c( g f') e' | % 24
  f'16\pp^1 a'( bes' a') g'(\> f' e'^1 f' g') e' f' d'^0\! | % 25
  cis'16\p^4 g'^3 b g' a g' b g' cis' g' a g' | % 26
  f'16\mf d'_\markup \italic "cresc." f' a' d'' a'^0 d''^1 e'' f'' a' f' d' | % 27
  g16\tenuto\f^0 d' g'^1 a' bes' g'' a' f'' g' e'' \hold "" f'^1\startTextSpan d''^2 | % 28
  cis''16(^1 d'' e'') cis'' a'^3 cis'' bes'!^4 cis'' a'^3 cis'' g' cis'' | % 29
  f'16^1\stopTextSpan d''(^2\p e'' f'' e'' d'' cis'' d'') g'\mf d'' a' d'' | % 30
  bes'16\p d''( e'' f'' e'' d'' cis'' d'') bes'\mf d'' a' d'' | % 31
  gis'16^3\p d''(^2 e'' f'' e'' d'' cis'' d'') a'\f^3 d'' a' cis'' | % 32
  \barLength 11/16 d''16 a' f' a' d'^0 f'^2 a d' d8. \bar ":|." % 33
}

"viola-23-lower" = \absolute {
  \key d \minor \numericTimeSignature \time 3/4 \partial 16
  \voiceTwo
  s16 | % 0
  s2. | % 1
  \voiceOne <g' a'>4 \voiceTwo s2 | % 2
  s2. | % 3
  s2. | % 4
  s2. | % 5
  a4 s2 | % 6
  s2. | % 7
  s2. | % 8
  s2. | % 9
  s2. | % 10
  s2. | % 11
  s2. | % 12
  s2. | % 13
  s2. | % 14
  s2. | % 15
  \barLength 11/16 s2 s8. | % 16
  \partial 16 s16 | % 17
  \barLength 3/4 s2. | % 18
  s2. | % 19
  s2. | % 20
  s2. | % 21
  \voiceOne a'16 \voiceTwo s8. s2 | % 22
  bes4 s2 | % 23
  s2. | % 24
  s2. | % 25
  s2. | % 26
  s2. | % 27
  s2. | % 28
  s2. | % 29
  s2. | % 30
  s2. | % 31
  s2. | % 32
  \barLength 11/16 s2 s8. \bar ":|." % 33
}
