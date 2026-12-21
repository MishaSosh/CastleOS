[bits 16]
;dh stores numbers of sectors to read
;before using this function set bx to 0x9000 so
;es:bx = 0x0000 : 0x9000
disk_load:
    pusha
    push dx ;it's needed to compare number of
            ;read sectors after loading disk

    mov ah, 0x02    ;'0x02' = read
    mov al, dh      ;numbers of sectors to read
    mov cl, 0x02    ;setting sector to read
                    ;0x01 is boot sector, 0x02 is first availible one
    mov ch, 0x00    ;cylinder
    mov dh, 0x00    ;head

    int 0x13
    jc disk_error   ;if carry bit is activated, there is error
                    ;reading disk
    pop dx
    cmp al, dh      ;comparing number of sector read to what needed
    jne sectors_error
    popa
    ret

disk_error:
    mov bx, DISK_ERROR
    call print
    call print_nl
    mov dh, ah      ;ah stores error code
    call print_hex
    jmp disk_loop

sectors_error:
    mov bx, SECTORS_ERROR
    call print
    
disk_loop:
    jmp $

DISK_ERROR: db "Disk read error", 0
SECTORS_ERROR: db "Incorrect numbers of sectors read", 0
