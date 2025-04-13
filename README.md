# LALOG Compilation Project

## AUTHORS

- Tchadel Icard
- Noah Schouame

---

## 📚 Description of the project

This μ-project is a simple compiler from a high-level functional language (`Expr`) to a stack-based intermediate language (`Pfx`). The compiler supports:

- arithmetic expressions (`+`, `-`, `*`, `/`, `%`, unary `-`)
- variables
- function definitions (`fun x -> ...`)
- function applications
- closure generation using a stack-based mechanism

The output is executable on a custom stack-based virtual machine. The project stops at the implementation of closures and does not include further extensions.

---

## 📁 Sources

- **Git repository**: [https://gitlab-df.imt-atlantique.fr/t22icard/lalog-projet-compilation](https://gitlab-df.imt-atlantique.fr/t22icard/lalog-projet-compilation)
- **Release**: tag `v1.0`

---

## 🚀 How to use

### Retrieve the sources

```bash
git clone https://gitlab-df.imt-atlantique.fr/t22icard/lalog-projet-compilation
cd lalog-projet-compilation
```

### Compile the project

```bash
dune build
```

### Compile an Expr file

```bash
dune exec expr/compiler.exe -- expr/fun/tests/test_function_1.expr
```

### Execute a Pfx program

```bash
dune exec pfx/pfxVM.exe -- pfx/fun/tests/test_append_1.pfx
```

---

## 🗂️ Structure of the project

```text
lalog-projet-compilation
├── dune-project
├── README.md              # This file
├── rapport.pdf            # Final report with formal rules
├── expr/                  # Expr to Pfx compiler
│   ├── basic/             # Arithmetic only
│   ├── fun/               # Functions, closures
│   ├── common/            # Shared code (binOp)
│   ├── compiler.ml        # Main compiler entrypoint
│   └── main.ml
├── pfx/                   # Stack-based VM
│   ├── basic/             # Basic VM
│   ├── fun/               # Extended VM with closures
│   └── pfxVM.ml           # Main executable for Pfx
└── utils/
    └── location.ml        # Error location tracking
```

---

## ✅ Progress

- ✔ Implemented arithmetic expression compilation
- ✔ Support for function definitions and applications
- ✔ Closure support using stack + `append` instructions
- ✘ No additional language extensions beyond closures

---

## 🐛 Known bugs and issues

- Deeply nested closures may lead to incorrect variable indexing
- Manual inspection of the stack can be tedious during debugging

---

## 🔗 Helpful resources

- [OCaml official documentation](https://ocaml.org)
- [Stack Overflow](https://stackoverflow.com)
- ChatGPT

---

## 🧠 Difficulties

- Managing environments correctly with index shifting
- Understanding how closures map to sequences on the stack
- Debugging and visualizing the stack state during execution
