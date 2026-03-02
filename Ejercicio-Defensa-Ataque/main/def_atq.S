.text
.global sistema_autenticacion
.global verificar_password
.global funcion_privilegiada

.data
  password_correcto: .string "claveSegura"
  buffer_input: .space 12
  msg_exito: .string "Acceso permitido"
  msg_privilegio: .string "FLAG: CTF{RISC_V_Overflow}"

.text
verificar_password:
  addi sp, sp, -32
  sw ra, 28(sp)
  la a4, buffer_input
  mv a5, a2

copy_loop:
  lb a6, 0(a5)
  sb a6, 0(a4)
  addi a5, a5, 1
  addi a4, a4, 1
  bnez a6, copy_loop
  la a2, buffer_input
  la a3, password_correcto

check_loop:
  lb a4, 0(a2)
  lb a5, 0(a3)
  bne a4, a5, access_denied
  beqz a4, access_granted
  addi a2, a2, 1
  addi a3, a3, 1
  j check_loop

access_granted:
  li a2, 1
  lw ra, 28(sp)
  addi sp, sp, 32
  ret

access_denied:
  li a2, 0
  lw ra, 28(sp)
  addi sp, sp, 32
  ret

funcion_privilegiada:
  la a2, msg_privilegio
  call imprimir_cadena
  ret

sistema_autenticacion:
  addi sp, sp, -48
  sw ra, 44(sp)
  addi a2, sp, 16
  li a3, 0x41 # 01000001
  sb a3, 16(sp)
  li a3, 0
  sb a3, 17(sp) # 00000000. en sp 0100000100000000
  addi a2, sp, 16
  call verificar_password
  beqz a2, deny_access
  la a2, msg_exito
  call imprimir_cadena
  call funcion_privilegiada

deny_access:
  lw ra, 44(sp)
  addi sp, sp, 48
  ret

imprimir_cadena:
  mv a3, a2
  print_loop:
  lb a2, 0(a3)
  beqz a2, print_done
  addi a3, a3, 1
  j print_loop

print_done:
ret