// Runs the original reference/KLING.bas in a tiny BASIC interpreter and the port
// from index.html with the same random numbers and the same keystrokes, and
// compares the two 32x32 screens (text, colour, inverse/flash) and sounds at every prompt.
//   node test/compare.js [games]
"use strict";
const fs = require("fs"), path = require("path");
const root = path.join(__dirname, "..");
const games = Number(process.argv[2] ?? 500);

function prng(seed) {
  return () => {
    seed = (seed + 0x6D2B79F5) | 0;
    let t = Math.imul(seed ^ (seed >>> 15), 1 | seed);
    t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
}

// ---------- the original ----------
const program = [];
const data = [];
const splitStatements = text => text.match(/(?:"[^"]*"?|[^":])+/g).map(s => s.trim()).filter(Boolean);
const FUNCTIONS = "INT RND SGN ABS COS SIN VAL PEEK CHR$".split(" ");
function compile(expression) {
  const tokens = expression.match(/"[^"]*"|\$C030|\d*\.\d+|\d+|[A-Z][A-Z0-9]*\$?|<\s*>|<\s*=|>\s*=|[-+*/^()=<>,]/g) ?? [];
  let out = "";
  tokens.forEach((t, i) => {
    if (t[0] === '"') { out += t; return; }
    t = t.replace(/\s/g, "");
    if (/^[A-Z]/.test(t)) {
      if (t === "AND") out += "&&"; else if (t === "OR") out += "||";
      else if (FUNCTIONS.includes(t)) out += `fn["${t}"]`;
      else if (tokens[i + 1] === "(") out += `arr("${t}")`;
      else out += `get("${t}")`;
    } else out += { "^": "**", "<>": "!==", "=": "===", "$C030": "0" }[t] ?? t;
  });
  return new Function("fn", "arr", "get", `return (${out})`);
}
const cache = new Map();
const compiled = s => cache.get(s) ?? cache.set(s, compile(s)).get(s);
for (const row of fs.readFileSync(path.join(root, "reference/KLING.bas"), "utf8").trim().split("\n")) {
  const [, number, text] = row.match(/^(\d+) (.*)$/);
  if (text.startsWith("DATA")) data.push(...text.slice(4).split(",").map(Number));
  // IF ... THEN is split so that a false condition skips the rest of the line
  for (const statement of splitStatements(text)) {
    let rest = statement, m;
    while ((m = rest.match(/^IF (.*?) THEN (.*)$/))) {
      program.push({ line: +number, op: "IF", arg: m[1] });
      rest = /^\d+$/.test(m[2]) ? "GOTO " + m[2] : m[2];
    }
    const [, op, arg] = rest.match(/^(HCOLOR=|HOME|VTAB|HTAB|PRINT|INPUT|GET|FOR|NEXT|GOTO|GOSUB|RETURN|READ|DATA|POKE|CALL|DIM|END|INVERSE|FLASH|NORMAL|ON)\s*(.*)$/) ?? [, "LET", rest];
    program.push({ line: +number, op, arg });
  }
}
const lineIndex = new Map();
program.forEach((s, i) => { if (!lineIndex.has(s.line)) lineIndex.set(s.line, i); });

function makeScreen() {
  const blank = () => ({ ch: " ", color: 0, mode: 0 });
  const s = {
    rows: Array.from({ length: 32 }, () => Array.from({ length: 32 }, blank)), x: 0, y: 0, top: 0, color: 3, mode: 0,
    home() { for (let r = s.top; r < 32; r++) s.rows[r] = Array.from({ length: 32 }, blank); s.x = 0; s.y = s.top; },
    cr() { s.x = 0; if (s.y < 31) s.y++; else { s.rows.splice(s.top, 1); s.rows.push(Array.from({ length: 32 }, blank)); } },
    put(text) { for (const ch of text) { s.rows[s.y][s.x] = { ch, color: s.color, mode: s.mode }; if (s.x < 31) s.x++; else s.cr(); } },
  };
  return s;
}
// blank unmarked cells look the same whatever their colour
const look = cell => cell.ch === " " && !cell.mode ? " " : `${cell.ch}${cell.color}${cell.mode}`;
const snapshot = rows => rows.map(r => r.map(look).join("|")).join("\n");
const plain = shot => shot.split("\n").map(r => r.split("|").map(c => c[0]).join("").trimEnd()).join("\n");

