# -*- coding: utf-8 -*-
"""Genera el Manual de Procedimiento (DOCX) para R y V Instalaciones Eléctricas."""
from docx import Document
from docx.shared import Pt, Inches, RGBColor
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.enum.table import WD_TABLE_ALIGNMENT
from docx.oxml.ns import qn
from docx.oxml import OxmlElement
import os

BASE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(BASE, "Manual-Procedimiento-Produccion-en-Proceso-por-Entidad.docx")

doc = Document()
doc.core_properties.title = "Procedimiento: Control de la producción en proceso por entidad en Versat-Sarasola"
doc.core_properties.author = "Consultoría Versat"

style = doc.styles["Normal"]
style.font.name = "Calibri"
style.font.size = Pt(11)

for i in (1, 2, 3):
    hs = doc.styles[f"Heading {i}"]
    hs.font.color.rgb = RGBColor(0x1F, 0x3B, 0x63)

def h1(t): doc.add_heading(t, level=1)
def h2(t): doc.add_heading(t, level=2)
def p(t, bold=False, italic=False):
    par = doc.add_paragraph()
    run = par.add_run(t)
    run.bold = bold
    run.italic = italic
    return par
def bullets(items):
    for it in items:
        doc.add_paragraph(it, style="List Bullet")
def numbered(items):
    for n, it in enumerate(items, start=1):
        par = doc.add_paragraph()
        par.paragraph_format.left_indent = Inches(0.3)
        par.paragraph_format.first_line_indent = Inches(-0.15)
        run = par.add_run(f"{n}.  {it}")
def sql_block(text):
    par = doc.add_paragraph(style="No Spacing")
    run = par.add_run(text)
    run.font.name = "Consolas"
    run.font.size = Pt(9.5)
def img(name, caption, width=6.3):
    par = doc.add_paragraph()
    par.alignment = WD_ALIGN_PARAGRAPH.CENTER
    run = par.add_run()
    run.add_picture(os.path.join(BASE, name + ".png"), width=Inches(width))
    cap = doc.add_paragraph()
    cap.alignment = WD_ALIGN_PARAGRAPH.CENTER
    r = cap.add_run(caption)
    r.italic = True
    r.font.size = Pt(9)
    r.font.color.rgb = RGBColor(0x59, 0x59, 0x59)
def shade_cell(cell):
    tcPr = cell._tc.get_or_add_tcPr()
    shd = OxmlElement("w:shd")
    shd.set(qn("w:val"), "clear"); shd.set(qn("w:fill"), "1F3B63")
    tcPr.append(shd)
    for par in cell.paragraphs:
        for r in par.runs:
            r.font.color.rgb = RGBColor(0xFF, 0xFF, 0xFF)
            r.bold = True
def table(headers, rows):
    t = doc.add_table(rows=1 + len(rows), cols=len(headers))
    t.style = "Light Grid Accent 1"
    for cell in t.rows[0].cells:
        tr = cell._tc.getparent()
    trPr = t.rows[0]._tr.get_or_add_trPr()
    tblHeader = OxmlElement("w:tblHeader"); tblHeader.set(qn("w:val"), "true")
    trPr.append(tblHeader)
    t.alignment = WD_TABLE_ALIGNMENT.CENTER
    for j, hh in enumerate(headers):
        c = t.rows[0].cells[j]
        c.text = ""
        c.paragraphs[0].add_run(hh)
        shade_cell(c)
    for i, row in enumerate(rows, start=1):
        for j, val in enumerate(row):
            t.rows[i].cells[j].text = val
    doc.add_paragraph()

# ---------- Portada ----------
tp = doc.add_paragraph(); tp.alignment = WD_ALIGN_PARAGRAPH.CENTER
r = tp.add_run("MANUAL DE PROCEDIMIENTO"); r.bold = True; r.font.size = Pt(20)
r.font.color.rgb = RGBColor(0x1F, 0x3B, 0x63)
sp = doc.add_paragraph(); sp.alignment = WD_ALIGN_PARAGRAPH.CENTER
r = sp.add_run("Control de la producción en proceso por entidad (cliente)\nen Versat-Sarasola"); r.font.size = Pt(14)
cp = doc.add_paragraph(); cp.alignment = WD_ALIGN_PARAGRAPH.CENTER
r = cp.add_run("R y V Instalaciones Eléctricas S.R.L.  ·  Octubre 2026"); r.italic = True
doc.add_paragraph()

