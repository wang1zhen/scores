\version "2.24.4"

% The violin edition has more ledger lines. These settings, used after layout.ily,
% keep two positions on every page. LilyPond's estimate for page breaks is too high here.
\paper {
  top-margin = 8\mm
  bottom-margin = 8\mm
  system-system-spacing.padding = #0.2
  page-breaking-system-system-spacing = #'((padding . -1))
}
