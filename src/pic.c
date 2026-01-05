#include "io.h"
#include "pic.h"

// Acknowledging a PIC interrupt is done by sending the byte 0x20 to the PIC that raised the interrupt
void pic_acknowledge(unsigned int interrupt) {
    if (interrupt < PIC_1_OFFSET || interrupt > PIC_2_END) {
        return;
    }

    // Se veio do PIC escravo, avisa ele primeiro
    if (interrupt >= PIC_2_OFFSET) {
        outb(PIC_2_COMMAND_PORT, PIC_ACKNOWLEDGE);
    }

    // SEMPRE avisar o PIC mestre
    outb(PIC_1_COMMAND_PORT, PIC_ACKNOWLEDGE);
}

/*
arguments:
	offset1 - vector offset for master PIC
	offset2 - same for second PIC
*/
void pic_remap(int offset1, int offset2) {
    /* Activate configuratiom mode */
	outb(PIC_1_COMMAND, PIC_ICW1_INIT + PIC_ICW1_ICW4);	// starts the initialization sequence (in cascade mode)
	outb(PIC_2_COMMAND, PIC_ICW1_INIT + PIC_ICW1_ICW4);

    /* Define where to initialize interrupts. */
	outb(PIC_1_DATA, offset1);				// ICW2: Master PIC vector offset
	outb(PIC_2_DATA, offset2);				// ICW2: Slave PIC vector offset

    /* Say how the master PIC and slave PIC has connected */
	outb(PIC_1_DATA, 4);					// ICW3: tell Master PIC that there is a slave PIC at IRQ2 (0000 0100)
	outb(PIC_2_DATA, 2);					// ICW3: tell Slave PIC its cascade identity (0000 0010)

    /* Put the PIC in 8086 mode.
     Necessário para funcionar corretamente em PCs modernos.
    */
	outb(PIC_1_DATA, PIC_ICW4_8086);
	outb(PIC_2_DATA, PIC_ICW4_8086);

    // Setup Interrupt Mask Register (IMR)
	outb(PIC_1_DATA, 0xFD); // 1111 1101 - Enable IRQ 1 only (keyboard).
	outb(PIC_2_DATA, 0xFF);

    asm("sti");
}