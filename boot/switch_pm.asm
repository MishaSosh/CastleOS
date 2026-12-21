[bits 16]
switch_to_pm:
    cli  ;disable BIOS interrupts
    lgdt [gdt_descriptor]  ;load GDT descriptor
                           ;lgdt - load GDT into CPU' GDTR register
                           ;it's priveleged OS/bootloader instruction
    mov eax, cr0
    or eax, 0x1  ;set 32-bit mode in cr0 (control register)
    mov cr0, eax
    jmp CODE_SEG:init_pm  ;far jump by using a different segment

[bits 32]
init_pm:
    mov ax, DATA_SEG  ;update the segment registers
    mov ds, ax
    mov ss, ax
    mov es, ax
    mov fs, ax
    mov gs, ax

    mov ebp, 0x90000  ;udate the stack right at
                      ;the top of the free space
    mov esp, ebp

    call BEGIN_PM
