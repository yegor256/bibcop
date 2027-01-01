#!/usr/bin/perl
# SPDX-FileCopyrightText: Copyright (c) 2022-2026 Yegor Bugayenko
# SPDX-License-Identifier: MIT

package bibcop;

use strict;
use warnings;

my $f = 'check_ascii';
check_passes($f, ('title' => "me \n and \r\t\n you"));
check_fails($f, ('title' => 'hello'));
check_fails($f, ('title' => 'привет'));
check_fails($f, ('publisher' => 'Типография {К. Замысловского}'));
check_fails($f, ('title' => '\{Бесы\}'));
check_fails($f, ('title' => "control\x1bsymbol"));
check_passes($f, ('title' => '{{Бесы}}'));
check_passes($f, ('author' => '{Достоевский, Федор}'));
check_passes($f, ('publisher' => 'The {Типография} Press'));

$f = 'check_typography';
check_fails($f, ('title' => 'A redundant space , before the comma'));
check_fails($f, ('title' => 'A redundant space . before the dot'));
check_fails($f, ('title' => 'A redundant space ; before the semi'));
check_fails($f, ('title' => 'A redundant space : before the colon'));
check_fails($f, ('title' => 'A redundant space ? before the question'));
check_fails($f, ('title' => 'A redundant space ! before the exclamation'));
check_fails($f, ('title' => 'A redundant space after the bracket ( hello)'));
check_fails($f, ('title' => 'A redundant space after the bracket [ hello]'));
check_fails($f, ('title' => 'A redundant space before the bracket (hello )'));
check_fails($f, ('title' => 'A redundant space before the bracket [hello ]'));
check_fails($f, ('title' => 'A missed space before the bracket[hello]'));
check_fails($f, ('title' => 'A missed space before the bracket(hello)'));
check_fails($f, ('title' => 'A missed space after the bracket [hello]you!'));
check_fails($f, ('title' => 'A missed space after the bracket (hello)you!'));
check_fails($f, ('title' => 'A missing space after,the comma'));
check_fails($f, ('title' => 'No spaces around the---triple dash'));
check_fails($f, ('title' => 'Not enough spaces around the--- triple dash'));
check_fails($f, ('title' => 'Not enough spaces around the ---triple dash'));
check_fails($f, ('title' => 'Spaces around the double -- dash are not allowed'));
check_fails($f, ('title' => 'Either You Love Me, or... Not'));
check_fails($f, ('title' => 'Either You Love Me, or ...Not'));
check_passes($f, ('title' => 'Proper space before the {(bracket)}'));
check_passes($f, ('title' => '{No spaces after the last in the text closing (bracket)}'));
check_passes($f, ('title' => 'No spaces after the last in the text closing (bracket)'));
check_passes($f, ('title' => 'Proper placement of, with no space in front of it'));
check_passes($f, ('title' => 'Proper placement of. with no space in front of it'));
check_passes($f, ('title' => 'Proper placement of: with no space in front of it'));
check_passes($f, ('title' => 'Proper placement of; with no space in front of it'));
check_passes($f, ('title' => 'Proper placement of? with no space in front of it'));
check_passes($f, ('title' => 'Proper placement of! with no space in front of it'));
check_passes($f, ('title' => 'Proper placement of --- with spaces around'));
check_passes($f, ('title' => 'Proper placement of--with no spaces around'));
check_passes($f, ('title' => 'Proper formatting of (brackets), with no space after it'));
check_passes($f, ('title' => 'Proper formatting of (brackets)! with no space after it'));
check_passes($f, ('title' => 'Proper formatting of (brackets). with no space after it'));
check_passes($f, ('title' => 'Proper formatting of (brackets)? with no space after it'));
check_passes($f, ('title' => 'Proper formatting of (brackets): with no space after it'));
check_passes($f, ('title' => 'Proper formatting of (brackets); with no space after it'));
check_passes($f, ('title' => 'Proper spaces in \(\phi\) and in $\phi$'));
check_passes($f, ('title' => '{In (Co)Inductive Type Theory}'));
check_passes($f, ('publisher' => 'Elsevier Science Inc.'));
check_passes($f, ('title' => 'Either You Love Me, or ... Not'));

