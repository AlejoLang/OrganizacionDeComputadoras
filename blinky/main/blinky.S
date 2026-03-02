.section .text
.global gpio_config_asm
.global gpio_on_asm
.global gpio_off_asm

.equ GPIO_BASE_ADDRESS,     0x60004000
.equ GPIO_ENABLE_ADDRESS,   0x0020
.equ GPIO_OUT_REG,          0x0004
.equ GPIO_OUT_W1TS_REG,     0x0008
.equ GPIO_OUT_W1TC_REG,     0x000C
.equ GPIO1_MASK,            (1 << 1)

gpio_config_asm:
    li t0, GPIO_BASE_ADDRESS
    addi t0, t0, GPIO_ENABLE_ADDRESS
    li t1, GPIO1_MASK
    sw t1, 0(t0)
    mv a0, t0
    ret

# Seguro, W1TS setea en 1 solo la máscara y deja el resto sin modificar
# Si se usa OUT_REG se tiene que leer los pines activos para no sobreescribirlos con el nuevo valor
gpio_on_asm:
    li t0, GPIO_BASE_ADDRESS
    addi t0, t0, GPIO_OUT_W1TS_REG
    li t1, GPIO1_MASK
    sw t1, 0(t0)
    mv a0, t0
    ret 

# Lo mismo, se puede usar W1TC para hacerlo seguro y no modificar OUT_REG
gpio_off_asm:
    li t0, GPIO_BASE_ADDRESS
    addi t0, t0, GPIO_OUT_W1TC_REG
    li t1, GPIO1_MASK
    sw t1, 0(t0)
    mv a0, t0
    ret
