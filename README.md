# 🦈 Shark++ Lexical Analyzer (Compiler Construction Phase 1)

## 📘 Project Overview
This project implements a **Lexical Analyzer** for a custom Mini C++-like programming language called **Shark++**, developed as part of the *Compiler Construction Phase 1* assignment.  
The lexical analyzer is written using **Flex** and recognizes tokens such as **identifiers, integers, floats, strings, characters, operators, punctuations, and custom-defined keywords.**

---

## 🧠 Language Design – Shark++
Shark++ is an imaginative language inspired by ocean life 🦈.  
It includes custom keywords, operators, and punctuations that replace standard C++ constructs.

### **Keywords**
| Shark++ Keyword | Meaning (C++ Equivalent) |
|------------------|---------------------------|
| `detect` | if |
| `check` | else |
| `swim` | for |
| `loop` | while |
| `surface` | return |
| `fin` | function |
| `teeth` | int |
| `flow` | float |
| `jaw` | string |
| `truth` | bool |
| `deep` | main |
| `bite` | cin |
| `hide` | cout |
| `tide` | const |
| `coral` | class |

---

### **Operators**
| Operator | Meaning |
|-----------|----------|
| `chomp` | + (Addition) |
| `gnaw` | - (Subtraction) |
| `clash` | * (Multiplication) |
| `slice` | / (Division) |
| `hunt` | == (Comparison) |

---

### **Punctuations**
| Punctuation | Meaning |
|--------------|----------|
| `waveend` | ; (Semicolon) |
| `current` | { (Block Start) |
| `eff` | } (Block End) |
| `gape` | ( (Parenthesis) |
| `nest` | [ (Bracket) |

---

## ⚙️ Features
✅ Recognizes and classifies tokens into:
- Identifiers  
- Integers (`teeth`) and Floats (`flow`)  
- Keywords  
- Operators and Punctuations  
- Strings (`jaw`) and Characters  

✅ Handles Comments:
- Single-line `//`
- Multi-line `/* ... */`

✅ Reports Errors:
- Invalid tokens
- Invalid identifiers (like `@name`)

✅ Line Tracking:
- Every token includes its line number in output.

---

## 🧾 Sample Input (test.shark)
```cpp
coral SharkLab current
    teeth a waveend
    flow b waveend
    jaw name tag "Oceana" waveend
    detect (a hunt 10) current
        hide "Value greater than 10" waveend
    eff
eff
