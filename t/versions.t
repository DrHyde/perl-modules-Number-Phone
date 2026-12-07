use strict;
use warnings;
use lib 't/inc';
use nptestutils;

use Module::Load;
use Number::Phone;
use Test::More;

my $desired_version = $Number::Phone::VERSION;

foreach my $module (
    (building_without_uk() ? () : qw(
        Number::Phone::UK::GG
        Number::Phone::UK::JE
        Number::Phone::UK::Data
        Number::Phone::UK::IM
        Number::Phone::UK
    )),
    qw(
        Number::Phone::NANP::DM
        Number::Phone::NANP::KN
        Number::Phone::NANP::MS
        Number::Phone::NANP::TT
        Number::Phone::NANP::GU
        Number::Phone::NANP::BM
        Number::Phone::NANP::VI
        Number::Phone::NANP::AI
        Number::Phone::NANP::BB
        Number::Phone::NANP::VC
        Number::Phone::NANP::KY
        Number::Phone::NANP::AG
        Number::Phone::NANP::VG
        Number::Phone::NANP::TC
        Number::Phone::NANP::LC
        Number::Phone::NANP::CA
        Number::Phone::NANP::GD
        Number::Phone::NANP::SX
        Number::Phone::NANP::DO
        Number::Phone::NANP::MP
        Number::Phone::NANP::PR
        Number::Phone::NANP::BS
        Number::Phone::NANP::JM
        Number::Phone::NANP::US
        Number::Phone::NANP::AS
        Number::Phone::Formatter
        Number::Phone::Formatter::National
        Number::Phone::Formatter::Raw
        Number::Phone::Formatter::MSISDN
        Number::Phone::Formatter::NationallyPreferredIntl
        Number::Phone::Country
        Number::Phone::Lib
        Number::Phone::StubCountry
        Number::Phone::NANP
    ),
) {
    load($module);
    is($module->VERSION, $desired_version, "$module\'s version matches that of Number::Phone ($desired_version)");
}

done_testing;
