(() => {
  "use strict";

  const pad = (value, width) => (value >>> 0).toString(2).padStart(width, "0");
  const wordHex = (value) => "0x" + (value >>> 0).toString(16).toUpperCase().padStart(8, "0");
  const rType = (rs, rt, rd, funct) => ((rs & 31) << 21) | ((rt & 31) << 16) | ((rd & 31) << 11) | (funct & 63);
  const iType = (opcode, rs, rt, immediate) => ((opcode & 63) << 26) | ((rs & 31) << 21) | ((rt & 31) << 16) | (immediate & 65535);
  const jType = (opcode, index) => ((opcode & 63) << 26) | (index & 0x03FFFFFF);

  const controls = [
    ["R · add", "000000", "100000", "1 0 0 0 0 010 0 0 1 0", "0010", "Lectura rs/rt → ALU suma → rd"],
    ["R · sub", "000000", "100010", "1 0 0 0 0 010 0 0 1 0", "0110", "Lectura rs/rt → ALU resta → rd"],
    ["R · slt", "000000", "101010", "1 0 0 0 0 010 0 0 1 0", "0111", "Comparación signed → rd"],
    ["R · or", "000000", "100101", "1 0 0 0 0 010 0 0 1 0", "0001", "Lectura rs/rt → ALU OR → rd"],
    ["R · and", "000000", "100100", "1 0 0 0 0 010 0 0 1 0", "0000", "Lectura rs/rt → ALU AND → rd"],
    ["I · addi", "001000", "—", "0 0 0 0 0 000 0 1 1 0", "0010", "rs + inmediato con signo → rt"],
    ["I · slti", "001010", "—", "0 0 0 0 0 101 0 1 1 0", "0111", "Comparación signed → rt"],
    ["I · andi", "001100", "—", "0 0 0 0 0 011 0 1 1 1", "0000", "rs AND inmediato zero-extended → rt"],
    ["I · ori", "001101", "—", "0 0 0 0 0 100 0 1 1 1", "0001", "rs OR inmediato zero-extended → rt"],
    ["I · sw", "101011", "—", "0 0 0 0 0 000 1 1 0 0", "0010", "base + offset → dirección RAM; rt → RAM"],
    ["I · lw", "100011", "—", "0 0 0 1 1 000 0 1 1 0", "0010", "base + offset → RAM → rt"],
    ["I · beq", "000100", "—", "0 0 1 0 0 001 0 0 0 0", "0110", "rs - rt → Zero → selector PC"],
    ["J · j", "000010", "—", "0 1 0 0 0 000 0 0 0 0", "N/A", "Concatenación de índice → PC"]
  ];

  const cBody = document.querySelector("#controlTable tbody");
  if (cBody) {
    cBody.innerHTML = controls.map((r) => "<tr>" +
      "<td>" + r[0] + "</td><td><code>" + r[1] + "</code></td><td><code>" + r[2] + "</code></td>" +
      "<td class='signal-cell'><code>" + r[3] + "</code><br><span class='muted'>Orden de señales descrito arriba</span></td>" +
      "<td><code>" + r[4] + "</code></td><td class='path-cell'>" + r[5] + "</td></tr>").join("");
  }
  const controlSearch = document.getElementById("controlSearch");
  if (controlSearch && cBody) {
    controlSearch.addEventListener("input", () => {
      const q = controlSearch.value.toLowerCase().trim();
      Array.from(cBody.rows).forEach((row) => { row.hidden = !row.textContent.toLowerCase().includes(q); });
    });
  }

  const t0 = 8, t1 = 9;
  const base = "RegDst=1 · Jump=0 · Branch=0 · MemRead=0 · MemToReg=0 · ALUOp=010 · MemWrite=0 · ALUSrc=0 · RegWrite=1 · ExtMode=0";
  const tests = [
    {format:"R",kind:"base",asm:"add $t2, $t0, $t1",pc:"0x00000000",state:"$t0=5; $t1=7",machine:rType(t0,t1,10,0x20),signals:base+" · ALUControl=0010",observed:"No capturado: requiere waveform/lectura de registro.",result:"$t2 = 12 (0x0000000C).",verify:"pending"},
    {format:"R",kind:"base",asm:"sub $t3, $t1, $t0",pc:"0x00000004",state:"$t0=5; $t1=7",machine:rType(t1,t0,11,0x22),signals:base+" · ALUControl=0110",observed:"No capturado: requiere waveform/lectura de registro.",result:"$t3 = 2 (0x00000002).",verify:"pending"},
    {format:"R",kind:"base",asm:"slt $t4, $t0, $t1",pc:"0x00000008",state:"$t0=5; $t1=7",machine:rType(t0,t1,12,0x2A),signals:base+" · ALUControl=0111",observed:"No capturado.",result:"Comparación verdadera: $t4 = 1.",verify:"pending"},
    {format:"R",kind:"edge",asm:"slt $t5, $t1, $t0  ·  caso falso",pc:"0x0000000C",state:"$t0=5; $t1=7",machine:rType(t1,t0,13,0x2A),signals:base+" · ALUControl=0111",observed:"No capturado.",result:"Comparación falsa: $t5 = 0.",verify:"pending"},
    {format:"R",kind:"base",asm:"or $t6, $t0, $t1",pc:"0x00000010",state:"$t0=5; $t1=7",machine:rType(t0,t1,14,0x25),signals:base+" · ALUControl=0001",observed:"No capturado.",result:"$t6 = 7 (0x00000007).",verify:"pending"},
    {format:"R",kind:"base",asm:"and $t7, $t0, $t1",pc:"0x00000014",state:"$t0=5; $t1=7",machine:rType(t0,t1,15,0x24),signals:base+" · ALUControl=0000",observed:"No capturado.",result:"$t7 = 5 (0x00000005).",verify:"pending"},
    {format:"I",kind:"edge",asm:"addi $t8, $t0, -1",pc:"0x00000018",state:"$t0=5; imm=0xFFFF",machine:iType(0x08,t0,24,-1),signals:"ALUSrc=1 · RegWrite=1 · ALUOp=000 · ExtMode=0",observed:"No capturado.",result:"Extensión con signo: 0xFFFFFFFF; $t8 = 4.",verify:"pending"},
    {format:"I",kind:"base",asm:"slti $s0, $t0, 7",pc:"0x0000001C",state:"$t0=5; imm=7",machine:iType(0x0A,t0,16,7),signals:"ALUSrc=1 · RegWrite=1 · ALUOp=101 · ExtMode=0",observed:"No capturado.",result:"Comparación verdadera: $s0 = 1.",verify:"pending"},
    {format:"I",kind:"edge",asm:"slti $s1, $t0, 3  ·  caso falso",pc:"0x00000020",state:"$t0=5; imm=3",machine:iType(0x0A,t0,17,3),signals:"ALUSrc=1 · RegWrite=1 · ALUOp=101 · ExtMode=0",observed:"No capturado.",result:"Comparación falsa: $s1 = 0.",verify:"pending"},
    {format:"I",kind:"base",asm:"addi $t9, $t0, 1",pc:"0x0000001C",state:"$t0=5; imm=1",machine:iType(0x08,t0,25,1),signals:"ALUSrc=1 · RegWrite=1 · ALUOp=000 · ExtMode=0",observed:"No capturado.",result:"Extensión con signo: 1; $t9 = 6.",verify:"pending"},
    {format:"I",kind:"base",asm:"andi $s5, $t0, 1",pc:"0x00000020",state:"$t0=5; imm=1",machine:iType(0x0C,t0,21,1),signals:"ALUSrc=1 · RegWrite=1 · ALUOp=011 · ExtMode=1",observed:"No capturado.",result:"Zero-extend: 0x00000001; AND → $s5 = 1.",verify:"pending"},
    {format:"I",kind:"base",asm:"ori $s6, $t0, 1",pc:"0x00000024",state:"$t0=5; imm=1",machine:iType(0x0D,t0,22,1),signals:"ALUSrc=1 · RegWrite=1 · ALUOp=100 · ExtMode=1",observed:"No capturado.",result:"Zero-extend: 0x00000001; OR → $s6 = 5.",verify:"pending"},
    {format:"I",kind:"edge",asm:"andi $s2, $t0, 0x8001",pc:"0x00000024",state:"$t0=5; imm[15]=1",machine:iType(0x0C,t0,18,0x8001),signals:"ALUSrc=1 · RegWrite=1 · ALUOp=011 · ExtMode=1",observed:"No capturado.",result:"Zero-extend: 0x00008001; AND → $s2 = 1.",verify:"pending"},
    {format:"I",kind:"edge",asm:"ori $s3, $t0, 0x8001",pc:"0x00000028",state:"$t0=5; imm[15]=1",machine:iType(0x0D,t0,19,0x8001),signals:"ALUSrc=1 · RegWrite=1 · ALUOp=100 · ExtMode=1",observed:"No capturado.",result:"Zero-extend: 0x00008001; OR → $s3 = 0x00008005.",verify:"pending"},
    {format:"I",kind:"base",asm:"sw $t1, 4($zero)",pc:"0x0000002C",state:"$zero=0; $t1=7; RAM[1]=0",machine:iType(0x2B,0, t1,4),signals:"ALUSrc=1 · MemWrite=1 · ALUOp=000 · ExtMode=0",observed:"No capturado: inspeccionar RAM[1].",result:"Dirección byte 0x00000004 (índice 1); dato escrito = 7.",verify:"pending"},
    {format:"I",kind:"base",asm:"lw $s4, 4($zero)",pc:"0x00000030",state:"$zero=0; RAM[1]=7 (después de sw)",machine:iType(0x23,0,20,4),signals:"ALUSrc=1 · MemRead=1 · MemToReg=1 · RegWrite=1 · ExtMode=0",observed:"No capturado: inspeccionar dato leído y $s4.",result:"Dirección byte 0x00000004; dato leído = 7; $s4 = 7.",verify:"pending"},
    {format:"I",kind:"base",asm:"beq $t0, $t0, 2  ·  tomado",pc:"0x00000034",state:"$t0=5; $t1=7",machine:iType(0x04,t0,t0,2),signals:"Branch=1 · ALUOp=001 · ALUControl=0110 · RegWrite=0",observed:"No capturado: inspeccionar Zero y PC.",result:"Zero=1; destino = 0x00000034 + 4 + 8 = 0x00000040.",verify:"pending"},
    {format:"I",kind:"edge",asm:"beq $t0, $t1, 2  ·  no tomado",pc:"0x00000038",state:"$t0=5; $t1=7",machine:iType(0x04,t0,t1,2),signals:"Branch=1 · ALUOp=001 · ALUControl=0110 · RegWrite=0",observed:"No capturado: inspeccionar Zero y PC.",result:"Zero=0; siguiente PC = 0x0000003C.",verify:"pending"},
    {format:"R",kind:"edge",asm:"add $zero, $t0, $t1  ·  escritura descartada",pc:"0x0000003C",state:"$zero=0; $t0=5; $t1=7",machine:rType(t0,t1,0,0x20),signals:base+" · WriteReg=00000",observed:"No capturado: leer $zero antes/después.",result:"ALU=12, escritura descartada; $zero permanece 0.",verify:"pending"},
    {format:"J",kind:"base",asm:"j 0x00000080",pc:"0x00000040",state:"PC+4=0x00000044; index=0x000020",machine:jType(0x02,0x20),signals:"Jump=1 · Branch=0 · RegWrite=0 · MemRead=0 · MemWrite=0",observed:"No capturado: inspeccionar PC siguiente.",result:"Concatenación de índice: PC siguiente = 0x00000080; sin delay slot.",verify:"pending"}
  ];

  const tbody = document.querySelector("#validationTable tbody");
  const formatFilter = document.getElementById("formatFilter");
  const caseFilter = document.getElementById("caseFilter");
  const verifyFilter = document.getElementById("verifyFilter");
  const testSearch = document.getElementById("testSearch");
  const testCount = document.getElementById("testCount");
  const renderTests = () => {
    const format = formatFilter ? formatFilter.value : "all";
    const kind = caseFilter ? caseFilter.value : "all";
    const verify = verifyFilter ? verifyFilter.value : "all";
    const q = testSearch ? testSearch.value.toLowerCase().trim() : "";
    const shown = tests.filter((t) => {
      return (format === "all" || t.format === format) &&
        (kind === "all" || t.kind === kind) &&
        (verify === "all" || t.verify === verify) &&
        (!q || [t.asm,t.pc,t.state,t.signals,t.result,wordHex(t.machine)].join(" ").toLowerCase().includes(q));
    });
    if (tbody) tbody.innerHTML = shown.map((t) => {
      const status = t.verify === "pending" ? "PENDIENTE" : t.verify;
      const pill = t.verify === "PASS" ? "pass" : (t.verify === "FAIL" ? "fail" : "pending");
      return "<tr>" +
        "<td><strong>" + t.asm + "</strong><br><span class='muted'>Formato " + t.format + " · " + (t.kind === "edge" ? "caso borde" : "obligatoria") + "</span></td>" +
        "<td><code>" + wordHex(t.machine) + "</code><span class='binary'>" + pad(t.machine,32) + "</span></td>" +
        "<td><code>" + t.pc + "</code><br>" + t.state + "</td>" +
        "<td class='signal-cell'>" + t.signals + "</td>" +
        "<td>" + t.observed + "</td><td>" + t.result + "</td>" +
        "<td><span class='pill " + pill + "'>" + status + "</span></td></tr>";
    }).join("");
    if (testCount) testCount.textContent = "Mostrando " + shown.length + " de " + tests.length + " vectores · " + tests.filter((t) => t.kind === "base").length + " filas obligatorias y " + tests.filter((t) => t.kind === "edge").length + " casos borde.";
  };
  [formatFilter,caseFilter,verifyFilter].forEach((el) => { if (el) el.addEventListener("change",renderTests); });
  if (testSearch) testSearch.addEventListener("input",renderTests);
  renderTests();

  const navToggle = document.querySelector(".nav-toggle");
  const nav = document.getElementById("site-nav");
  if (navToggle && nav) navToggle.addEventListener("click", () => {
    const open = nav.classList.toggle("open");
    navToggle.setAttribute("aria-expanded", String(open));
  });
  if (nav) nav.querySelectorAll("a").forEach((a) => a.addEventListener("click", () => {
    nav.classList.remove("open");
    if (navToggle) navToggle.setAttribute("aria-expanded","false");
  }));

  const dialog = document.getElementById("imageDialog");
  const dialogImage = document.getElementById("dialogImage");
  const dialogCaption = document.getElementById("dialogCaption");
  document.querySelectorAll("[data-zoom]").forEach((figure) => {
    const open = () => {
      const img = figure.querySelector("img");
      if (!img || !dialog || !dialogImage) return;
      dialogImage.src = img.src;
      dialogImage.alt = img.alt;
      if (dialogCaption) dialogCaption.textContent = figure.querySelector("figcaption") ? figure.querySelector("figcaption").textContent : img.alt;
      if (typeof dialog.showModal === "function") dialog.showModal();
    };
    figure.addEventListener("click",open);
    figure.addEventListener("keydown",(event) => {
      if (event.key === "Enter" || event.key === " ") { event.preventDefault(); open(); }
    });
  });
  const close = document.querySelector(".dialog-close");
  if (close && dialog) close.addEventListener("click",() => dialog.close());
  if (dialog) dialog.addEventListener("click",(event) => {
    const rect = dialog.getBoundingClientRect();
    if (event.clientX < rect.left || event.clientX > rect.right || event.clientY < rect.top || event.clientY > rect.bottom) dialog.close();
  });
})();