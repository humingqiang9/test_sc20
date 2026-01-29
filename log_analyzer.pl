#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 日志分析器 - 统计错误次数

# 配置部分
my $log_file = shift @ARGV || 'application.log';  # 从命令行参数获取日志文件，默认为application.log
my $error_pattern = qr/ERROR|error|Error|ERR|err|Exception|exception|FAILED|Failed|failed/i;  # 错误匹配模式

# 错误统计哈希
my %error_counts;
my $total_errors = 0;
my $total_lines = 0;

# 主函数
sub main {
    my $logfile = shift;
    
    print "开始分析日志文件: $logfile\n";
    
    # 检查文件是否存在
    unless (-e $logfile) {
        print "警告: 日志文件 '$logfile' 不存在。\n";
        print "使用示例: perl $0 /path/to/logfile.log\n";
        return 1;
    }
    
    # 打开并读取日志文件
    open(my $fh, '<', $logfile) or do {
        print "错误: 无法打开文件 '$logfile': $!\n";
        return 1;
    };
    
    my $line_number = 0;
    while (my $line = <$fh>) {
        $line_number++;
        $total_lines++;
        
        # 检测错误
        if ($line =~ /$error_pattern/) {
            $total_errors++;
            
            # 提取错误类型
            my $error_type = extract_error_type($line);
            $error_counts{$error_type}++;
            
            # 可选: 显示详细错误信息
            # print "  Line $line_number: $line";
        }
    }
    
    close($fh);
    
    # 输出统计结果
    print "\n" . "=" x 60 . "\n";
    print "日志分析报告\n";
    print "=" x 60 . "\n";
    print "总行数: $total_lines\n";
    print "错误总数: $total_errors\n";
    print "=" x 60 . "\n";
    
    # 按错误类型分类统计
    print "\n按错误类型分类:\n";
    print "-" x 40 . "\n";
    
    # 排序输出（按出现次数降序）
    foreach my $type (sort { $error_counts{$b} <=> $error_counts{$a} } keys %error_counts) {
        my $count = $error_counts{$type};
        my $percentage = $total_errors > 0 ? sprintf("%.2f", ($count / $total_errors) * 100) : 0;
        printf "  %-30s: %5d (%5s%%)\n", $type, $count, $percentage;
    }
    
    print "\n" . "=" x 60 . "\n";
    
    return 0;
}

# 提取错误类型
sub extract_error_type {
    my $line = shift;
    
    # 尝试从日志行中提取错误类型
    if ($line =~ /\b(EXCEPTION|Exception|exception)\b/i) {
        return 'Exception';
    } elsif ($line =~ /\b(ERROR|Error|error|ERR|Err|err)\b/i) {
        return 'Error';
    } elsif ($line =~ /\b(FAILED|Failed|failed)\b/i) {
        return 'Failed';
    } elsif ($line =~ /\b(WARN|Warn|warning|WARNING|Warning)\b/i) {
        return 'Warning';
    } else {
        return 'Other';
    }
}

# 生成统计结果报告
sub generate_report {
    my $report_file = shift || 'error_report.txt';
    
    open(my $fh, '>', $report_file) or die "无法创建报告文件: $!\n";
    
    print $fh "日志分析报告\n";
    print $fh "生成时间: " . scalar(localtime) . "\n";
    print $fh "=" x 60 . "\n\n";
    print $fh "总行数: $total_lines\n";
    print $fh "错误总数: $total_errors\n\n";
    print $fh "按错误类型分类:\n";
    print $fh "-" x 40 . "\n";
    
    foreach my $type (sort { $error_counts{$b} <=> $error_counts{$a} } keys %error_counts) {
        my $count = $error_counts{$type};
        my $percentage = $total_errors > 0 ? sprintf("%.2f", ($count / $total_errors) * 100) : 0;
        print $fh sprintf("  %-30s: %5d (%5s%%)\n", $type, $count, $percentage);
    }
    
    close($fh);
    print "\n报告已保存到: $report_file\n";
}

# 示例：创建示例日志文件用于测试
sub create_sample_log {
    my $sample_file = 'sample_log.txt';
    
    open(my $fh, '>', $sample_file) or die "无法创建示例日志: $!\n";
    
    print $fh "2024-01-15 10:00:01 [INFO] Application started\n";
    print $fh "2024-01-15 10:00:02 [INFO] Loading configuration\n";
    print $fh "2024-01-15 10:00:03 [ERROR] Failed to connect to database\n";
    print $fh "2024-01-15 10:00:04 [WARN] Retrying connection...\n";
    print $fh "2024-01-15 10:00:05 [ERROR] Connection timeout\n";
    print $fh "2024-01-15 10:00:06 [INFO] Retry successful\n";
    print $fh "2024-01-15 10:00:07 [ERROR] Exception in module X\n";
    print $fh "2024-01-15 10:00:08 [INFO] Processing request\n";
    print $fh "2024-01-15 10:00:09 [FAILED] Validation failed for input\n";
    print $fh "2024-01-15 10:00:10 [INFO] Application shutdown\n";
    
    close($fh);
    print "示例日志已创建: $sample_file\n\n";
}

# 执行主程序
if (!caller) {
    # 创建示例日志
    create_sample_log() unless -e $log_file;
    
    # 运行分析
    my $exit_code = main($log_file);
    
    # 生成报告
    my $timestamp = localtime;
    $timestamp =~ s/[^\w]/_/g;
    my $report_file = "error_report_${timestamp}.txt";
    generate_report($report_file);
    
    exit $exit_code;
}

1;
__END__

=pod

=head1 NAME

log_analyzer.pl - 日志文件错误统计分析工具

=head1 SYNOPSIS

    perl log_analyzer.pl [logfile]

=head1 DESCRIPTION

此脚本用于解析日志文件并统计错误出现次数。

=head1 OPTIONS

=over 4

=item logfile

要分析的日志文件路径（可选，默认为 application.log）

=back

=head1 EXAMPLES

    perl log_analyzer.pl                    # 使用默认日志文件
    perl log_analyzer.pl /var/log/app.log   # 指定日志文件路径

=cut
