// ____ source file
// assemble: g++ ____.s -g -o ____
// ( -g is optional for generating debug info )

.global hello

.align 4
.section .rodata
// all constant data goes here
hello_world: .asciz "Hello from asm!\n"

.align 4
.section .bss
// All uninitialized data here

.align 4
.section .data
// Non constant and initialized data goes here
.text
.align 4
/// function: hello
/// input: NA
/// return: just prints a message
.align 4
hello:
	push {lr}

	// assembly program here
    ldr r0, =hello_world
    bl printf

	mov r0, #0 // return code for your program (must be 8 bits)
	pop {pc}
