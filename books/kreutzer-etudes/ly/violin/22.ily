\version "2.24.4"

% 小提琴版 王振山编订，人民音乐出版社。PDF 第 46—48 页。

"violin-22" = \absolute {
  \clef treble \key aes \major \time 4/4
  \tempo "Moderato"
  aes16(^\trill\f g aes c') ees'(^\trill\f d' ees' c') aes(^\trill\f g aes c') ees'(^\trill\f d' ees' c') | % 1
  aes16(^\trill\f g aes c') bes(^\trill\f aes bes des') c'(_2^\trill\f bes c' ees') d'(_2^\trill\f c' d' f') | % 2
  \onString "IV" ees'16(\startTextSpan_2^\trill\f d' ees' g') bes'(^\trill\f a' bes' g') ees'(^\trill\f d' ees' g') bes'(^\trill\f a' bes' g')\stopTextSpan | % 3
  ees'16(^\trill\f d' ees' f') des'(_2^\trill\f c' des' ees') c'(_2^\trill\f bes c' des') bes(_2^\trill\f aes bes c') | % 4
  aes16(^\trill\f g aes c') ees'(^\trill\f d' ees' c') aes(^\trill\f g aes c') ees'(^\trill\f d' ees' c') | % 5
  aes16(^\trill\f g aes des') f'(^\trillFlat\f ees' f' des') aes(^\trill\f g aes des') f'(^\trillFlat\f ees' f' des') | % 6
  bes16(^\trill\f a bes d')_4 f'(^\trillNatural\f e' f' d')_0 bes(^\trill\f a bes d') f'(^\trill\f e' f' d') | % 7
  bes16(^\trill\f a bes ees') g'(^\trillFlat\f f' g' ees') bes(^\trill\f a bes ees') g'(^\trillFlat\f f' g' ees') | % 8
  b16(^\trill\f a b d')_4 f'(^\trill\f e' f' d')_0 b(^\trill\f a b d') f'(^\trill\f e' f' d') | % 9
  ees'!16(^\trill\f d' ees' g') c''(^\trillNatural\f b' c'' g') e'(^\trill\f d' e' g') c''(^\trillNatural\f b' c'' g') | % 10
  f'16(^\trill\f e' f' aes') c''(^\trillNatural\f b' c'' aes') fis'(^\trill\f e'! fis' a')^4 c''(^\trillNatural\f b' c'' a')^0 | % 11
  g'16(_2^\trillNatural\f fis' g' b') d''(^\trillNatural\f cis'' d'' g'')^4 g'2^2 | % 12
  ees'!16(\downbow_1^\trill\f d'_0 ees' g') bes'!(^\trill\f a' bes' g') ees'(^\trill\f d' ees' g') bes'(^\trill\f a' bes' g') | % 13
  ees'16(^\trill\f d' ees' g') f'(^\trill\f ees' f' aes') g'(_2^\trill\f f' g' bes') a'(_2^\trill\f g' a' c'') | % 14
  bes'16(^2^"IV"^\trill\f a' bes' d'') f''(^\trill\f e'' f'' d'') bes'(^\trill\f a' bes' d'') f''(^\trill\f e'' f'' d'') | % 15
  bes'16(^\trill\f a' bes' c'') aes'(_2^\trill\f g' aes' bes') g'(_2^\trill\f f' g' aes') f'(_2^\trill\f ees' f' g') | % 16
  ees'16(^\trill\f d' ees' g') bes'(^\trill\f a' bes' g') ees'(^\trill\f d' ees' g') bes'(^\trill\f a' bes' g') | % 17
  ees'16(^\trill\f d' ees' ges') bes'(^\trillFlat\f a' bes' ges') ees'(^\trill\f d' ees' ges') bes'(^\trillFlat\f a' bes' ges') | % 18
  ees'!16(^\trillFlat\f d' ees' ges') ces''(^\trillFlat\f bes' ces'' ges') ees'(^\trillFlat\f d' ees' ges') ces''(^\trillFlat\f bes' ces'' ges') \bar "||" % 19
  \key e \major b!16(_2^\trill\f ais b dis')^4 fis'(^\trillSharp\f eis' fis' dis')^4 b(^\trill\f ais b dis') fis'(^\trill\f eis' fis' dis')^1 | % 20
  e'16(_2^\trill\f dis'^1 e'^2 gis')^4 b'(^\trill\f ais' b' gis') e'(^\trill\f dis' e' gis') b'(^\trill\f ais' b' gis') | % 21
  e'16(^\trill\f dis' e' g') b'(^\trillNatural\f ais' b' g') e'(^\trill\f dis' e' g') b'(^\trillNatural\f ais' b' g') | % 22
  e'16(_2^\trillNatural\f d'^0 e'^1 g') c''(^\trillNatural\f b' c'' g') e'(^\trillNatural\f d' e' g') c''(^\trillNatural\f b' c'' g') \bar "||" % 23
  \key f \major c'16(^\trill\f b c' e') g'(^\trill\f fis' g' e') c'(^\trill\f b c' e') g'(^\trill\f fis' g' e') | % 24
  f'!16(^\trill\f e' f' a')^4 c''(^\trill\f b' c'' a')^4 f'(^\trill\f e' f' a')^4 c''(^\trill\f b' c'' a')^4 | % 25
  f'16(^\trill\f e' f' aes') c''(^\trillFlat\f b' c'' aes') f'(^\trill\f e' f' aes') c''(^\trillFlat\f b' c'' aes') | % 26
  f'16(^\trillFlat_\markup \italic "simile" e' f' aes') des''(^\trillFlat c'' des'' aes') f'(^\trillFlat e' f' aes') des''(^\trillFlat c'' des'' aes') | % 27
  des'16(_2^\trillFlat c' des' f') aes'(^\trill g' aes' f') des'(^\trillFlat c' des' f') aes'(^\trill g' aes' f') \bar "||" % 28
  \key b \major fis'16(_2^\trill eis' fis' ais')_4 cis''(^\trill bis' cis'' ais') fis'(^\trill eis' fis' ais') cis''(^\trill bis' cis'' ais') | % 29
  fis'16(^\trill eis' fis' a')_4 cis''(^\trillNatural bis' cis'' a')^0 fis'(^\trill eis' fis' a')_4 cis''(^\trillNatural bis' cis'' a')^0 | % 30
  fis'16(^\trillNatural eis' fis' a')_4 d''(^\trillNatural cis'' d'' a')_0 fis'(^\trillNatural eis' fis' a')_4 d''(^\trillNatural cis'' d'' a')_0 \bar "||" % 31
  \key g \major d'16(_2^\trill cis' d' fis') a'(^\trill gis' a' fis') d'(^\trill cis' d' fis') a'(^\trill gis' a' fis') | % 32
  g'!16(_2^\trill fis' g' b') d''(^\trill cis'' d'' b') g'(^\trill fis' g' b') d''(^\trill cis'' d'' b') | % 33
  g'16(^\trill fis' g' bes') d''(^\trillFlat cis'' d'' bes') g'(^\trill fis' g' bes') d''(^\trillFlat cis'' d'' bes') | % 34
  g'16(^\trillFlat fis' g' bes') ees''(^\trillNatural d'' ees'' bes') g'(^\trillFlat fis' g' bes') ees''^\trillNatural d'' ees'' bes' \bar "||" % 35
  \key aes \major ees'16(_1^\trill d' ees' g') bes'(^\trill a' bes' g') ees'(^\trill d' ees' g') bes'(^\trill a' bes' g') | % 36
  aes16(^\trill g aes c') ees'(^\trill d' ees' c') aes(^\trill g aes c') ees'(^\trill d' ees' c') | % 37
  aes16(^\trill g aes c') bes(^\trill aes bes des'!) c'(_2^\trill bes c' ees') d'(_2^\trill c' d' f') | % 38
  ees'16(^"G"_2^\trill d' ees' g') bes'(^\trill a' bes' g') ees'(^\trill d' ees' g') bes'(^\trill a' bes' g') | % 39
  ees'16(^\trill d' ees' f') des'(_2^\trill c' des' ees') c'(_2^\trill bes c' des') bes(_2^\trill aes bes c') | % 40
  aes16(^\trill g aes c') ees'(^\trill d' ees' aes') aes(^\trill g aes c') ees'(^\trill d' ees' aes') | % 41
  aes16(^\trill g aes des'!) f'(^\trillFlat e' f' aes') aes(^\trill g aes des') f'(^\trillFlat e' f' aes') | % 42
  bes16(^\trill a bes d')^4 f'(^\trillNatural e' f' bes')_4 bes(_2^\trill a bes d')^4 f'(^\trill e' f' bes')_4 | % 43
  bes16(_2^\trill a bes ees') g'(^\trillFlat fis' g' bes')_4 bes(_2^\trill a bes ees') g'(^\trillFlat fis' g' bes') | % 44
  c'16(_2^\trillNatural b c' e') g'(^\trillNatural fis' g' bes'!) f'(_2^\trill e'! f' a')_4 c''(^\trillNatural b' c'' ees''!) | % 45
  bes!16(^\trill a bes d')_4 f'(^\trill e' f' aes'!) ees'(^\trill d'! ees' g') bes'(^\trill a' bes' des''!) | % 46
  aes!16(^\trill g aes c') ees'(^\trill d' ees' aes') des'(_2^\trill c' des' f') aes'(^\trill g' aes' des'')_4 | % 47
  ees'16(_1^\trill d' ees' aes') c''(^\trillFlat bes' c'' ees'') ees'(^\trill d' ees' g') bes'(^\trill a' bes' ees'') | % 48
  aes16(^\trill g aes c') ees'(^\trill d' ees' c') aes(^\trill g aes c') ees'(^\trill d' ees' c') | % 49
  aes16(^\trill g aes c') ees'(^\trill d' ees' c') aes(^\trill g aes c') ees'(^\trill d' ees' c') | % 50
  aes1 \bar "|." % 51
}
