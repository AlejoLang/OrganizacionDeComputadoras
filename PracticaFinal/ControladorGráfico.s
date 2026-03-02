.equ H_VISIBLE, 640
.equ H_FP, 16
.equ H_SYNC, 96
.equ H_BP, 48
.equ H_TOTAL, (H_VISIBLE + H_FP + H_SYNC + H_BP)
.equ V_VISIBLE, 480
.equ V_FP, 10
.equ V_SYNC, 2
.equ V_BP, 33
.equ V_TOTAL, (V_VISIBLE + V_FP + V_SYNC + V_BP)

.equ SCREEN_PIXEL, 0xEFFE
.equ SCREEN_SIGNALS, 0xEFFF
.equ VIDEO_MEM, 0xF000

.text
.globl _start

_start:
    addi sp, sp, -8
    sw s0, 0(sp)
    sw s1, 0(sp)
    li s0, 0    # Contador horizontal
    li s1, 0    # Contador vertical

main_loop: 
   blt s0, H_VISIBLE, check_v
   j no_video
check_v:
    blt s1, V_VISIBLE, display_pixel
no_video:
    j check_h_sync

check_h_sync:
    li t0, H_VISIBLE + H_FP
    li t1, H_VISIBLE + H_FP + H_SYNC
    beq s0, t0, activate_h_sync
    beq s0, t1, deactivate_h_sync
    j check_v_sync
activate_h_sync:
    li t0, SCREEN_SIGNALS
    lw t1, 0(t0)
    ori t1, t1, 1;
    sw t1, 0(t0)
    j check_v_sync
deactivate_h_sync:
    li t0, SCREEN_SIGNALS
    lw t1, 0(t0)
    li t2, 0xFFFE
    and t1, t1, t2
    sw t1, 0(t0)
    j check_v_sync

check_v_sync:
    li t0, V_VISIBLE + V_FP
    li t1, V_VISIBLE + V_FP + V_SYNC
    beq s1, t0, activate_v_sync
    beq s1, t1, deactivate_v_sync
    j increment_h
activate_v_sync:
    li t0, SCREEN_SIGNALS
    lw t1, 0(t0)
    ori t1, t1, 2;
    sw t1, 0(t0)
    j increment_h
deactivate_v_sync:
    li t0, SCREEN_SIGNALS
    lw t1, 0(t0)
    li t2, 0xFFFD
    and t1, t1, t2
    sw t1, 0(t0)
    j increment_h

display_pixel:
    li t0, H_VISIBLE
    mul t1, s1, t0
    add t2, t1, s0
    addi t3, t2, VIDEO_MEM
    lw t0, 0(t3)
    li t1, SCREEN_PIXEL
    sw t0, 0(t1)

increment_h:
    addi s0, s0, 1
    blt s0, H_TOTAL, main_loop
    li s0, 0
    addi s1, s1, 1
    blt s1, V_TOTAL, main_loop
    li s1, 0
    j main_loop