$f = 'check_wrapping';
check_fails($f, ('title' => 'The title is not surrounded by curled brackets'));
check_passes($f, ('title' => '{This title is surrounded}'));
check_fails($f, ('journal' => 'The journal is not surrounded by curled brackets'));
check_passes($f, ('journal' => '{This journal is surrounded}'));

$f = 'check_shortenings';
check_fails($f, ('journal' => 'J. Log. Comp.'));
check_passes($f, ('booktitle' => 'Communications of the ACM'));
check_passes($f, ('booktitle' => 'Interesting story?... Maybe'));
check_passes($f, ('booktitle' => 'It\'s simple... Not!'));

$f = 'check_author';
check_fails($f, ('author' => 'I'));
check_fails($f, ('author' => 'Donald E. Knuth'));
check_fails($f, ('author' => 'Knuth, Donald E'));
check_fails($f, ('author' => 'Knuth, Donald E. et al.'));
check_fails($f, ('author' => 'Monsalve Diaz, Jose M'));
check_fails($f, ('author' => 'Gomez, Aidan N and Kaiser, {\L}ukasz'));
check_fails($f, ('author' => 'Jeff, John, Sarah, Mary'));
check_fails($f, ('author' => 'Smith, John, Doe, Jane'));
check_passes($f, ('author' => 'Knuth'));
check_passes($f, ('author' => 'Knuth and others'));
check_passes($f, ('author' => 'Knuth and Duane'));
check_passes($f, ('author' => 'Knuth, Donald E.'));
check_passes($f, ('author' => 'Knuth, Donald E. and others'));
check_passes($f, ('author' => 'Knuth, Donald E. and Duane, Bibby'));
check_passes($f, ('author' => '{Some Weird Author} and {I}'));
check_passes($f, ('author' => '{\'A}lvarez, Carlos and Jim{\'e}nez-Gonz{\'a}lez, Daniel'));
check_passes($f, ('author' => 'Monsalve Diaz, Jose M.'));
check_passes($f, ('author' => 'de Mattos Fortes, Renata Pontin'));
check_passes($f, ('author' => 'von Bos, Klaus'));
check_passes($f, ('author' => 'van Buren, Andre'));
check_passes($f, ('author' => 'van der Meulen, Meine J. P.'));
check_passes($f, ('author' => 'dos Santos Carapu{\c{c}}a, Rog{\\\'e}rio'));

