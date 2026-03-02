.data
  init_msg:            .asciz "\r\n=== CONTROL LEDs UART0 ===\r\n1=Led1, 2=Led2, 0=Apagar\r\n> "
  mensaje_desconocido: .asciz "? Comando invalido\r\n> "
  mensaje_led1:        .asciz "LED1 ON\r\n> "
  mensaje_led2:        .asciz "LED2 ON\r\n> "
  mensaje_leds_off:    .asciz "LEDs OFF\r\n> "

.text
.equ UART_BASE,           0x60000000
.equ UART_FIFO_REG,       (UART_BASE + 0x0000)
.equ UART_STATUS_REG,     (UART_BASE + 0x001C)

.equ GPIO_BASE,           0x60004000
.equ GPIO_ENABLE_ADDRESS, (GPIO_BASE + 0x0020)
.equ GPIO_OUT_W1TS_REG,   (GPIO_BASE + 0x0008)
.equ GPIO_OUT_W1TC_REG,   (GPIO_BASE + 0x000C)

.equ GPIO2_MASK,          (1 << 2)
.equ GPIO3_MASK,          (1 << 3)

.global app_ma

app_ma:
  call configurar_gpio
  call main_loop
  ebreak

configurar_gpio:
  li t0, GPIO_ENABLE_ADDRESS
  li t1, GPIO2_MASK
  li t2, GPIO3_MASK
  or t3, t1, t2
  sw t3, 0(t0)
  la a0, init_msg
  call uart_puts
  ret

uart_puts:
  addi sp, sp, -12
  sw ra, 0(sp)
  sw s0, 4(sp)
  sw s1, 8(sp)
  mv s0, a0
  lb a0, 0(s0)
  j uart_puts_loop

uart_puts_loop:
  call vTaskDelay_wrapper
  beq a0, x0, end_puts_loop
  call uart_send
  addi s0, s0, 1
  lb a0, 0(s0)
  j uart_puts_loop

end_puts_loop:
  lw ra, 0(sp)
  lw s0, 4(sp)
  lw s1, 8(sp)
  addi sp, sp, 12
  ret

uart_send:
  call vTaskDelay_wrapper
  li t0, UART_STATUS_REG
  lw t1, 0(t0)
  srli t2, t1, 16
  andi t2, t2, 0xFF
  li t3, 128
  blt t2, t3, uart_send
  li t0, UART_FIFO_REG
  sb a0, 0(t0) 
  ret

uart_recieve:
  li t0, UART_STATUS_REG
  lw t1, 0(t0)
  li t2, 0x8000
  or t3, t2, t1
  beq t3, x0, end_recieve_no_data
  li t0, UART_FIFO_REG
  lw t1, 0(t0)
  mv a0, t1
  ret

end_recieve_no_data:
  li a0, 0
  ret

encender_led:
  li t0, GPIO_OUT_W1TS_REG
  sw a0, 0(t0)
  ret
apagar_led:
  li t0, GPIO_OUT_W1TC_REG
  sw a0, 0(t0)
  ret

main_loop:
  call vTaskDelay_wrapper
  call uart_recieve
  beq a0, x0, main_loop
  call procesar_comando
  j main_loop

procesar_comando:
  addi sp, sp, -8
  sw ra, 0(sp)
  sw a0, 4(sp)
  call uart_send
  lw a0, 4(sp)
  li t0, 0x31
  beq a0, t0, comando_led1
  li t0, 0x32
  beq a0, t0, comando_led2
  li t0, 0x30
  beq a0, t0, comando_apagar
  la a0, mensaje_desconocido
  call uart_puts
  ret

comando_led1:
  li a0, GPIO2_MASK
  call encender_led
  la a0, mensaje_led1
  call uart_puts
  j procesar_fin  

comando_led2:
  li a0, GPIO3_MASK
  call encender_led
  la a0, mensaje_led2
  call uart_puts
  j procesar_fin  

comando_apagar:
  li a0, GPIO2_MASK
  li t0, GPIO3_MASK
  or a0, a0, t0
  call apagar_led
  la a0, mensaje_leds_off
  call uart_puts
  j procesar_fin  

procesar_fin:
  lw a0, 4(sp)
  lw ra, 0(sp)
  ret

vTaskDelay_wrapper:
  addi sp, sp, -8
  sw ra, 0(sp)
  sw a0, 4(sp)
  li a0, 10            # 1 tick de delay
  call vTaskDelay
  lw ra, 0(sp)
  lw a0, 4(sp)
  addi sp, sp, 8
  ret