# NEURODIVERGENTES — Simulación y Analisis

Reporte técnico final de **Arquitectura de Computadoras — Informática 2026B**.
Video: https://canva.link/vfcb0uzy10j4csv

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

El alcance técnico del proyecto consiste en implementar o integrar, simular y documentar en una página web técnica un procesador monociclo MIPS de 32 bits, comprobando su funcionamiento mediante simulación y defendiendo los resultados de forma individual.

## Como reproducir 
Para poder reproducir el codigo de verilog se utilizo el ModelSim en la version INTEL FPGA STARTER EDITION 2020.1

**Dato para evitar tener errores a la hora de porebar el codigo:** El programa_rij.hex es el archivo de memoria de instrucciones en formato hexadecimal que carga el testbench/memoria de instrucciones ($readmemh) para alimentar al procesador MIPS monociclo durante la simulación en ModelSim.
En pocas palabras, sirve para darle un programa ya codificado en instrucciones de 32 bits (tipo R, I y J) al CPU sin tener que teclear cada instrucción a mano dentro del código Verilog.

## Componentes y arquitectura del datapath
El diseño debe integrar todos los bloques del datapath monociclo de 32 bits y mostrar la relación entre opcode y funct, las señales de control generadas y la ruta de datos recorrida por cada instrucción:

 - Contador de programa (PC) de 32 bits y lógica de selección del siguiente PC (avance secuencial PC + 4, saltos condicionales y saltos incondicionales).
 - Memoria de instrucciones (con dirección de byte alineada a 4; si almacena palabras de 32 bits se usa PC / 4 como índice, y si almacena bytes se documenta su orden y se reconstruyen los 4 bytes de cada instrucción).
 - Banco de 32 registros de 32 bits ($zero mantiene el valor cero y descarta escrituras).
 - Unidad aritmético-lógica (ALU) de 32 bits y su unidad de control (ALU Control).
 - Unidad de control principal.
 - Memoria de datos (dirección de byte alineada a 4 calculada como registro base más desplazamiento con signo).
 - Multiplexores y extensores de inmediato de 16 a 32 bits.

## Evidencias de simulacion
**ALU de 32 bits**

<img width="577" height="265" alt="WhatsApp Image 2026-12-02 at 8 47 35 PM" src="https://github.com/user-attachments/assets/46247a3c-36fb-49b9-9c6b-695c595bc1a0" />

<img width="1241" height="564" alt="WhatsApp Image 2026-12-02 at 8 47 35 PM (1)" src="https://github.com/user-attachments/assets/0e81d242-397b-483d-8828-74fb35574146" />


**ALU Control**

<img width="1284" height="503" alt="WhatsApp Image 2026-12-02 at 8 48 55 PM (1)" src="https://github.com/user-attachments/assets/f917d254-5a25-43bc-8076-171af346bf23" />

<img width="549" height="292" alt="WhatsApp Image 2026-12-02 at 8 48 55 PM" src="https://github.com/user-attachments/assets/d6a8d20e-f403-43fd-9149-4d28f3a39afe" />

**Mux3**

<img width="393" height="251" alt="WhatsApp Image 2026-12-02 at 8 50 08 PM" src="https://github.com/user-attachments/assets/e1a83a39-9a0f-491c-968b-f3ca246dbfbd" />

<img width="1288" height="529" alt="WhatsApp Image 2026-12-02 at 8 50 09 PM" src="https://github.com/user-attachments/assets/90692f12-370f-44c9-8910-148250a44a86" />

<img width="1291" height="526" alt="WhatsApp Image 2026-12-02 at 8 50 09 PM (1)" src="https://github.com/user-attachments/assets/dc9ff52d-fb59-4ef8-b024-1184957e3f44" />

<img width="1296" height="524" alt="WhatsApp Image 2026-12-02 at 8 50 09 PM (2)" src="https://github.com/user-attachments/assets/88e7571e-0ae5-4456-8530-d45c796ec60b" />

<img width="1295" height="529" alt="WhatsApp Image 2026-12-02 at 8 50 09 PM (3)" src="https://github.com/user-attachments/assets/0b525d95-dcd6-4919-a1a8-995104575e7c" />

**tb_BancoRegistro**

<img width="408" height="248" alt="WhatsApp Image 2026-12-02 at 8 52 32 PM" src="https://github.com/user-attachments/assets/101c6dc4-b841-4c1d-9afd-da6a66cdf773" />

