# Pruebas propias S-MIPS

Estos archivos están pensados para copiarse directamente en la carpeta `tests/`
del repositorio del proyecto. La guía exige que los programas propios, en
conjunto, cubran las 23 instrucciones S-MIPS más `addu` y `addiu`, además de
los casos de la tabla R21.

## Archivos

- `test_arithmetic.asm`: operaciones aritméticas/lógicas, comparaciones,
  desplazamientos, `addi` negativo, `addu`, `addiu` y escritura en `$zero`.
- `test_immediates.asm`: `lui`, `andi` y `ori` con el bit 15 del inmediato a 1.
- `test_memory.asm`: `lw`, `sw`, `lb`, `lbu` y `sb`; offsets positivos/negativos,
  bytes con bit 7 activo y escritura en los cuatro carriles.
- `test_control.asm`: `beq`, `bne`, salto hacia atrás, `j`, y procedimiento
  no hoja con `jal`/`jr` y salvado de `$ra`.

## Ejecutar

Desde la raíz del repositorio:

```powershell
python tools/run_tests.py
```

O un archivo individual:

```powershell
python tools/run_tests.py tests/test_arithmetic.asm
python tools/run_tests.py tests/test_memory.asm
```

La herramienta de la guía compara la salida TTY de la CPU con MARS y verifica
que el programa termine mediante `HALT`.

## Importante

Los programas se han preparado siguiendo los requisitos R21 de la guía, pero
este paquete no incluye la CPU ni `tools/run_tests.py`, y no se ha podido
ejecutar aquí contra MARS/Logisim. Por tanto, las salidas indicadas como
esperadas en los comentarios son referencias calculadas, no una certificación
de que la CPU ya pase los tests. Ejecuta la batería en tu repositorio y revisa
cualquier error del ensamblador o discrepancia.
