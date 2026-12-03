# NEURODIVERGENTES — Simulación y Analisis

Reporte técnico final de **Arquitectura de Computadoras — Informática 2026B**.

## Equipo
- Naomi Manzo Hernández
- Valeria Lorena Martinez Lara
- Crisian Javier Martinez Mata

## Sitio del reporte
Sitio web estático en `web/`, sin dependencias npm ni paso de compilación.

- Entrada: `web/index.html`
- Estilos: `web/css/styles.css`
- Filtros, tablas y zoom de galería: `web/js/report.js`
- Recurso provisional para diagramas y capturas: `web/assets/placeholder.svg`

Para probar localmente, abre `web/index.html` en un navegador o sirve la carpeta `web/` con cualquier servidor estático.

## Diseño Figma
Wireframe editable desktop (1440 px) y mobile (390 px), con distribución responsiva y estética Vector Flourish / Frutiger Metro:
https://www.figma.com/design/FpCOPzpTsb3CU10kQ5yNJ5

## Despliegue
Producción: https://neurodivergentes-reporte-2026b.vercel.app

Proyecto Vercel: `neurodivergentes-reporte-2026b` (sitio estático, protección SSO desactivada).

**Nota sobre integración Git:** el despliegue de producción actual se publicó con los archivos del repositorio. La conexión GitHub automática no pudo habilitarse desde esta sesión porque Vercel solicita añadir primero una **Login Connection** de GitHub. Para activar despliegues automáticos por cada commit en `main`, conecta GitHub desde Vercel y vincula `Arquitectura-de-Computarodras/PROYECTO_Arqui` al proyecto; usa `web` como Root Directory. Mientras tanto, los cambios del repositorio requieren un nuevo despliegue manual.

## Alcance técnico y estado de validación
El sitio documenta el datapath monociclo MIPS de 32 bits, módulos, señales de control, direccionamiento, 13 instrucciones obligatorias, casos borde, galería de ModelSim, reproducción, bitácora y conclusiones individuales.

Los resultados observados y las evidencias de ModelSim permanecen como **PENDIENTE** hasta ejecutar y registrar la simulación real. No se presentan resultados simulados como comprobados.

### Hallazgos técnicos por resolver
1. `MIPS_M.v` instancia `jump_branch_logic`, pero no se encontró su definición en la raíz consultada.
2. La ROM usa por defecto `programa_rij.hex`; ese archivo no aparece en la raíz consultada.
3. `BancoRegistros.v` no inicializa los 31 registros generales (sí fuerza lectura de `$zero` a cero y descarta sus escrituras).
4. `tb_flujo_rij.v` imprime PC, instrucción y resultado ALU, pero requiere assertions integrales de memoria, registros y PC destino.
5. Falta registrar la versión exacta de ModelSim y adjuntar las capturas de formas de onda R, I y J.

