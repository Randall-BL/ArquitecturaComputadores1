    .section .data
str:    .ascii "Hola Mundo!\n"   @ Cadena de 12 caracteres (sin \0)
len:    .word 12                 @ Longitud fija

    .section .text
    .global _start
    .type reverse_arm, %function

@ reverse_arm(r0 = puntero, r1 = longitud)
@ Invierte el contenido de la cadena en memoria (in-place)

reverse_arm:
    push    {r4, r5, r6, r7, lr}     @ Guardar registros usados

    cmp     r1, #1
    ble     rev_end                  @ Si len <= 1, salir

    subs    r1, r1, #1               @ r1 = right = len - 1
    mov     r2, #0                   @ r2 = left = 0
    mov     r3, r1                   @ r3 = right

rev_loop:
    cmp     r2, r3
    bge     rev_end                  @ Fin si left >= right

    add     r4, r0, r2                @ r4 = &str[left]
    add     r5, r0, r3                @ r5 = &str[right]

    ldrb    r6, [r4]                  @ r6 = byte izquierdo
    ldrb    r7, [r5]                  @ r7 = byte derecho

    strb    r7, [r4]                  @ escribir byte derecho en left
    strb    r6, [r5]                  @ escribir byte izquierdo en right

    add     r2, r2, #1                 @ left++
    sub     r3, r3, #1                 @ right--
    b       rev_loop

rev_end:
    pop     {r4, r5, r6, r7, lr}
    bx      lr


@ Programa principal: llama a reverse_arm y termina

_start:
    ldr     r0, =str                  @ puntero a cadena
    ldr     r1, =len
    ldr     r1, [r1]                   @ cargar longitud
    bl      reverse_arm

    
    b       .