# ---------- 1. Objetivo ----------
h1("1. Objetivo")
p("Establecer el procedimiento para registrar y consultar la producción en proceso "
  "(cuenta 700) por entidad (cliente), de modo que el submayor responda en todo momento "
  "cuánto hay en proceso de cada entidad.")

# ---------- 2. Resumen del proceso y contabilización ----------
h1("2. Resumen del proceso y contabilización")
h2("2.1. Flujo contable")
p("El ciclo de una instalación genera tres asientos:")
numbered([
    "Asiento automático (Inventarios, Concepto 2100 “Ventas a Clientes”): al emitir el "
    "documento de salida de materiales a una entidad, el sistema genera el comprobante: "
    "Débito 699*0010 Cuenta Transitoria / Crédito 183 Materias Primas y Materiales. "
    "La cuenta 699 es la cuenta puente que usa el sistema para pasar entre módulos; "
    "no se modifica.",
    "Asiento manual (Contabilidad): traspaso a producción en proceso: "
    "Débito 700*0020 Producción en Proceso (Gastos del Período), con el centro de costo "
    "de la entidad y el subelemento / Crédito 699*0020 Cuenta Transitoria.",
    "Asiento manual (Contabilidad): traspaso al costo de ventas: "
    "Débito 810 Costo de Ventas / Crédito 700*0050 Producción en Proceso "
    "(Traspaso a Producción Terminada), con el mismo centro de costo de la entidad.",
])
p("Ejemplo real (documento VSL-2609002, entidad 0093 Guillermo Díaz Victoria, $60,944.65):", italic=True)
table(
    ["Paso", "Documento / Comprobante", "Débito", "Crédito", "Importe"],
    [
        ["1", "Doc. Inventarios 7 → Comp. 40 (automático)", "699*0010 Cuenta Transitoria", "183 Materias Primas y Materiales", "60,944.65"],
        ["2", "Comp. 43 (manual)", "700*0020 + centro de la entidad", "699*0020 Cuenta Transitoria", "60,944.65"],
        ["3", "Comp. 101 (manual)", "810 Costo de Ventas", "700*0050 + centro de la entidad", "60,944.65"],
    ],
)
h2("2.2. Problema que resuelve este procedimiento")
p("La entidad quedaba registrada solo en el documento de Inventarios y no llegaba al pase "
  "contable. Al reclasificar manualmente de la 699 a la 700 se perdía el detalle, y el submayor "
  "de la 700 no podía consultarse por entidad.")
h2("2.3. Solución adoptada")
p("Utilizar centros de costo por entidad. La cuenta 700 exige centro de costo obligatorio en sus "
  "pases; creando un centro por cada entidad (y por obra o sitio dentro de la entidad), la "
  "consulta “Saldo de las producciones en Proceso” muestra cuánto hay en proceso de cada una. "
  "Estructura creada:")
bullets([
    "003 PROYECTOS (área y centro de primer nivel)",
    "003*0093 Guillermo Díaz Victoria (centro por entidad)",
    "003*0093*0001 Casa 7ma, 003*0093*0002 Casa Banes (centros por obra/sitio)",
])

# ---------- 3. Configuración inicial ----------
h1("3. Configuración inicial (una sola vez)")
h2("3.1. Crear el área de responsabilidad")
numbered([
    "Ir a Configuración → Codificadores → Áreas.",
    "Con la opción Apertura, crear el área 003 PROYECTOS (las áreas no llevan saldos, "
    "pueden crearse en cualquier momento).",
])
img("db", "Codificador de Áreas de Responsabilidad (módulo Configuración).")
h2("3.2. Crear los centros de costo")
numbered([
    "Ir a Costos y Procesos → Centros de costo → Apertura de Centros de Costo.",
    "Crear el centro 003 PROYECTOS y, por cada entidad, un subcentro "
    "(p. ej. 0093 Guillermo Díaz Victoria); por cada obra o sitio, un nivel más "
    "(p. ej. 0001 Casa 7ma).",
    "En la pestaña Cuentas asociadas, verificar que el centro tenga asociada la cuenta "
    "700 Producción en Proceso (normalmente la hereda del nivel superior).",
])
img("83", "Centros de costo: 003 PROYECTOS con sus subcentros por entidad y obra.")
h2("3.3. Asociar los centros al área")
p("Cada centro debe quedar asociado al área 003 para que las consultas por área lo incluyan. "
  "Esta asociación la realiza el soporte técnico (ver Anexo A).")

