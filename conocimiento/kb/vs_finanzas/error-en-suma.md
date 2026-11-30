# Finanzas: error por naturaleza de cuentas y concepto de contrapartida

- URL original: https://www.yhd.cu/kb/vs_finanzas/error-en-suma/
- Fecha de descarga: 2026-10-24

## Causa
El concepto de contrapartida define la variación del saldo (AUMENTO o DISMINUCIÓN). Finanzas exige que esta variación sea coherente con la naturaleza de cada cuenta según lo que pretende el documento primario.

## Regla contable que aplica
- Deudora (Activo, Gasto/Costos): AUMENTO → Debe; DISMINUCIÓN → Haber. Ejemplos: Banco, Inventarios, Gastos.
- Acreedora (Pasivo, Patrimonio, Ingresos): AUMENTO → Haber; DISMINUCIÓN → Debe. Ejemplos: CxP, Capital, Ventas.
- Si un concepto con AUMENTO intenta acreditar una cuenta deudora (o debitar una acreedora), el sistema lanza el error. En caso de tener detallado DISMINUCIÓN entonces espera ejecutar lo anterior.

## Ejemplos rápidos
- Obligación por factura recibida (se crea deuda): Debe: Gasto/Inventario (deudora, aumenta); Haber: Cuentas por Pagar (acreedora, aumenta).
- Pago a proveedor (se cancela deuda): Debe: Cuentas por Pagar (acreedora, disminuye); Haber: Banco (deudora, disminuye).

## Cómo corregirlo
1. Ir a Finanzas → Sistema → Codificadores → Conceptos de contrapartida.
2. Abrir el concepto usado por el documento.
3. Verificar para cada línea: Variación declarada (AUMENTO/DISMINUCIÓN) según si se va a fijar o liquidar la cuenta contable y en sintonía con su naturaleza; Naturaleza de la cuenta involucrada; Lado del pase (Debe/Haber) según la tabla.
4. Ajustar: cambiar Debe ↔ Haber o AUMENTO ↔ DISMINUCIÓN para que ejecutar el registro inverso a su naturaleza.
5. Guardar y reintentar la confirmación.

## Checklist rápido
¿La cuenta de activo/gasto aumenta en Debe y disminuye en Haber? ¿La cuenta de pasivo/ingreso/patrimonio aumenta en Haber y disminuye en Debe? ¿El concepto elegido es el correcto para la operación contable que deseo ejecutar?
