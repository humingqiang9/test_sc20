#!/usr/bin/perl
use strict;
use warnings;
use File::Spec;
use Time::Piece;

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [错误关键字]\n";
    print "示例: $0 application.log ERROR\n";
    exit 1;
}

my $logfile = $ARGV[0];
my $error_keyword = $ARGV[1] || 'ERROR';

# 检查文件是否存在
unless (-e $logfile) {
    die "错误: 日志文件 '$logfile' 不存在\n";
}

# 统计错误
my $error_count = 0;
my @error_lines;

open(my $fh, '<', $logfile) or die "无法打开文件 '$logfile': $!\n";

while (my $line = <$fh>) {
    if ($line =~ /\b$error_keyword\b/i) {
        $error_count++;
        push @error_lines, $line;
    }
}

close($fh);

# 生成随机文件名
my $timestamp = localtime->strftime('%Y%m%d_%H%M%S');
my $random_suffix = int(rand(9000)) + 1000;  # 4位随机数
my $output_file = "error_stats_${timestamp}_${random_suffix}.pl";

# 创建输出脚本
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!\n";

print $out_fh <<'HEADER';
#!/usr/bin/perl
use strict;
use warnings;

# 错误统计结果
my %stats = (
HEADER

print $out_fh "    'logfile' => '$logfile',\n";
print $out_fh "    'error_keyword' => '$error_keyword',\n";
print $out_fh "    'total_errors' => $error_count,\n";
print $out_fh "    'error_lines' => [\n";

foreach my $line (@error_lines) {
    chomp $line;
    # 转义特殊字符
    $line =~ s/\\/\\\\/g;
    $line =~ s/'/\\'/g;
    print $out_fh "        '$line',\n";
}

print $out_fh "    ]\n";
print $out_fh ");\n\n";

print $out_fh <<'FOOTER';

# 打印统计信息
print "=" x 60 . "\n";
print "日志错误统计报告\n";
print "=" x 60 . "\n";
print "日志文件: $stats{logfile}\n";
print "错误关键字: $stats{error_keyword}\n";
print "总错误数: $stats{total_errors}\n";
print "=" x 60 . "\n\n";

if ($stats{total_errors} > 0) {
    print "前10条错误记录:\n";
    print "-" x 60 . "\n";
    for (my $i = 0; $i < scalar @{$stats{error_lines}} && $i < 10; $i++) {
        print "$i: $stats{error_lines}[$i]\n";
    }
}
print "\n";

FOOTER

close($out_fh);

# 设置可执行权限
chmod 0755, $output_file;

print "统计完成!\n";
print "错误总数: $error_count\n";
print "结果已保存到: $output_file\n";
