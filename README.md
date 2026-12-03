# PROYECTO_Arqui — Datapath monociclo MIPS 32 bits

Repositorio del proyecto de Arquitectura de Computadoras (Informática 2026B).

## Sitio del reporte

El reporte web estático está en `web/`. Se puede servir localmente como un sitio estático o desplegarse en Vercel configurando **Root Directory = `web`**. No requiere build ni dependencias npm.

- Entrada: `web/index.html`
- Estilos: `web/css/styles.css`
- Filtros, tablas y ampliación de imágenes: `web/js/report.js`
- Recurso provisional: `web/assets/placeholder.svg`

## Contenido

El sitio documenta el datapath, módulos Verilog, tabla de control, vectores codificados de las 13 instrucciones requeridas, casos borde, guía de ModelSim, bitácora, conclusiones y declaración de uso de IA. Los resultados permanecen como **PENDIENTE** hasta validar una ejecución y capturas reales de ModelSim.

## Hallazgos técnicos por resolver

1. `MIPS_M.v` instancia `jump_branch_logic`, pero no se encontró su definición en la raíz consultada.
2. La ROM usa por defecto `programa_rij.hex`; ese archivo no aparece en la raíz consultada.
3. `BancoRegistros.v` no inicializa los 31 registros generales (sí fuerza lectura de $zero a cero y descarta sus escrituras).
4. `tb_flujo_rij.v` imprime PC, instrucción y resultado ALU, pero no incluye assertions integrales de memoria, registros ni PC destino.

Completar los recursos pendientes, fijar la precarga del testbench y registrar la versión de ModelSim antes de publicar resultados de simulación.


## Vercel

Se creó el proyecto `proyecto-arqui-reporte-mips` en el equipo Vercel y se publicó un despliegue de producción en:

- https://proyecto-arqui-reporte-mips.vercel.app

La publicación manual está lista. La conexión Git automática no se pudo habilitar desde la sesión: Vercel no reportó ninguna namespace GitHub disponible y solicitó añadir una **Login Connection** de GitHub. Para activar auto-deploy con cada commit en `main`, vincula la cuenta GitHub en Vercel y conecta el repositorio `Arquitectura-de-Computarodras/PROYECTO_Arqui` al proyecto; conserva **Root Directory = web**.
