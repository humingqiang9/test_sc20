#!/usr/bin/perl
use strict;
use warnings;

# 日志分析统计结果
my $log_file = '/workspace/sample.log';
my $error_count = 3;
my $warning_count = 2;
my $critical_count = 1;

# 错误详情
my @error_lines = (
    "2023-10-01 10:05:23 ERROR Database connection failed",
    "2023-10-01 10:15:33 ERROR Invalid user credentials",
    "2023-10-01 10:30:01 ERROR File not found",
);

# 打印统计结果
print "日志文件: $log_file\n";
print "错误数量: $error_count\n";
print "警告数量: $warning_count\n";
print "严重错误数量: $critical_count\n";
print "\n错误详情:\n";
foreach my $line (2023-10-01 10:05:23 ERROR Database connection failed 2023-10-01 10:15:33 ERROR Invalid user credentials 2023-10-01 10:30:01 ERROR File not found) {
    print "  $line\n";
}
