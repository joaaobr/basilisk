;Generic Interrupt Handler
;
extern interrupt_handler

global interrupt_handler_33

interrupt_handler_33:
    pusha

    push dword 33        ; número da interrupção
    call interrupt_handler
    add esp, 4

    popa
    iret

%macro no_error_code_interrupt_handler 1
global interrupt_handler_%1
interrupt_handler_%1:
	push	dword 0                     ; push 0 as error code
	push	dword %1                    ; push the interrupt number
	jmp	common_interrupt_handler        ; jump to the common handler
%endmacro

%macro error_code_interrupt_handler 1
global interrupt_handler_%1
interrupt_handler_%1:
	push    dword %1                    ; push the interrupt number
	jmp     common_interrupt_handler    ; jump to the common handler
%endmacro

common_interrupt_handler:               ; the common parts of the generic interrupt handler
	; save the registers
	push    eax
	push    ebx
	push	ecx
	push	edx
	push	ebp
	push	esi
	push	edi

    ; call the C function
    call interrupt_handler

    ; restore the registers
	pop	edi
	pop	esi
	pop	ebp
	pop	edx
	pop	ecx
	pop	ebx
    pop eax

	; restore the esp
	add     esp, 8

	; return to the code that got interrupted
	iret
  no_error_code_interrupt_handler 0       ; create handler for interrupt 0
  no_error_code_interrupt_handler 1       ; create handler for interrupt 1
  no_error_code_interrupt_handler 2       ; create handler for interrupt 2
  no_error_code_interrupt_handler 3       ; create handler for interrupt 3
  no_error_code_interrupt_handler 4       ; create handler for interrupt 4
  no_error_code_interrupt_handler 5       ; create handler for interrupt 5
  no_error_code_interrupt_handler 6       ; create handler for interrupt 6
  error_code_interrupt_handler    7       ; create handler for interrupt 7
   