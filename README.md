# MoonBit study examples

The examples accompany the [September 2024 study notes](tutorial.md) and build
with MoonBit 1.0 RC1.

```sh
moon run src/main --target js
moon test --target all
```

Run the Wasm GC example in Deno.

```sh
moon build --target wasm-gc --release
deno run --allow-read run.ts
```