# ---------- 4. Procedimiento operativo ----------
h1("4. Procedimiento operativo (en cada traspaso)")
numbered([
    "En Contabilidad → Comprobantes de Operaciones, crear el comprobante de traspaso a "
    "producción en proceso.",
    "En el pase de la cuenta 700*0020, pulsar el botón de registro de gastos y seleccionar "
    "el centro de costo de la entidad y obra (p. ej. 003*0093*0001) y el subelemento "
    "correspondiente.",
    "Completar el pase de crédito a la 699*0020 por el mismo importe.",
    "Asentar el comprobante. Solo los comprobantes asentados alimentan las consultas de saldos.",
])
img("58", "Comprobante de traspaso con el centro de costo de la entidad (Registro de gastos).")
p("Al cierre del trabajo, registrar el traspaso al costo de ventas (Débito 810 / Crédito "
  "700*0050) utilizando el mismo centro de costo, para mantener la trazabilidad por entidad "
  "hasta el costo.", italic=True)

# ---------- 5. Consulta ----------
h1("5. Consulta del saldo en proceso por entidad")
numbered([
    "Ir a Consultas → pestaña “Saldo de las producciones en Proceso”.",
    "Seleccionar ejercicio, período y moneda.",
    "En el campo Área, pulsar […] y elegir 003 PROYECTOS (dejarlo vacío muestra todos los centros).",
    "El panel Centros lista 003, las entidades y sus obras; al seleccionar un centro, el panel "
    "Cuentas muestra el saldo de la 700*0020 en proceso para esa selección.",
])
img("d9", "Consulta filtrada por el área 003: saldos en proceso por centro.")
img("a5", "Detalle por centro y subelementos de la producción en proceso.")

# ---------- 6. Notas ----------
h1("6. Notas importantes")
bullets([
    "El saldo histórico acumulado en el centro 002 SERVICIOS se mantiene sin cambios; los "
    "movimientos nuevos se registran en los centros por entidad.",
    "Cada entidad nueva: crear su centro de costo (paso 3.2) y asociarlo al área 003 "
    "(paso 3.3) antes de su primer traspaso.",
    "No modificar la contabilización automática del Concepto 2100 ni la cuenta 699: es el "
    "puente entre Inventarios y Contabilidad.",
    "En el traspaso manual, el crédito debe ir a la misma subcuenta de la 699 que cargó el "
    "comprobante automático (699*0010), para que la transitoria quede saldada.",
])

# ---------- Anexo ----------
h1("Anexo A — Asociación área ↔ centro (soporte técnico)")
p("La consulta por área exige que cada centro esté asociado al área en la tabla "
  "cos_areacentro. Verificación y carga (una sola vez por centro nuevo):", italic=True)
p("Verificación:", bold=True)
sql_block(
    "SELECT a.clave AS area, c.clave AS centro FROM cos_areacentro ac "
    "JOIN gen_area a ON a.idarea = ac.idarea "
    "JOIN cos_centro c ON c.idcentro = ac.idcentro ORDER BY 1, 2;"
)
p("Carga de los centros nuevos:", bold=True)
sql_block(
    "INSERT INTO cos_areacentro (idarea, idcentro) "
    "SELECT a.idarea, c.idcentro FROM gen_area a CROSS JOIN cos_centro c "
    "WHERE a.clave = '003' AND c.clave LIKE '003%' "
    "AND NOT EXISTS (SELECT 1 FROM cos_areacentro ac "
    "WHERE ac.idarea = a.idarea AND ac.idcentro = c.idcentro);"
)

doc.save(OUT)
print("OK:", OUT)
