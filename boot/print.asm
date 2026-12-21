[bits 16]
;data is stored in bx
print:
    pusha

print_loop:
    mov al, [bx]
    cmp al, 0   ;if it's the end of line
    je done_print   ;jump to end

    mov ah, 0x0e
    int 0x10

    add bx, 1   ;moving to next memory address to reach next char
    jmp print_loop  ;all again

done_print: 
    popa
    ret

print_nl:   ;func to print new line char
    pusha
    mov ah, 0x0e
    mov al, 0x0a    ;newline char
    int 0x10
    mov al, 0x0d    ;carriage return
    int 0x10
    popa
    ret
