#include "framebuffer.h"
#include "serial_port.h"
#include "segmentation.h"
#include "keyboard.h"
#include "interrupts.h"
#include "multiboot.h"


void kmain(multiboot_info_t* mbinfo /* EBX */) {
    segments_install_gdt();
    interrupts_install_idt();
    asm volatile("sti");

    if (mbinfo->mods_count == 1) {
        module_t* modules = (module_t*) mbinfo->mods_addr;
        void (*entry)(void) = (void*) modules->mod_start;
        entry();
    }
}