function formatNumber(n) {
  if (n === 0) return "0";
  if (Math.abs(n) < 0.01) { const [m, e] = n.toExponential(8).split("e"); return `${+m}E${e[0]}${e.slice(1).padStart(2, "0")}`; }
  return String(+n.toPrecision(9)).replace(/^(-?)0\./, "$1.");
}

function runOriginal(random, chooseInput) {
  const vars = {}, arrays = {}, screen = makeScreen(), trace = [], sounds = [], memory = {}, visited = new Set();
  const get = name => vars[name] ?? (name.endsWith("$") ? "" : 0);
  const element = (name, index) => { if (index.some(i => !(i >= 0))) throw Error("BAD SUBSCRIPT"); return name + "," + index.map(Math.floor); };
  const arr = name => (...index) => arrays[element(name, index)] ?? (name.endsWith("$") ? "" : 0);
  const fn = { INT: Math.floor, RND: () => random(), SGN: Math.sign, ABS: Math.abs, COS: Math.cos, SIN: Math.sin, VAL: s => parseFloat(s) || 0, PEEK: () => 0, CHR$: c => String.fromCharCode(c) };
  const evaluate = s => compiled(s)(fn, arr, get);
  const assign = (target, value) => {
    const m = target.trim().match(/^([A-Z][A-Z0-9]*\$?)\((.*)\)$/);
    if (m) arrays[element(m[1], new Function("fn", "arr", "get", `return [${splitArgs(m[2]).map((_, i) => `this[${i}](fn,arr,get)`)}]`).call(splitArgs(m[2]).map(compiled), fn, arr, get))] = value;
    else vars[target.trim()] = value;
  };
  const splitArgs = s => { const out = [""]; let depth = 0; for (const c of s) { if (c === "(") depth++; if (c === ")") depth--; if (c === "," && !depth) out.push(""); else out[out.length - 1] += c; } return out; };
  const ask = kind => { const reply = chooseInput(kind, screen, get, arr); trace.push({ shot: snapshot(screen.rows), reply, sounds: sounds.join(" ") }); return reply; };
  let pc = 0, pointer = 0; const loops = [], calls = [];
  for (let steps = 0; ; steps++) {
    if (steps > 3e7) throw Error("original does not stop");
    const { op, arg, line } = program[pc++]; visited.add(line);
    switch (op) {
      case "DIM": case "DATA": if (op === "DIM") for (let i = 0; i < 25; i++) for (let j = 0; j < 25; j++) arrays[`BR$,${i},${j}`] = ""; break;
      case "IF": if (!evaluate(arg)) while (program[pc].line === line) pc++; break;
      case "GOTO": pc = lineIndex.get(+arg); break;
      case "GOSUB": calls.push(pc); pc = lineIndex.get(+arg); break;
      case "RETURN": pc = calls.pop(); break;
      case "ON": { const [, e, list] = arg.match(/^(.*) GOTO (.*)$/); pc = lineIndex.get(+list.split(",")[evaluate(e) - 1]); break; }
      case "FOR": {
        const [, name, from, to, step] = arg.match(/^(\w+) = (.*?) TO (.*?)(?: STEP (.*))?$/);
        vars[name] = evaluate(from);
        const old = loops.findIndex(l => l.name === name); if (old >= 0) loops.splice(old);
        loops.push({ name, to: evaluate(to), step: step ? evaluate(step) : 1, pc });
        if (program[pc].op === "NEXT" && loops.at(-1).step === 1) vars[name] = Math.max(vars[name], loops.at(-1).to); // delay
        break;
      }
      case "NEXT": { const l = loops.at(-1); vars[l.name] += l.step; if ((l.to - vars[l.name]) * Math.sign(l.step) >= 0) pc = l.pc; else loops.pop(); break; }
      case "HOME": screen.home(); break;
      case "VTAB": screen.y = evaluate(arg) - 1; break;
      case "HTAB": screen.x = evaluate(arg) - 1; break;
      case "HCOLOR=": screen.color = evaluate(arg); break;
      case "NORMAL": screen.mode = 0; break;
      case "INVERSE": screen.mode = 1; break;
      case "FLASH": screen.mode = 2; break;
      case "POKE": { const [a, v] = splitArgs(arg).map(evaluate); memory[a] = v; if (a === 34) screen.top = v; break; }
      case "CALL": sounds.push(`${memory[768]},${memory[769]}`); break;
      case "READ": for (const name of arg.split(",")) vars[name] = data[pointer++]; break;
      case "PRINT": {
        if (arg.startsWith("CHR$")) break; // DOS command
        const items = arg.match(/"[^"]*"?|;|[^";]+/g) ?? [];
        for (const item of items) if (item !== ";" && item.trim()) { const v = evaluate(item.trim()); screen.put(typeof v === "number" ? formatNumber(v) : v); }
        if (items.at(-1) !== ";") screen.cr();
        break;
      }
      case "INPUT": { const [, prompt, name] = arg.match(/^"(.*)";(.*)$/); screen.put(prompt); const reply = ask("INPUT"); screen.put(reply); screen.cr(); vars[name] = name.endsWith("$") ? reply : parseFloat(reply); break; }
      case "GET": vars[arg] = ask("GET"); break;
      case "END": trace.push({ shot: snapshot(screen.rows), sounds: sounds.join(" ") }); return { trace, visited };
      case "LET": { const m = arg.match(/^(.*?) = (.*)$/); assign(m[1], evaluate(m[2])); break; }
      default: throw Error("statement " + op);
    }
  }
}

