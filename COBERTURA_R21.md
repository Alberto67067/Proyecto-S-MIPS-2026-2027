# Matriz de cobertura R21

| Requisito de la guía | Archivo |
|---|---|
| `add`, `sub`: positivos y negativos | `test_arithmetic.asm` |
| `and`, `or`: bits altos activos | `test_arithmetic.asm` |
| `slt`, `slti`: resultados 1 y 0; comparación con negativo | `test_arithmetic.asm` |
| `sll`, `srl`: shamt 0 y distinto de 0; `srl` de negativo | `test_arithmetic.asm` |
| `addi`: inmediato negativo | `test_arithmetic.asm` |
| `addiu`, `addu`: formas base equivalentes a `li`/`move` | `test_arithmetic.asm` |
| `andi`, `ori`: inmediato con bit 15 activo y extensión cero | `test_immediates.asm` |
| `lui`: inmediato con bit 15 activo | `test_immediates.asm` |
| `lw`, `sw`: desplazamientos positivos y negativos | `test_memory.asm` |
| `lb`, `lbu`: byte con bit 7 activo en offsets distintos | `test_memory.asm` |
| `sb`: offsets 0, 1, 2, 3; comprobar palabra resultante | `test_memory.asm` |
| `beq`, `bne`: tomados/no tomados; salto hacia atrás | `test_control.asm` |
| `j` | `test_control.asm` |
| `jal`, `jr`: procedimiento no hoja y `$ra` en pila | `test_control.asm` |
| `syscall` 11 y 10 | Todos los archivos |
| Escritura en `$zero` y lectura posterior | `test_arithmetic.asm` |
