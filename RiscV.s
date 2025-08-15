    .section .data
str:    .ascii "Hola Mundo!\n"   # Cadena de 12 caracteres (sin \0)
len:    .word 12                 # Longitud fija

    .section .text
    .globl _start

# ------------------------------------------------------------
# reverse_rv32(a0 = puntero, a1 = longitud)
# Invierte la cadena en memoria (in-place)
# ------------------------------------------------------------
reverse_rv32:
    li      t0, 1
    ble     a1, t0, rev_done      # Si len <= 1, salir

    li      t0, 0                 # t0 = left
    add     t1, a1, zero
    addi    t1, t1, -1            # t1 = right

rev_loop:
    bge     t0, t1, rev_done      # salir si left >= right

    add     t2, a0, t0            # &str[left]
    add     t3, a0, t1            # &str[right]

    lbu     t4, 0(t2)             # cargar byte izquierdo
    lbu     t5, 0(t3)             # cargar byte derecho

    sb      t5, 0(t2)             # escribir byte derecho en left
    sb      t4, 0(t3)             # escribir byte izquierdo en right

    addi    t0, t0, 1              # left++
    addi    t1, t1, -1             # right--
    j       rev_loop

rev_done:
    ret

# ------------------------------------------------------------
# Programa principal
# ------------------------------------------------------------
_start:
    la      a0, str               # puntero a cadena
    lw      a1, len               # longitud
    call    reverse_rv32          # llamar rutina
    j       .                     # loop infinito para detener
