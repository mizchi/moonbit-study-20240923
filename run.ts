const decoder = new TextDecoder("utf-16le");
const line: number[] = [];

function flush() {
  if (line.length > 0) {
    console.log(decoder.decode(new Uint16Array(line)));
    line.length = 0;
  }
}

const wasm = await Deno.readFile(
  new URL(
    "./_build/wasm-gc/release/build/main-wasm/main-wasm.wasm",
    import.meta.url,
  ),
);
const { instance } = await WebAssembly.instantiate(wasm, {
  spectest: {
    print_char(character: number) {
      if (character === 10) flush();
      else if (character !== 13) line.push(character);
    },
  },
});
const start = instance.exports._start;
if (typeof start !== "function") throw new Error("Missing Wasm start function");
start();
flush();
