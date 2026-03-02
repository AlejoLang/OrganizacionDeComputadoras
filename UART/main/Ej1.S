#   Implementa un programa que reciba caracteres por UART0 y los envíe de vuelta
# (eco), controlando dos LEDs según el tipo de carácter recibido.
#   ○ Requisitos:
#     ■ LED Verde (GPIO2): Se enciende cuando se recibe una letra
#     mayúscula (A-Z)
#     ■ LED Rojo (GPIO3): Se enciende cuando se recibe una letra
#     minúscula (a-z)
#     ■ Ambos LEDs se apagan cuando se recibe un número (0-9)
#     ■ Eco: El sistema debe reenviar el mismo carácter recibido
#     ■ Mensaje inicial: "Sistema Eco Listo" al iniciar

.global app_config
.global start_reciever
.data
  start_msg: .ascii "Sistema Eco Listo"

.text
.equ GPIO_BASE,             0x60004000
.equ GPIO_ENABLE_ADDRESS,   (GPIO_BASE + 0x0020)
.equ GPIO_OUT_REG,          (GPIO_BASE + 0x0004)
.equ GPIO_OUT_W1TS_REG,     (GPIO_BASE + 0x0008)
.equ GPIO_OUT_W1TC_REG,     (GPIO_BASE + 0x000C)
.equ GPIO_VERDE_MASK,       (1 << 2)
.equ GPIO_ROJO_MASK,       (1 << 3)

.equ UART_BASE,       0x60000000
.equ UART_FIFO_REG,   (UART_BASE + 0x0000)
.equ UART_STATUS_REG, (UART_BASE + 0x001C)

app_config:
  li t0, GPIO_ENABLE_ADDRESS;
  li t1, GPIO_VERDE_MASK
  li t2, GPIO_ROJO_MASK
  la t4, start_msg
  or t3, t1, t2
  sw t3, 0(t0)
  lw t0, 0(t4)
  j send_start_msg

send_start_msg:
  lw t5, 4(t4)
  beq t0, x0, end_start
  mv a0, t4
  call uart_send_char
  addi t4, t4, 4
  mv t0, t5
  j send_start_msg

end_start:
  ret
 
uart_send_char:
  li t0, UART_STATUS_REG
  lw t1, 0(t0)
  li t2, 0x8000000
  and t3, t1, t2
  bne t3, x0, uart_send_char
  li t2, 0x03FF0000 
  and t3, t1, t2
  beq t3, t2, uart_send_char
  li t0, UART_FIFO_REG
  lw a0, 0(t0)
  ret

uart_recieve:
  addi sp, sp, -12
  sw t0, 0(sp)
  sw t1, 4(sp)
  sw t2, 8(sp)
  
  li t0, UART_STATUS_REG
  lw t1, 0(t0)
  
  # Check RXFIFO_CNT (bits 8-17)
  srli t2, t1, 8           # Shift right by 8
  andi t2, t2, 0x3FF       # Mask to 10 bits
  beqz t2, uart_no_data    # If count == 0, no data
  
  # Read character from FIFO
  li t0, UART_FIFO_REG
  lw a0, 0(t0)
  andi a0, a0, 0xFF        # Mask to 8 bits
  
  lw t0, 0(sp)
  lw t1, 4(sp)
  lw t2, 8(sp)
  addi sp, sp, 12
  ret

uart_no_data:
  li a0, 0
  lw t0, 0(sp)
  lw t1, 4(sp)
  lw t2, 8(sp)
  addi sp, sp, 12
  ret


start_reciever:
  li s0, GPIO_ROJO_MASK
  li s1, GPIO_VERDE_MASK
  li s2, GPIO_OUT_W1TC_REG
  li s3, GPIO_OUT_W1TS_REG
  j reciever_loop

reciever_loop:
  call uart_recieve
  beq a0, x0, reciever_loop
  call uart_send_char
  li t0, 9
  blt a0, t0, num
  li t0, 90
  blt a0, t0, prob_may
  li t0, 122
  blt a0, t0, prob_min
  j reciever_loop

num:
  or t0, s0, s1
  lw t0, 0(s2)
  j reciever_loop

prob_may:
  li t0, 65
  blt a0, t0, reciever_loop
  lw s1, 0(s3)
  j reciever_loop

prob_min:
  li t0, 97
  blt a0, t0, reciever_loop
  lw s0, 0(s3)
  j reciever_loop
