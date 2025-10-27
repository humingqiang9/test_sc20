#!/usr/bin/perl
use strict;
use warnings;

# Текст для поиска email-адресов
my $text = "Please contact us at support\@example.com or sales\@company.org for more information. You can also reach admin\@test-site.co.uk";

# Регулярное выражение для поиска email-адресов с использованием while loop
my @emails;
while ($text =~ /(\b[\w\.\-]+@[\w\-]+(\.[\w\-]+)+\b)/g) {
    push @emails, $1;
}

print "Found emails: \n";
foreach my $email (@emails) {
    print "$email\n";
}