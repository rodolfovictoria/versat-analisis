# Nómina: vistas de trabajo (5 escenarios)

- URL original: https://www.yhd.cu/kb/vs_nominas/gen-nom/
- Fecha de descarga: 2026-10-25

## Descripción
El módulo se organiza en seis vistas, cada una con propósito, funciones y herramientas específicas (barras, menús, asistentes).

## 1) Nóminas
Creación, edición, confirmación, contabilización, visualización e impresión de nóminas. Mantiene histórico por periodos de pago.

## 2) Documentos de Ajuste
Generan ajustes como documentos independientes que corrigen errores de nóminas ya emitidas. Se archivan y contabilizan por separado.

## 3) Prenóminas
Registran ausencias, impuntualidades, licencias, subsidios y penalizaciones que impactan el tiempo a devengar. Pueden ser semanales, quincenales o mensuales. Desde aquí se generan las nóminas para su posterior confirmación y contabilización.

## 4) Trabajadores
- Nivel Empresarial: todos los trabajadores; asociación a unidades/áreas.
- Nivel de Unidad: solo los de la unidad activa.
Configura salario, bonificaciones, impuestos al salario, descuentos, penalizaciones y retenciones programadas. Carga inicial y submayor de vacaciones y retenciones.

## 5) Ocupaciones y Cargos
Declaran puestos (salario, fondo de tiempo, tarifa) y conceptos de pago asociados (lógica de cálculo y contabilización). Configuran condiciones laborales anormales como complemento del puesto.

## Flujo sugerido
Prenóminas → Nóminas → (Ajustes si aplica) → Confirmar/Contabilizar → Imprimir y archivar.

## Notas clave
- Los ajustes no modifican la nómina original: quedan como documentos con su propia contabilización.
- Alinear periodos de pago con periodos contables cuando sea posible para facilitar conciliaciones.

## Definiciones del módulo
- Pagos adicionales por tarifas: pagos adicionales expresados como tarifa (casi siempre por hora: nocturnidad, peligrosidad, etc.). Se declaran en un codificador general y se asocian al puesto si son permanentes; tarifa y estado Activa/No Activa se fijan al asociarlas al puesto. Al incluir un pago en una nómina se decide si se incluyen o no las condiciones anormales del puesto. La cantidad de horas/unidades se da directamente en la nómina a nivel de individuo.
- Penalizaciones: deducciones al salario definidas en por cientos. Se declaran en un codificador general y se asocian al trabajador si son permanentes; si son ocasionales, se vinculan directamente a la ocurrencia del trabajador en la nómina.
- Impuestos salariales: impuestos sobre el salario del trabajador definidos en por cientos. Contribución Especial a la Seguridad Social: igual lógica (codificador general, asociación permanente al trabajador u ocasional en la nómina). Impuesto sobre ingresos personales: se define en el codificador de impuestos salariales con el por ciento en cero; el valor a descontar se determina en el asistente según los rangos, con el atributo Tipo Cálculo en "porciento proporcional" (no único).
- Impuestos empresariales: impuestos sobre el salario que aporta la entidad al Presupuesto del Estado; generalización de la Contribución a la Seguridad Social y del Impuesto sobre la Fuerza de Trabajo. Por cientos, cuenta de obligación y contabilización del gasto configurables. Si los aportes se representan como documentos en Finanzas, el sistema toma de la Configuración General el concepto de contrapartida y la cuenta transitoria, aunque pueden sobrescribirse.
- Retenciones: parte del salario devengado que no se entrega con el pago y se retiene para liquidar obligaciones (vivienda, créditos bancarios, pensiones alimenticias, cuentas por cobrar al trabajador, etc.). Se declaran en un codificador general y se asocian al trabajador si son permanentes; si son ocasionales, se vinculan a la ocurrencia en la nómina. Para declarar o actualizar: Codificadores, pestaña Retenciones.
- Bonificaciones: pagos adicionales en por ciento o importe; el por ciento generalmente se aplica al salario devengado (el subsistema ofrece otras alternativas). Ejemplos: grados científicos (Maestría, Doctorado). Al incluir un pago se decide si se incluyen o no las bonificaciones asociadas. Por su naturaleza no requieren datos primarios: sencillamente se aplican o no en un pago.
