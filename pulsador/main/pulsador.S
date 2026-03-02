.section .text
.global gpio_config_asm
.global gpio_get_state_asm
.global gpio_set_state_asm

.equ GPIO_BASE_ADDRESS,     0x60004000
.equ GPIO_ENABLE_REG,       0x0020
.equ GPIO_OUT_W1TS_REG,     0x0008
.equ GPIO_OUT_W1TC_REG,     0x000C
.equ GPIO_IN_REG,            0x003C

# gpio_config(int pin, int mode)
# mode 0 = input, 1 = output
gpio_config_asm:
    li t3, 19
    bgt a0, t3, reterr
    blt a0, x0, reterr
    li t0, GPIO_BASE_ADDRESS
    addi t0, t0, GPIO_ENABLE_REG
    lw t1, 0(t0)
    li t2, 1
    sll t2, t2, a0
    or t1, t1, a1
    sw t1, 0(t0)
    li a0, 0
    ret

# gpio_set_state(int pin, int value)
# value in (0, 1)
gpio_set_state_asm:
    li t3, 19
    bgt a0, t3, reterr
    blt a0, x0, reterr
    li t0, GPIO_BASE_ADDRESS
    beqz a1, clearpin
    addi t0, t0, GPIO_OUT_W1TS_REG
    li t1, 1
    sll t1, t1, a0
    sw t1, 0(t0)
    li a0, 0
    ret

clearpin:
    addi t0, t0, GPIO_OUT_W1TC_REG
    li t1, 1
    sll t1, t1, a0
    sw t1, 0(t0)
    li a0, 0
    ret

# gpio_get_state(int pin)   
gpio_get_state_asm:
    li t3, 19
    bgt a0, t3, reterr
    blt a0, x0, reterr
    li t0, GPIO_BASE_ADDRESS
    addi t0, t0, GPIO_IN_REG
    lw t1, 0(t0)
    li t2, 1
    sll t2, t2, a0
    and t1, t1, t2
    srl a0, t1, a0
    ret

reterr: 
    li a0, 1
    ret
