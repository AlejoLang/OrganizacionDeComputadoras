# Ordenar una lista de numeros en memoria
.data
vec: .word 345, 457, 45, 67, 456, 2425, 5876, 354, 12, 23, 400, 677, 44, 2344, 1123, 56, 333, 112, 556, 444
size: .word 20

.text
main:
    la s0, vec
    la s1, size
    lw t0, 0(s1)
    mv a0, s0
    # Get end address
    addi t0, t0, -1
    li t1, 4
    mul t0, t0, t1
    add a1, a0, t0
    # Call quicksort function
    jal quicksort
    li a7, 93
    ecall

# Partition
# Takes value on higher address as pivot and moves lower values to the left / higher values to the right
# a0 = lower address of section 
# a1 = higher address of section
partition:
    # Gets pivot value and sets if on a2
    lw a2, 0(a1)
    # Sets up swap iterator
    addi a3, a0, -4
    j partitionloop

partitionloop:
    bge a0, a1, endpartitionloop
    lw a4, 0(a0)
    bge a2, a4, swap
    addi a0, a0, 4
    j partitionloop

swap:
    addi a3, a3, 4
    lw a5, 0(a3)
    sw a5, 0(a0)
    sw a4, 0(a3)
    addi a0, a0, 4
    j partitionloop

endpartitionloop:
    addi a3, a3, 4
    lw a4, 0(a3)
    lw a5, 0(a1)
    sw a4, 0(a1)
    sw a5, 0(a3)
    ret
    

# Quicksort
# a0 = Lower address of section to sort
# a1 = higher address of section to sort
quicksort: 
    blt a1, a0, end # End condition to recursion
    # Save on stack return address (since its recursive), and the parameters (partition function can modify them)
    addi sp, sp, -12
    sw ra, 8(sp) 
    sw a1, 4(sp)
    sw a0, 0(sp)
    jal partition
    # a3 now holds the pivot position
    # Set the recursive call parameters to sort [low, pivot-1]
    addi a3, a3, -4
    mv a1, a3
    lw a0, 0(sp)
    sw a1, 0(sp)
    jal quicksort
    # Set the recursive call parameters to sort [pivot+1, high]
    lw a0, 0(sp)
    addi a0, a0, 8
    lw a1, 4(sp)
    addi sp, sp, 8
    jal quicksort
    lw ra, 0(sp)
    addi sp, sp, 4

end:
    ret
