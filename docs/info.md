<!---
Este archivo se usa para generar la pagina de documentacion del proyecto.
-->

## Como funciona

Multiplicador combinacional sin signo de 12x12 bits con arbol de reduccion
tipo Wallace (99 sumadores completos, 11 medios sumadores, 5 etapas) y un
sumador final de dos filas. Los operandos A y B se guardan en registros y el
producto de 24 bits se registra a la salida. Como el chip solo tiene 8 pines de
entrada y 8 de salida, los datos entran y salen por bytes.

**Escritura** (`ui_in` = dato, `uio[0]` = WR, `uio[2:1]` = WADDR). El dato se
captura en el flanco de subida de WR:

| WADDR | Efecto |
|---|---|
| 0 | `A[7:0]  = ui_in` |
| 1 | `A[11:8] = ui_in[3:0]`, `B[3:0] = ui_in[7:4]` |
| 2 | `B[11:4] = ui_in` |

**Lectura** (`uio[4:3]` = RSEL, resultado en `uo_out`):

| RSEL | uo_out |
|---|---|
| 0 | `P[7:0]` |
| 1 | `P[15:8]` |
| 2 | `P[23:16]` |
| 3 | 0 |

El producto es valido 2 ciclos de reloj despues de la ultima escritura.

## Como probarlo

1. Reset (`rst_n` = 0 unos ciclos).
2. Escribe los 3 bytes (WADDR 0, 1, 2), cada uno con un pulso en WR (al menos 1 ciclo de reloj).
3. Espera 2 ciclos de reloj.
4. Pon RSEL = 0, 1, 2 y lee los 3 bytes del producto.

## Hardware externo

Ninguno. Un microcontrolador (la placa de Tiny Tapeout trae un RP2040) puede manejar los pines.
