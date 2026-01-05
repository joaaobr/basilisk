#include "io.h"

#define KEYBOARD_DATA_PORT 0x60

unsigned char keyboard_read_scan_code(void) {
	return inb(KEYBOARD_DATA_PORT);
}

unsigned char keyboard_scan_code_to_ascii(unsigned char scan_code) {
	unsigned char ascii[256] = {
        0, 27, '1', '2', '3', '4', '5', '6',
        '7', '8', '9', '0', '-', '=', '\b', '\t',
        'q', 'w', 'e', 'r', 't', 'y', 'u', 'i',
        'o', 'p', '[', ']', '\n', 0, 'a', 's',
        'd', 'f', 'g', 'h', 'j', 'k', 'l', ';',
        '\'', '`', 0, '\\', 'z', 'x', 'c', 'v',
        'b', 'n', 'm', ',', '.', '/', 0, '*',
        0, ' ', 0
    };

	return ascii[scan_code];
}