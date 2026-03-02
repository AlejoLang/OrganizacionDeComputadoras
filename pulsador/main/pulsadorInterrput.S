.section .text
.global config_gpio_interrput
.equ GPIO_BASE_ADDRESS,         0x60004000
.equ GPIO_ENABLE_W1TS_REG,      (GPIO_BASE_ADDRESS + 0x0024)
.equ GPIO_ENABLE_W1TC_REG,      (GPIO_BASE_ADDRESS + 0x0028)
.equ GPIO_OUT_W1TS_REG,         (GPIO_BASE_ADDRESS + 0x0008)
.equ GPIO_OUT_W1TC_REG,         (GPIO_BASE_ADDRESS + 0x000C)

.equ GPIO_STATUS_REG,           (GPIO_BASE_ADDRESS + 0x0044)
.equ GPIO_STATUS_W1TC_REG,      (GPIO_BASE_ADDRESS + 0x004C)
.equ GPIO_PCPU_INT_REG,         (GPIO_BASE_ADDRESS + 0x005C)

.equ ITR_MAP_BASE_ADDRESS,                  0x6000F000
.equ INTERRUPT_CORE0_CPU_INT_ENABLE_REG,    (ITR_MAP_BASE_ADDRESS + 0x0104)
.equ  INTERRUPT_CORE0_CPU_INT_CLEAR_REG,    (ITR_MAP_BASE_ADDRESS + 0x010C)
.equ  INTERRUPT_CORE0_CPU_INT_TYPE_REG,     (ITR_MAP_BASE_ADDRESS + 0x0108)
.equ CPU_INT_ID,                            10

# (int inputPinNum`lwwl1TC, outputPinNumber)
config_gpio_interrput:
    li t0, 1
    sll t1, t0, a0 # Mask for input
    sll t2, t0, a1 # Mask for output
    li t3, GPIO_ENABLE_W1TS_REG
    sw t1, 0(t3)
    li t4, GPIO_ENABLE_W1TC_REG
    sw t2, 0(t4)
    li t0, CPU_INT_ID
    li t1, INTERRUPT_CORE0_CPU_INT_ENABLE_REG
    sw t0, 0(t1)
    li t1, INTERRUPT_CORE0_CPU_INT_TYPE_REG
    li t0, 1
    sw t0, 0(t1)

# (int inputPinNum, outputPinNumber)
gpio_isr:
    li t2, 1
    li t0, GPIO_STATUS_REG
    lw t1, 0(t0)
    sll t2, t2, a0
    and t3, t1, t2
    beq t3, x0, end_isr
    li t0, GPIO_PCPU_INT_REG
    lw t1, 0(t0)
    bne t1, t2, end_isr
    li t4, GPIO_ENABLE_W1TS_REG
    li t5, 1
    sll t5, t5, a1
    sw t5, 0(t4)
    li t6, GPIO_STATUS_W1TC_REG
    sw t5, 0(t6)
    li t0, INTERRUPT_CORE0_CPU_INT_CLEAR_REG
    li t1, 0x400
    sw t1, 0(t0)
    
end_isr:    
    mret