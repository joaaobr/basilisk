/*
    Esse script indica onde o kernel deve começar na memória e onde ele começa a executar.
*/

ENTRY(loader)                /* the name of the entry label */

/*
    ALIGN = 
*/

SECTIONS {
    . = 0x00100000;
    /* 
        Esse endereço define onde o espaço de memória inicia.
        Ele inicia em 1MB, pois antes dos 1MB a BIOS e outros programas ultilizam este espaço.
    */

    .text ALIGN (0x1000) :   /* align at 4 KB */
    {
        *(.text)             /* all text sections from all files */
    }

    .rodata ALIGN (0x1000) : /* align at 4 KB */
    {
        *(.rodata*)          /* all read-only data sections from all files */
    }

    .data ALIGN (0x1000) :   /* align at 4 KB */
    {
        *(.data)             /* all data sections from all files */
    }

    .bss ALIGN (0x1000) :    /* align at 4 KB */
    {
        *(COMMON)            /* all COMMON sections from all files */
        *(.bss)              /* all bss sections from all files */
    }
}