global segments_load_gdt
global segments_load_registers

segments_load_gdt:
    lgdt [esp + 4] ; lgdt(Load Global Descriptor)

; 0x10 = kernel data; 0x08 = kernel code 

; 0x10 é o índice 2 da GDT
; entrada do Kernel Data Segment
; com privilégio 0 (kernel)
; é o segmento de DADOS do kernel
segments_load_registers:
	mov ax, 0x10
	mov ds, ax ; 0x10 - an offset into GDT for the third (kernel data segment) record.
	mov ss, ax
	mov es, ax
	mov fs, ax
	mov gs, ax
	jmp 0x08:flush_cs

flush_cs:
	ret