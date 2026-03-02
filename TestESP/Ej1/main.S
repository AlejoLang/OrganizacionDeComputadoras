.globl _start

.section .vectors, "ax"
_start:
    j main

.section .data
input: .word 10, 20, 30, 40, 50, 60, 70, 80, -1
buffer: .space 36

.section .text
main:
    la s0, input
    la s1, buffer
    j loop
loop:
    bgt x0, t1, end # if x0 > t0 then end
    lw t1, 0(s0) 
    sw t1, 0(s1) 
    addi s0, s0, 4
    addi s1, s1, 4 
    j loop

end:

