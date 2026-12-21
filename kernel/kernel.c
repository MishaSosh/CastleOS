#include "../drivers/ports.h"

void main() {
    port_byte_out(0x3d4, 14);
    int position = port_byte_in(0x3d5);
    position = position << 8;
    port_byte_out(0x3d4, 15);
    position += port_byte_in(0x3d5);
    int offset_from_vga = position * 2;

    char *vga = (char *) 0xb8000;
    vga[offset_from_vga] = 'X';
    vga[offset_from_vga + 1] = 0x0f;
    vga[offset_from_vga + 2] = '\n';
    vga[offset_from_vga + 3] = 0x0f;
    vga[offset_from_vga + 4] = 'X';
    vga[offset_from_vga + 5] = 0x0f;


}
