; x86汇编程序 - 使用寄存器进行算术运算
section .data
    val1 dd 15          ; 第一个值
    val2 dd 25          ; 第二个值
    val3 dd 30          ; 第三个值
    sum_result dd 0     ; 存储和的结果

section .text
    global _start

_start:
    ; 将值加载到寄存器中进行计算
    mov eax, [val1]     ; 将val1加载到eax
    mov ebx, [val2]     ; 将val2加载到ebx
    mov ecx, [val3]     ; 将val3加载到ecx
    
    ; 计算三个数的和
    add eax, ebx        ; eax = eax + ebx
    add eax, ecx        ; eax = eax + ecx (现在eax包含三个数的和)
    
    ; 将结果保存到内存
    mov [sum_result], eax   ; 保存最终结果
    
    ; 程序退出
    mov eax, 1          ; sys_exit系统调用号
    xor ebx, ebx        ; 退出状态码
    int 0x80            ; 调用内核