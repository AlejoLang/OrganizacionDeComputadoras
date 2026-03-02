# Calcular el cuadrado de un entero positivo n como la suma de los n impares anteriores
# 3^2 = 1 + 3 + 5 = 9
.text
calc_cuad:
    li t0, 1 # Iterador para los n primeros impares
    li t1, 1 # Impar a sumar
    j calc_cuad_loop

calc_cuad_loop:
    add t2, t2, t1 # Acumular la suma en t2
    bge t0, a0, end_calc_cuad_loop # Si se itero por los n impares se retorna
    addi t0, t0, 1 # Se aumenta el iterador
    addi t1, t1, 2 # Se pasa al siguiente impar
    j calc_cuad_loop # Se vuelve al bucle

end_calc_cuad_loop:
    mv a1, t2    # Se guarda en a1 el argumento de retorno
    ret