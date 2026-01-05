#include "framebuffer.h"

static char *fb = (char *) FB_BASE_ADDRESS;

void fb_move_cursor(unsigned short pos) {
  outb(FB_COMMAND_PORT, FB_HIGH_BYTE_COMMAND);
  outb(FB_DATA_PORT, ((pos >> 8) & 0x00FF));
  outb(FB_COMMAND_PORT, FB_LOW_BYTE_COMMAND);
  outb(FB_DATA_PORT, pos & 0x00FF);
}


void put_char(unsigned int i, char c, unsigned char fg, unsigned char bg){
    fb[i] = c;
    fb[i + 1] = ((fg & 0x0F) << 4) | (bg & 0x0F);
}

void print(char* buf) {
    int i = 0;
    
    for(char* c = buf; *c != '\0'; c++) {
        put_char(i, *c, FB_GREEN, FB_DARK_GREY);

        i += 2;
    }
}