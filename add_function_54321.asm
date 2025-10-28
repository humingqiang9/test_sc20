section .text
    global add_numbers

; Function to add two numbers
; Parameters: 
;   eax = first number
;   ebx = second number
; Returns:
;   eax = sum of the two numbers
add_numbers:
    add eax, ebx    ; Add ebx to eax, result stored in eax
    ret             ; Return to caller