<img width="1529" height="529" alt="WhatsApp Image 2026-12-02 at 8 52 32 PM (1)" src="https://github.com/user-attachments/assets/6be3b561-a7ba-4b18-b22d-96d831be58fe" />

**Datapath Monociclo MIPS de 32 bits**

<img width="697" height="440" alt="WhatsApp Image 2026-12-02 at 8 54 06 PM (1)" src="https://github.com/user-attachments/assets/650d9f93-8d38-4476-9646-a0be0e3604e9" />

<img width="1454" height="532" alt="WhatsApp Image 2026-12-02 at 8 54 06 PM" src="https://github.com/user-attachments/assets/27844e75-7b49-4213-9133-ad8c27b46a35" />

**INTEGRACIÓN 13 INSTRUCCIONES MIPS DE 32 Bits**

<img width="1457" height="482" alt="WhatsApp Image 2026-12-02 at 8 55 42 PM" src="https://github.com/user-attachments/assets/9fc31037-eb21-4b52-93e6-285cd4ef9821" />

<img width="702" height="442" alt="WhatsApp Image 2026-12-02 at 8 55 43 PM" src="https://github.com/user-attachments/assets/69a1c614-8cf1-440a-8531-bda6d567afeb" />

**tb_tipo_i**

<img width="905" height="476" alt="tb_naomi_tipo_i jpg" src="https://github.com/user-attachments/assets/91511535-0a57-48cc-b88c-2bd2f9a3253e" />


## Declaracion de IA 
En el desarrollo del proyecto del procesador monociclo MIPS de 32 bits, se utilizó apoyo de herramientas de Inteligencia Artificial bajo supervisión técnica y verificación humana directa.

**Herramientas utilizadas** 
  - Asistente de IA conversacional: Gemini y ChatGPT
    
**Propósito del uso**
  - Se uso para la correccion de codigos de verilog
  - Para la creacion de la pagina web

## Concluciones individuales :)

**Crisian Javier Martinez Mata:** Durante el desarrollo de este proyecto pude comprender mejor cómo funciona la arquitectura de un procesador MIPS monociclo y la importancia de cada uno de sus componentes. En mi parte del trabajo desarrollé el Banco de Registros, la ALU de 32 bits, ALU Control y el Mux3, utilizando Verilog y ModelSim para realizar sus respectivas pruebas y simulaciones. Esta actividad me permitió reforzar mis conocimientos sobre diseño digital, manejo de señales y operaciones aritméticas y lógicas. Además, aprendí la importancia de trabajar en equipo e integrar correctamente los diferentes módulos para construir un procesador funcional.

**Naomi Manzo Hernández:**
Al desarrollar mi parte del procesador MIPS monociclo que consistió en la Unidad de Control, el extensor de inmediatos, la memoria de datos y los multiplexores entendí mucho mejor cómo se coordinan todas las señales para que cada instrucción tome el camino correcto. Un detalle clave que aprendí en la práctica fue el manejo de los inmediatos de 16 a 32 bits: no todas las instrucciones Tipo I se extienden igual, ya que addi, slti, lw y sw requieren extensión de signo para respetar los números negativos, mientras que andi y ori deben rellenarse con ceros mediante la señal ext_mode. Además, configurar la memoria de datos alineada a 4 bytes y validar mis bloques por separado con mi propio testbench (tb_naomi_tipo_i.v) antes de conectarlos en MIPS_M.v me permitió comprobar sin errores las lecturas, escrituras y selección de registros sin tener que esperar a que todo el procesador estuviera armado.

**Valeria Lorena Martinez Lara:** Al desarollar este proyecto e integrar y validar el datapath monociclo MIPS de 32 bits unió la teoría con la práctica hardware. Como responsable de la lógica de flujo y saltos (PC, PC + 4, memoria de instrucciones, Shift Left 2, Branch & Zero, multiplexores de salto y destino j), el ensamble Top (MIPS_Monociclo.v), la documentación comprobé cómo el control y el alineamiento a 4 bytes rigen cada ciclo. Las simulaciones (beq tomado/no tomado, j y recorrido R–I–J) confirmaron la precisión del direccionamiento (PC[31:2] / PC / 4, desplazamiento por 4 en saltos condicionales y concatenación de (PC + 4)[31:28], índice de 26 bits y dos ceros en j, sin ranura de retardo). Documentarlo en la web/repositorio y el video permitió mostrar el sistema completo de forma clara y verificable.
