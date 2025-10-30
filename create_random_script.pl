#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 生成随机文件名
sub generate_random_name {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

# 读取原始脚本内容
my $original_script = <<'EOF';
#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [错误模式]\n";
    print "示例: $0 /var/log/app.log\n";
    print "示例: $0 /var/log/app.log 'ERROR'\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_pattern = $ARGV[1] || 'error|ERROR|Error|failed|Failed|FAILED|exception|Exception|EXCEPTION|critical|Critical|CRITICAL';

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";

my $error_count = 0;
my @error_lines = ();
my @error_types = ();

print "开始解析日志文件: $log_file\n";
print "错误模式: $error_pattern\n\n";

# 逐行读取文件
while (my $line = <$fh>) {
    chomp $line;
    
    # 检查是否包含错误模式
    if ($line =~ /($error_pattern)/gi) {
        $error_count++;
        push @error_lines, $line;
        
        # 提取错误类型
        my $error_type = $1;
        push @error_types, $error_type if $error_type;
    }
}

close($fh);

# 统计错误类型
my %error_type_count;
foreach my $type (@error_types) {
    $error_type_count{$type}++;
}

# 输出结果
print "解析完成！\n";
print "总错误数: $error_count\n\n";

if ($error_count > 0) {
    print "错误类型统计:\n";
    foreach my $type (sort keys %error_type_count) {
        print "  $type: $error_type_count{$type}\n";
    }
    
    print "\n前10个错误行示例:\n";
    my $example_count = 0;
    foreach my $error_line (@error_lines) {
        last if $example_count >= 10;
        print "  $error_line\n";
        $example_count++;
    }
    
    if (@error_lines > 10) {
        print "  ... 还有 " . (@error_lines - 10) . " 个错误行\n";
    }
} else {
    print "未发现错误。\n";
}

print "\n脚本执行完成。\n";
EOF

# 生成随机文件名
my $random_filename = generate_random_name();

# 写入随机命名的文件
open(my $out_fh, '>', $random_filename) or die "无法创建文件 '$random_filename': $!";
print $out_fh $original_script;
close($out_fh);

print "Perl脚本已保存到随机命名的文件: $random_filename\n";
print "该脚本可以用来解析日志文件并统计错误次数。\n";