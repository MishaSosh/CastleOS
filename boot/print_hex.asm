[bits 16]
;data stored in dx
print_hex:
    pusha
    mov cx, 0   ;counter

print_hex_loop:
    cmp cx, 4   ;hexadecimal numbers in 16-bit mode have 4 chars 
    je done_hex

    mov ax, dx
    and ax, 0x000F  ;masking first 3 to zeros 0x1234 -> 0x0004
                    ;0x1234  0001 0010 0011 0100
                    ;0x000F  0000 0000 0000 1111
                    ;and     0000 0000 0000 0100

    add ax, 0x0030  ;adding 30 to reach numbers in ASCII table  
    cmp ax, 0x0039  ;if out of number range it's letter
    jle step2

    add ax, 7       ;adding 7 to reach letter in ASCII table

step2:
    mov bx, string_hex + 5  ;reaching the end of line
    sub bx, cx              ;back to needed place
    mov [bx], al            ;writing data to string
    ror dx, 4               ;placing next char to work with it
                            ;0x1234 0001 0010 0011 0100
                            ;ror    0100 0001 0010 0011
    add cx, 1   ;next cycle
    jmp print_hex_loop

done_hex:
    mov bx, string_hex
    call print
    popa
    ret

string_hex:
    db '0x0000', 0