$f = 'check_capitalization';
check_fails($f, ('title' => 'The TeX book'));
check_fails($f, ('title' => 'Data Flow Languages And Architecture'));
check_fails($f, ('title' => 'Object-oriented Programming'));
check_fails($f, ('title' => 'Cilk: an Efficient Multithreaded Runtime System'));
check_fails($f, ('title' => 'in the Database'));
check_fails($f, ('title' => 'GitHub Audience?---a Thematic Analysis'));
check_fails($f, ('title' => 'Analysis of GitHub.com Users'));
check_passes($f, ('title' => 'The TeX Book'));
check_passes($f, ('title' => 'Data Flow Languages and Architecture'));
check_passes($f, ('title' => 'A Preliminary Architecture for a Basic Data-Flow Processor'));
check_passes($f, ('title' => 'What: (in) Story'));
check_passes($f, ('title' => 'Apples versus Oranges'));
check_passes($f, ('title' => 'Cilk: An Efficient Multithreaded Runtime System'));
check_passes($f, ('title' => 'Can Programming Be Liberated From the {von} Neumann Style? A Functional Style and Its Algebra of Programs'));
check_passes($f, ('title' => 'An Empirical Study of in C Code From GitHub'));
check_passes($f, ('title' => 'GitHub Audience?---A Thematic Analysis'));
check_passes($f, ('title' => 'Analysis of {GitHub.com} Users'));
check_passes($f, ('title' => 'Don\'t Read'));
check_passes($f, ('title' => 'We\'ve Done It'));
check_passes($f, ('title' => 'Developer\'s Story'));
check_passes($f, ('booktitle' => '{Conferences ``On the Move\'\'}'));
check_passes($f, ('booktitle' => '{Workshop on `On Demand\' Computing}'));
check_passes($f, ('title' => 'A Study of ``In Context\'\' Learning'));
check_fails($f, ('title' => '``in Context\'\' Learning'));
check_passes($f, ('title' => '{{a b c}}'));
check_passes($f, ('booktitle' => '{{the tex book}}'));
check_passes($f, ('journal' => '{{a b c}}'));
check_fails($f, ('title' => '{a b c}'));
check_passes($f, ('journal' => q(Annales {de} {la} {Soci{\'e}t{\'e}} Scientifique {de} Bruxelles)));
check_passes($f, ('title' => q({\'E}tude of Numbers)));

$f = 'check_howpublished';
check_fails($f, ('howpublished' => 'hello'));
check_fails($f, ('howpublished' => '\url{}'));
check_fails($f, ('howpublished' => '\url{abcdef}'));
check_fails($f, ('howpublished' => '\url{https://www.yegor256.com?x=this-url-is-very-long-that-is-why-prohibited}'));
check_passes($f, ('howpublished' => '\url{https://www.yegor256.com/}'));

$f = 'check_year';
check_fails($f, ('year' => 'hello'));
check_fails($f, ('year' => '20019'));
check_fails($f, ('year' => '2009-2011'));
check_passes($f, ('year' => '{400 BC}'));
check_passes($f, ('year' => '2022'));
check_passes($f, ('year' => '1612'));

$f = 'check_month';
check_fails($f, ('month' => 'January'));
check_fails($f, ('month' => '01'));
check_fails($f, ('month' => 'jan'));
check_fails($f, ('month' => '13'));
check_fails($f, ('month' => '1x'));
check_fails($f, ('month' => '100'));
check_passes($f, ('month' => '1'));
check_passes($f, ('month' => '12'));

$f = 'check_number';
check_passes($f, ('number' => '{OOPSLA2}'));
check_passes($f, ('number' => '132'));
check_fails($f, ('number' => 'OOPSLA2'));
check_fails($f, ('number' => '{OOPSLA}{2}'));
check_fails($f, ('number' => '0132'));

$f = 'check_pages';
check_fails($f, ('pages' => '1a'));
check_fails($f, ('pages' => '40A'));
check_fails($f, ('pages' => '10-24'));
check_fails($f, ('pages' => '32--32'));
check_fails($f, ('pages' => '32--12'));
check_passes($f, ('pages' => '123'));
check_passes($f, ('pages' => '42--43'));
check_passes($f, ('pages' => '89--100'));

$f = 'check_type_capitalization';
check_fails($f, (':type' => 'Article'));
check_passes($f, (':type' => 'article'));

$f = 'check_doi';
check_fails($f, ('doi' => 'hello, world!'));
check_passes($f, ('doi' => '10.1016/0743-7315(91)90016-3'));
check_passes($f, ('doi' => '10.1145/359576.359579'));
check_passes($f, ('doi' => '10.1049/ic:19950710'));
check_passes($f, ('doi' => '10.1155/2020/8840389'));
# https://onlinelibrary.wiley.com/doi/abs/10.1002/(SICI)1096-908X(199701)9:1%3C47::AID-SMR142%3E3.0.CO;2-V
check_passes($f, ('doi' => '10.1002/(SICI)1096-908X(199701)9:1<47::AID-SMR142>3.0.CO;2-V'));

$f = 'check_arXiv';
check_fails($f, ('archiveprefix' => 'arXiv'));
check_fails($f, ('eprint' => '2112.13384', 'primaryclass' => 'cs.PL'));
check_fails($f, ('archiveprefix' => 'Arxiv', 'eprint' => '2112.13384', 'primaryclass' => 'cs.PL'));
check_fails($f, ('archiveprefix' => 'arXiv', 'eprint' => '2111.13384'));
check_fails($f, ('archiveprefix' => 'arXiv', 'eprint' => 'abc', 'primaryclass' => 'cs.PL'));
check_fails($f, ('archiveprefix' => 'arXiv', 'eprint' => '2111.13384', 'primaryclass' => 'hello'));
check_passes($f, ('archiveprefix' => 'arXiv', 'eprint' => '2112.13384', 'primaryclass' => 'cs.PL'));

$f = 'check_unescaped_symbols';
check_fails($f, ('title' => 'Story & Story'));
check_passes($f, ('title' => 'Story \& Story'));
check_passes($f, ('title' => 'Story {&} Story'));

$f = 'check_booktitle_of_inproceedings';
check_fails($f, (':type' => 'inproceedings', 'booktitle' => '{Proceedings of the 32md Conference}'));
check_fails($f, (':type' => 'inproceedings', 'booktitle' => '{Proceedings of the 21th Conference}'));
check_fails($f, (':type' => 'inproceedings', 'booktitle' => '{Proceedings of the 3nd Conference}'));
check_fails($f, (':type' => 'inproceedings', 'booktitle' => '{Proceedings of the 11st Conference}'));
check_fails($f, (':type' => 'inproceedings', 'booktitle' => '{Proceedings of the 12nd Conference}'));
check_passes($f, (':type' => 'inproceedings', 'booktitle' => '{Proceedings of the 1st Conference}'));
check_passes($f, (':type' => 'inproceedings', 'booktitle' => '{Proceedings of the 2nd Conference}'));
check_passes($f, (':type' => 'inproceedings', 'booktitle' => '{Proceedings of the 3rd Conference}'));
check_passes($f, (':type' => 'inproceedings', 'booktitle' => '{Proceedings of the 4th Conference}'));
check_passes($f, (':type' => 'inproceedings', 'booktitle' => '{Proceedings of the 11th Conference}'));
check_passes($f, (':type' => 'inproceedings', 'booktitle' => '{Proceedings of the 12th Conference}'));
check_passes($f, (':type' => 'inproceedings', 'booktitle' => '{Proceedings of the 13th Conference}'));
check_passes($f, (':type' => 'inproceedings', 'booktitle' => '{Proceedings of the 21st Conference}'));
check_passes($f, (':type' => 'inproceedings', 'booktitle' => '{Proceedings of the 22nd Conference}'));
check_passes($f, (':type' => 'inproceedings', 'booktitle' => '{Proceedings of the 23rd Conference}'));
check_passes($f, (':type' => 'inproceedings', 'booktitle' => '{Proceedings of the 111th Conference}'));
check_passes($f, (':type' => 'inproceedings', 'booktitle' => '{Proceedings of the 3D Conference}'));
check_passes($f, (':type' => 'inproceedings', 'booktitle' => '{Proceedings of the Conference on Programming Languages}'));
check_passes($f, (':type' => 'article', 'booktitle' => '{Proceedings of the 32md Conference}'));

$f = 'check_org_in_booktitle';
check_fails($f, ('booktitle' => '{Proceedings of the ACM Symposium on Whatever}'));
check_fails($f, ('booktitle' => '{Proceedings of the IEEE International Conference}'));
check_passes($f, ('booktitle' => '{Proceedings of the Joint {ACM}-ISCOPE Conference on Java Grande}'));
check_passes($f, ('booktitle' => '{Proceedings of the {IEEE} International Workshop on Whatever}'));
check_passes($f, ('booktitle' => '{Proceedings of the 5th {ACM} SIGPLAN International Workshop}'));
check_passes($f, ('booktitle' => '{{ACM} SIGPLAN {Notes}}'));
check_passes($f, ('booktitle' => '{{IEEE} Symposium on {Logic}}'));
check_passes($f, ('booktitle' => '{Proceedings of the Conference on Programming Languages}'));

sub check_fails {
  my ($f, %entry) = @_;
  no strict 'refs';
  my $error = $f->(%entry);
  if ($error eq '') {
    show_entry(%entry);
    print "$f reported no error here, why?\n";
    exit 1;
  }
}

sub check_passes {
  my ($f, %entry) = @_;
  no strict 'refs';
  my $error = $f->(%entry);
  if (defined $error and $error ne '') {
    show_entry(%entry);
    print "$error\n";
    print "$f reported an error here, why?\n";
    exit 1;
  }
}

1;
