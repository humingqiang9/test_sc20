#!/usr/bin/perl
use strict;
use warnings;

# 生成随机文件名的函数
sub generate_random_name {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    
    return $random_name . ".pl";
}

# 日志解析脚本内容
my $script_content = <<'EOF';
#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [错误模式]\n";
    print "例如: $0 /var/log/system.log\n";
    print "      $0 /var/log/system.log ERROR\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_pattern = $ARGV[1] || "error|Error|ERROR|failed|Failed|FAILED|critical|Critical|CRITICAL";

# 检查日志文件是否存在
unless (-f $log_file) {
    print "错误: 日志文件 '$log_file' 不存在!\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";

# 统计错误数量
my $error_count = 0;
my @error_lines = ();

# 逐行读取文件
while (my $line = <$fh>) {
    chomp $line;
    
    # 检查是否包含错误模式
    if ($line =~ /$error_pattern/i) {
        $error_count++;
        push @error_lines, $line;
    }
}

close($fh);

# 输出结果
print "日志文件: $log_file\n";
print "错误模式: $error_pattern\n";
print "错误总数: $error_count\n";
print "\n错误详情:\n";
print "-" x 50 . "\n";

for my $i (0 .. $#error_lines) {
    print "错误 #" . ($i + 1) . ": $error_lines[$i]\n";
}

print "\n统计完成.\n";

# 如果提供了第三个参数，则将结果保存到输出文件
if (@ARGV >= 3) {
    my $output_file = $ARGV[2];
    open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";
    
    print $out_fh "日志文件: $log_file\n";
    print $out_fh "错误模式: $error_pattern\n";
    print $out_fh "错误总数: $error_count\n";
    print $out_fh "\n错误详情:\n";
    print $out_fh "-" x 50 . "\n";
    
    for my $i (0 .. $#error_lines) {
        print $out_fh "错误 #" . ($i + 1) . ": $error_lines[$i]\n";
    }
    
    close($out_fh);
    print "\n结果已保存到: $output_file\n";
}
EOF

# 生成随机文件名
my $random_filename = generate_random_name();

# 写入文件
open(my $fh, '>', $random_filename) or die "无法创建文件 '$random_filename': $!";
print $fh $script_content;
close($fh);

print "Perl脚本已生成: $random_filename\n";
print "该脚本可以用来解析日志文件并统计错误次数。\n";