#!/usr/bin/perl
# SPDX-FileCopyrightText: Copyright (c) 2022-2026 Yegor Bugayenko
# SPDX-License-Identifier: MIT

package bibcop;

use strict;
use warnings;

assert_eq(clean_tex('Hello,   \LaTeX{}!'), 'Hello, \LaTeX{}!');
assert_eq(clean_tex("Hello,\n\\TeX{}!"), 'Hello, \TeX{}!');
assert_eq(clean_tex("  Gamma!"), 'Gamma!');
assert_eq(clean_tex("Hello!  "), 'Hello!');
assert_eq(clean_tex('{Alpha}'), 'Alpha');
assert_eq(clean_tex('{{Beta}}'), 'Beta');
assert_eq(clean_tex('Hello, {world!}'), 'Hello, {world!}');

assert_eq(join('|', only_words('Hello, {GitHub.com} Users')), 'Hello|,|{GitHub.com}|Users');
assert_eq(join('|', only_words(q(Soci{\'e}t{\'e} Scientifique))), q(Soci{\'e}t{\'e}|Scientifique));
assert_eq(join('|', only_words(q(Annales {de} {Soci{\'e}t{\'e}} Scientifique))), q(Annales|{de}|{Soci{\'e}t{\'e}}|Scientifique));
assert_eq(join('|', only_words('The {ACM}-ISCOPE Conference')), 'The|{ACM}|-|ISCOPE|Conference');
assert_eq(join('|', only_words('No spaces around the---triple dash')), 'No|spaces|around|the|---|triple|dash');

assert_eq(as_ordinal(1), '1st');
assert_eq(as_ordinal(2), '2nd');
assert_eq(as_ordinal(3), '3rd');
assert_eq(as_ordinal(4), '4th');
assert_eq(as_ordinal(10), '10th');
assert_eq(as_ordinal(11), '11th');
assert_eq(as_ordinal(12), '12th');
assert_eq(as_ordinal(13), '13th');
assert_eq(as_ordinal(21), '21st');
assert_eq(as_ordinal(22), '22nd');
assert_eq(as_ordinal(23), '23rd');
assert_eq(as_ordinal(101), '101st');
assert_eq(as_ordinal(111), '111th');
assert_eq(as_ordinal(112), '112th');
assert_eq(as_ordinal(113), '113th');
assert_eq(as_position(1), 'the 1st');
assert_eq(as_position(11), 'the 11th');
assert_eq(as_position(21), 'the 21st');

assert_eq(strip_outer_braces('{Alpha}'), 'Alpha');
assert_eq(strip_outer_braces('{Alpha {Beta} Gamma}'), 'Alpha {Beta} Gamma');
assert_eq(strip_outer_braces('{Alpha} and {Beta}'), '{Alpha} and {Beta}');
assert_eq(strip_outer_braces('Alpha'), 'Alpha');

assert_eq(protected('title', '{{Alpha}}'), 1);
assert_eq(protected('booktitle', '{{Alpha Beta Gamma}}'), 1);
assert_eq(protected('title', '{Alpha}'), '');
assert_eq(protected('title', '{Alpha {Beta} Gamma}'), '');
assert_eq(protected('journal', '{Alpha}'), '');
assert_eq(protected('journal', '{{Alpha}}'), 1);
assert_eq(protected('publisher', '{Alpha}'), 1);
assert_eq(protected('publisher', 'Alpha'), '');
assert_eq(protected('publisher', '{Alpha} and {Beta}'), '');

my %cited = citations('\citation{alpha, beta}
\abx@aux@cite{0}{gamma}
\abx@aux@segm{0}{0}{delta}');
assert_eq(join(',', sort keys %cited), 'alpha,beta,delta,gamma');

1;