// ---------- the port ----------
const source = fs.readFileSync(path.join(root, "index.html"), "utf8").match(/<script>([\s\S]*)<\/script>/)[1]
  .replace("const GET = readKey;", "const GET = () => __hook('GET');")
  .replace("async function readLine() {", "async function readLine() { { const reply = __hook('INPUT'); write(reply); newline(); return reply; }")
  
  .replace("function CALL770(pitch, duration) {", "function CALL770(pitch, duration) { __sound(pitch, duration); return;")
  .replace(/^const RND = .*$/m, "const RND = () => __random();")
  .replace(/function wait\(ms\) \{/, "function wait(ms) { return;")
  .replace(/\(async \(\) => \{\s+HOME\(\);[\s\S]*$/, "return { KLING, HOME, cells };");
async function runPort(random, replies) {
  const element = () => new Proxy(function () {}, { get: (_, k) => k === Symbol.toPrimitive ? () => "" : element(), set: () => true, apply: () => element() });
  const trace = [], sounds = [];
  let machine;
  const shot = () => snapshot(Array.from({ length: 32 }, (_, r) => machine.cells.slice(r * 32, r * 32 + 32)));
  const hook = () => { const reply = replies[trace.length]; if (reply === undefined) throw Error("port asks for more input"); trace.push({ shot: shot(), reply, sounds: sounds.join(" ") }); return reply; };
  machine = new Function("document", "window", "setInterval", "__hook", "__sound", "__random", source)(
    { getElementById: element, createElement: element }, { addEventListener() {} }, () => {}, hook, (p, d) => sounds.push(`${p},${d}`), random);
  machine.HOME();
  await machine.KLING();
  trace.push({ shot: shot(), sounds: sounds.join(" ") });
  return trace;
}

// ---------- the player ----------
function makePlayer(random, style) {
  let command = "", turns = 0;
  const pick = list => list[Math.floor(random() * list.length)];
  const course = (dx, dy) => { let c = Math.atan2(dx, -dy) * 4 / Math.PI + 1; if (c < 1) c += 8; return String(+c.toFixed(4)); };
  return (kind, screen, get, arr) => {
    const text = screen.rows.slice(26).map(r => r.map(c => c.ch).join("")).join("\n") + screen.rows.slice(0, 26).map(r => r.map(c => c.ch).join("")).join("\n");
    if (text.includes("ФАМИЛИЯ") && !text.includes("НУЖНА")) return "ИВАНОВ";
    if (text.includes("НУЖНА")) return pick(["Д", "Н", "D"]);
    if (text.includes("НАЖМИТЕ")) return " ";
    const klings = get("K"), hunter = style === "hunter";
    if (text.includes("ЧТО ПРИКАЖЕТЕ")) {
      if (++turns > 400) return command = "6";
      if (hunter && klings) return command = get("P") && random() < 0.6 ? "4" : "3";
      if (hunter) return command = pick(["1", "1", "1", "1", "2", "5"]);
      if (style === "docker") return command = pick(["1", "1", "1", "5"]);
      return command = pick(["1", "1", "1", "2", "3", "3", "4", "4", "5", "9", "Ы", ...(random() < 0.05 ? ["6"] : [])]);
    }
    let target = null;
    if (style === "docker") { // keeps flying to bases to test docking
      for (let x = 1; x <= 24; x++) for (let y = 1; y <= 24; y++) if (arr("BR$")(x, y) === "$") target = [x - get("U"), y - get("V")];
      if (target && Math.hypot(...target) < 2) target = null;
      for (let x = 1; x <= 8 && !target; x++) for (let y = 1; y <= 8 && !target; y++)
        if (arr("DR")(x, y, 2) > 0 && (x !== get("D") || y !== get("F"))) target = [(x - get("D")) * 24 + 12.5 - get("U"), (y - get("F")) * 24 + 12.5 - get("V")];
    }
    if (hunter) {
      if (klings) target = [arr("KL")(1, 1) - get("U"), arr("KL")(1, 2) - get("V")];
      else for (let x = 1; x <= 8 && !target; x++) for (let y = 1; y <= 8 && !target; y++)
        if (arr("DR")(x, y, 1) > 0) target = [(x - get("D")) * 24 + 12.5 - get("U"), (y - get("F")) * 24 + 12.5 - get("V")];
    }
    if (text.includes("МОЩНОСТЬ")) return pick(["100", "300", "50.5", "1000", ...(hunter ? ["200"] : ["5000", "0"])]);
    if (text.includes("ДАЛЬНОСТЬ")) return target && random() < 0.9 ? String(Math.min(12, Math.hypot(...target) / 24).toFixed(3)) : pick(["0.1", "0.3", "0.5", "1", "2.5", "12", "0", "13"]);
    if (target) return course(...target);
    return pick(["1", "2", "3", "4", "5", "6", "7", "8", "9", "1.5", "3.7", "0.5", "0", "10"]);
  };
}

(async () => {
  let failed = 0, prompts = 0; const covered = new Set(), endings = {};
  for (let seed = 1; seed <= games; seed++) {
    const style = ["random", "hunter", "docker", "hunter"][seed % 4], few = seed % 4 === 1; // few: almost empty galaxy, so that games can be won
    const randomFor = () => { const next = prng(seed); let n = 0; return () => { const r = next(); return few && ++n <= 130 ? r * 0.699 : r; }; };
    const original = runOriginal(randomFor(), makePlayer(prng(seed + 1e6), style));
    original.visited.forEach(l => covered.add(l));
    let port, error;
    try { port = await runPort(randomFor(), original.trace.map(t => t.reply)); } catch (e) { error = e; port = []; }
    const bad = error ? original.trace.length : original.trace.findIndex((t, i) => t.shot !== port[i]?.shot || t.sounds !== port[i]?.sounds);
    prompts += original.trace.length;
    const last = plain(original.trace.at(-1).shot);
    const ending = ["ПОБЕДОЙ", "ООН", "ВРЕМЯ ИСТЕКЛО", "БЕЖАЛИ", "ЭНЕРГИЯ"].find(e => last.includes(e)); endings[ending] = (endings[ending] ?? 0) + 1;
    if (bad >= 0 || port.length !== original.trace.length) {
      if (++failed <= 3) {
        console.log(`game ${seed}: differs at prompt ${bad}`, error?.stack ?? "", "replies:", original.trace.slice(0, bad + 1).map(t => t.reply).slice(-12).join(" / "));
        if (!error && bad >= 0) console.log("sounds equal:", original.trace[bad].sounds === port[bad]?.sounds, "\n--- original\n" + plain(original.trace[bad].shot), "\n--- port\n" + (port[bad] ? plain(port[bad].shot) : "(ended)"));
      }
    }
  }
  const lines = [...new Set(program.map(s => s.line))].filter(l => !covered.has(l));
  console.log({ games, prompts, failed, endings, "BASIC lines never executed": lines.filter(l => !program.some(s => s.line === l && s.op === "DATA")) });
  process.exitCode = failed ? 1 : 0;
})();
