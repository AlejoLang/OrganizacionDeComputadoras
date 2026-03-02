.text
.global uart_send
.global uart_recieve
.global uart_puts

.equ UART_BASE,       0x60000000
.equ UART_FIFO_REG,   (UART_BASE + 0x0000)
.equ UART_STATUS_REG, (UART_BASE + 0x001C)

uart_send:
  addi sp, sp, -16
  sw t0, 0(sp)
  sw t1, 4(sp)
  sw t2, 8(sp)
  sw ra, 12(sp)
  
  li t0, UART_STATUS_REG
  
uart_send_wait_fifo:
  lw t1, 0(t0)
  srli t2, t1, 16        
  andi t2, t2, 0x3FF       
  li t1, 128             
  bge t2, t1, uart_send_wait_fifo  
  
  li t0, UART_FIFO_REG
  andi a0, a0, 0xFF       
  sw a0, 0(t0)
  
  lw t0, 0(sp)
  lw t1, 4(sp)
  lw t2, 8(sp)
  lw ra, 12(sp)
  addi sp, sp, 16
  ret

uart_recieve:
  addi sp, sp, -12
  sw t0, 0(sp)
  sw t1, 4(sp)
  sw t2, 8(sp)
  
  li t0, UART_STATUS_REG
  lw t1, 0(t0)
  
  srli t2, t1, 8           
  andi t2, t2, 0x3FF      
  beqz t2, uart_no_data   
  
  
  li t0, UART_FIFO_REG
  lw a0, 0(t0)
  andi a0, a0, 0xFF        
  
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

uart_puts:
  addi sp, sp, -16
  sw ra, 0(sp)
  sw s0, 4(sp)
  sw s1, 8(sp)
  sw s2, 12(sp)
  
  mv s0, a0               
  
puts_loop:
  lbu s1, 0(s0)            
  beqz s1, puts_end       
  
  mv a0, s1                
  call uart_send           
  
  addi s0, s0, 1           
  j puts_loop

puts_end:
  lw ra, 0(sp)
  lw s0, 4(sp)
  lw s1, 8(sp)
  lw s2, 12(sp)
  addi sp, sp, 16
  ret