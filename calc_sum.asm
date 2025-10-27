; x86汇编程序：使用寄存器计算两个数的和
section .data
    first_num dd 42       ; 第一个数字
    second_num dd 58      ; 第二个数字
    sum_result dd 0       ; 存储结果的位置

section .bss
    ; 未初始化数据段（如果需要更多空间）

section .text
    global _start

_start:
    ; 将两个数字加载到寄存器中
    mov eax, [first_num]  ; 将第一个数字加载到EAX寄存器
    mov ebx, [second_num] ; 将第二个数字加载到EBX寄存器
    
    ; 使用寄存器执行加法运算
    add eax, ebx          ; EAX = EAX + EBX，计算和
    
    ; 将结果保存到内存
    mov [sum_result], eax ; 将计算结果保存到sum_result位置
    
    ; 也可以将结果保存到其他寄存器作为备份
    mov ecx, eax          ; 将结果复制到ECX寄存器
    
    ; 程序正常退出
    mov eax, 1            ; 系统调用号1 (sys_exit)
    xor ebx, ebx          ; 设置退出状态为0 (使用异或清零)
    int 0x80              ; 调用系统内核