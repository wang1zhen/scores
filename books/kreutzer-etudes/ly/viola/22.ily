\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。PDF 第 38—40 页。

"viola-22" = \absolute {
  \clef alto \key des \major \numericTimeSignature \time 4/4
  \tempo "Moderato"
  des16(\f\accent^\trill c des f) aes(\accent^\trill g aes f) des(\accent^\trill c des f) aes(\accent^\trill g aes f) | % 1
  des16(\accent^\trill c des f) ees(\accent^\trill des ees ges) f(\accent_2^\trill ees f aes) g(\accent_2^\trill f g bes) | % 2
  aes16(\accent_2^\trill g aes c') ees'(\accent^\trill d' ees' c') aes(\accent^\trill g aes c') ees'(\accent^\trill d' ees' c') | % 3
  aes16(^\trill_\markup \italic "simile" g aes bes) ges(_2^\trill f ges aes) f(_2^\trill ees f ges) ees(_2^\trill des ees f) | % 4
  des16(^\trill c des f) aes(^\trill g aes f) des(^\trill c des f) aes(^\trill g aes f) | % 5
  des16(^\trill c des ges!) bes(^\trillFlat aes bes ges) des(^\trill c des ges) bes(^\trillFlat aes bes ges) | % 6
  ees16(^\trill d ees g)_4 bes(^\trill a bes g)_0 ees(^\trill d ees g) bes(^\trill a bes g) | % 7
  ees16(^\trill d ees aes!) c'(^\trillFlat b c' aes) ees(^\trill d ees aes) c'(^\trillFlat b c' aes) | % 8
  e16(^\trill d e g)_4 bes!(^\trill a bes g) e(^\trill d e g) bes(^\trill a bes g) | % 9
  aes!16(^\trill g aes c') f'(^\trillNatural e' f' c') a(^\trill g a c') f'(^\trill e' f' c') | % 10
  bes16(^\trill a bes des') f'(^\trillFlat e' f' des') b(^\trill a! b d') f'(^\trillNatural e' f' d') | % 11
  c'16(_2^\trillNatural b c' e') \hold "2" g'(\startTextSpan^\trillNatural fis' g' c'')\stopTextSpan^4 c'2^2 | % 12
  aes16(\downbow_1^\trill g aes c') ees'(^\trill d' ees' c') aes(^\trill g aes c') ees'(^\trill d' ees' c') | % 13
  aes16(^\trill g aes c') bes(^\trill aes bes des') c'(_2^\trill bes c' ees') d'(_2^\trill c' d' f') | % 14
  ees'16(_2^\trill^"G" d' ees' g') bes'(^\trill a' bes' g') ees'(^\trill d' ees' g') bes'(^\trill a' bes' g') | % 15
  ees'16(^\trill d' ees' f') des'(_2^\trill c' des' ees') c'(_2^\trill bes c' des') bes(_2^\trill aes bes c') | % 16
  aes16(^\trill g aes c') ees'(^\trill d' ees' c') aes(^\trill g aes c') ees'(^\trill d' ees' c') | % 17
  aes16(^\trill g aes ces') ees'(^\trillFlat d' ees' ces') aes(^\trill g aes ces') ees'(^\trillFlat d' ees' ces') | % 18
  aes16( ^\trillDoubleFlat g aes ces') fes'(^\trillFlat ees' fes' ces') aes( ^\trillDoubleFlat g! aes ces') fes'(^\trillFlat ees' fes' ces') | % 19
  \key a \major e16(_2^\trill dis e gis)_4 b(^\trill ais b gis) e(^\trill dis e gis) b(^\trill ais b gis)_1 | % 20
  a!16(_2^\trill gis a cis')_4 e'(^\trill dis' e' cis') a(^\trill gis a cis') e'(^\trill dis' e' cis') | % 21
  a16(^\trill gis a c') e'(^\trillNatural dis' e' c') a(^\trill gis a c') e'(^\trillNatural dis' e' c') | % 22
  a16(^\trillFlat g_0 a_1 c') f'(^\trillNatural e' f' c') a(^\trill g a c') f'(^\trill e' f' c') | % 23
  \key bes \major f16(^\trill e f a) c'(^\trill b c' a) f(^\trill e f a) c'(^\trill b c' a) | % 24
  bes!16(^\trill a bes d') f'(^\trill e' f' d') bes(^\trill a bes d') f'(^\trill e' f' d') | % 25
  bes16(^\trill a bes des') f'(^\trillFlat e' f' des') bes(^\trill a bes des') f'(^\trillFlat e' f' des') | % 26
  bes16(^\trillFlat a! bes des') ges'(^\trillFlat f' ges' des') bes(^\trillFlat a bes des') ges'(^\trillFlat f' ges' des') | % 27
  ges16(_2^\trillFlat f ges bes) des'(^\trill c' des' bes) ges(^\trillFlat f ges bes) des'(^\trill c' des' bes) | % 28
  \key e \major b16(_2^\trill^"G" ais b dis')^4 fis'(^\trill eis' fis' dis')^4 b(^\trill ais b dis') fis'(^\trill eis' fis' dis') | % 29
  b16(^\trill ais b d')^4 fis'(^\trillNatural eis' fis' d')^0 b(^\trill ais b d') fis'(^\trill eis' fis' d') | % 30
  b16(^\trillNatural ais b d')^4 g'(^\trillNatural fis' g' d')^0 b(^\trillNatural ais! b d') g'(^\trillNatural fis' g' d') | % 31
  \key c \major g16(_2^\trill fis g b) d'(^\trill cis' d' b) g(^\trill fis g b) d'(^\trill cis' d' b)^1 | % 32
  c'!16(_2^\trill b c' e') g'(^\trill fis' g' e') c'(^\trill b c' e') g'(^\trill fis' g' e') | % 33
  c'16(^\trill b c' ees') g'(^\trillFlat fis' g' ees') c'(^\trill b c' ees') g'(^\trillFlat fis' g' ees') | % 34
  c'!16(^\trillFlat b c' ees') aes'(^\trillFlat g' aes' ees') c'(^\trillFlat b c' ees') aes'(^\trillFlat g' aes' ees') \bar "||" % 35
  \key aes \major aes16(_1^\trill g! aes c') ees'(^\trill d' ees' c') aes(^\trill g aes c') ees'(^\trill d' ees' c') | % 36
  des16(^\trill c des f) aes(^\trill g! aes f) des(^\trill c des f) aes(^\trill g aes f) | % 37
  des16(^\trill c des f) ees(^\trill des ees g) f(_2^\trill ees f aes) g!(_2^\trill f g bes) | % 38
  aes16(_2^\trill^"C" g! aes c') ees'(^\trill d' ees' c') aes(^\trill g aes c') ees'(^\trill d' ees' c') | % 39
  aes16(^\trill g! aes bes) ges(_2^\trill f ges aes) f(_2^\trill ees f ges) ees(_2^\trill des ees f) | % 40
  des16(^\trill c des f) aes(^\trill g! aes des') des(^\trill c des f) aes(^\trill g aes des') | % 41
  des16(^\trill c des ges) bes(^\trillFlat a bes des') des(^\trill c des ges) bes(^\trillFlat a bes des') | % 42
  ees16(^\trill d ees g!)_0 bes(^\trillNatural a \hold "2" bes\startTextSpan ees')_4\stopTextSpan^\fing "(1)" ees(_2^\trill d ees g)_0 bes(^\trill a \hold "2" bes\startTextSpan ees')_4\stopTextSpan | % 43
  ees16(_2^\trill d ees aes!) c'(^\trillFlat b c' ees')^4 ees(_2^\trill d ees aes) c'(^\trillFlat b c' ees') | % 44
  f16(_2^\trillNatural e f a) c'(^\trillNatural b c' ees'!) bes(_2^\trill a! bes d')^4 f'(^\trillNatural e' f' aes'!) | % 45
  ees!16(^\trill d ees g!)_4 bes(^\trill a bes des'!) aes(^\trill g! aes c') ees'(^\trill d' ees' ges') | % 46
  des!16(^\trill c des f) aes(^\trill g! aes des') ges(_2^\trill f ges bes) des'(^\trill c' \hold "2" des'\startTextSpan g')\stopTextSpan^4 | % 47
  aes16(_1^\trill^"G" g! aes des') f'(^\trillFlat e' f' aes') aes(^\trill g aes c') ees'(^\trill d' ees' aes') | % 48
  des16(^\trill c des f) aes(^\trill g! aes f) des(^\trill c des f) aes(^\trill g aes f) | % 49
  des16(^\trill c des f) aes(^\trill g! aes f) des(^\trill c des f) aes(^\trill g aes f) | % 50
  des1 \bar "|." % 51
}
