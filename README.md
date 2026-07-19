# tree-sitter-commonlisp

[![CI](https://img.shields.io/github/actions/workflow/status/tree-sitter/tree-sitter-commonlisp/ci.yml?logo=github&label=CI)](https://github.com/tree-sitter/tree-sitter-commonlisp/actions/workflows/ci.yml)

Common Lisp grammar for [tree-sitter](https://github.com/tree-sitter/tree-sitter).

## Usage

### Node.js

```javascript
import Parser from "tree-sitter";
import CommonLisp from "tree-sitter-commonlisp";

const parser = new Parser();
parser.setLanguage(CommonLisp);

const code = `
(defun factorial (n)
  "Compute the factorial of N."
  (if (<= n 1)
      1
      (* n (factorial (1- n)))))
`;

const tree = parser.parse(code);
console.log(tree.rootNode.toString());
```

### Rust

```rust
use tree_sitter::Parser;

let mut parser = Parser::new();
parser
  .set_language(&tree_sitter_commonlisp::LANGUAGE.into())
  .expect("Error loading Common Lisp parser");

let code = r#"
(defun factorial (n)
  "Compute the factorial of N."
  (if (<= n 1)
      1
      (* n (factorial (1- n)))))
"#;

let tree = parser.parse(code, None).unwrap();
assert!(!tree.root_node().has_error());
```

### WASM

```bash
tree-sitter build --wasm
```

### Command line

```bash
tree-sitter parse myfile.lisp
```

## Supported Syntax

The grammar covers the standard Common Lisp reader syntax:

- **Atoms:** integers, floats, ratios, hex/binary/octal/radix numbers, strings, characters (`#\a`, `#\Newline`, `#\(`), keywords (`:key`), symbols (plain, package-qualified `p:s` `p::s`, escaped `|name|`)
- **Lists:** `(a b c)`
- **Reader macros:**
  - `'expr` — quote
  - `` `expr `` — backquote
  - `,expr` — unquote
  - `,@expr` — unquote-splicing
  - `#'expr` — function reference
  - `#( ... )` — vector
  - `#*1010` — bit vector
  - `#.expr` — read-time evaluation
  - `#:sym` — uninterned symbol
  - `#+feature expr` / `#-feature expr` — feature conditionals
  - `#\X` — character literals
  - Catch-all `#[A-Z] ...` for `#C(1 2)`, `#S(...)`, `#A(...)`, `#P"..."`, etc.
- **Comments:** `;` line comments, `#| ... |#` block comments (non-nesting)

## Queries

The grammar ships with tree-sitter query files for:

| File | Purpose |
|------|---------|
| `highlights.scm` | Syntax highlighting |
| `folds.scm` | Code folding regions |
| `locals.scm` | Variable scoping and definitions |
| `tags.scm` | Document symbols (outline) for LSP |
| `injections.scm` | Language injection (empty) |

## Bindings

- [x] C
- [x] Node.js
- [x] Rust
- [x] Python
- [x] Go
- [x] Swift

## License

BSD
