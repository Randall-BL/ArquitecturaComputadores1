# Inversión de cadenas en RISC-V y ARMv4

Tarea del curso Arquitectura de Computadores I (Instituto Tecnológico de Costa Rica): dos programas en ensamblador que invierten en memoria, sin usar otro arreglo, una cadena de tamaño fijo (`"Hola Mundo!\n"`, 12 caracteres).

| Archivo | Arquitectura | Rutina |
|---|---|---|
| `RiscV.s` | RISC-V RV32 | `reverse_rv32(a0 = puntero, a1 = longitud)` |
| `Arm4.s` | ARMv4 | `reverse_arm(r0 = puntero, r1 = longitud)` |

Las dos rutinas usan dos índices, uno desde cada extremo, e intercambian los caracteres hasta que se cruzan. Si la longitud es 0 o 1, salen sin hacer nada.

Se ensamblan y ejecutan en un simulador o toolchain de cada arquitectura.

Autor: Randall Bryan Bolaños López.
