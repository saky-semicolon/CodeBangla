# 📌 Prompt for Building **CodeBangla** (Bangla → Python Transpiler)

You are tasked with building a Python package and CLI application called **CodeBangla**.  
This tool will allow users (especially school and high school students) to **write Python programs using Bangla keywords in English/Banglish transliteration**, and run them directly as if they were native Python files.

---

## 🎯 Project Goal
- Make programming in **Bangla** accessible to beginners and students.  
- Allow Bangla-based syntax that maps to valid Python code.  
- Support both beginner-friendly code (print, input, loops) and **advanced Python features** (functions, classes, OOP, imports, exceptions, libraries).  
- Provide a **compiler/transpiler** that converts `.bp` (BanglaPython) files into `.py` files automatically.  
- Provide a **CLI tool** (`codebangla run file.bp`) to execute directly.

---

## 🏗️ Project Structure
```
codebangla/
 ├── codebangla/
 │    ├── __init__.py
 │    ├── cli.py               # CLI entrypoint
 │    ├── transpiler.py        # Core transpiler logic
 │    ├── tokenizer.py         # Tokenizer & safe replacements
 │    ├── mappings.py          # Bangla → Python keyword mappings
 │    ├── utils.py             # Helper functions
 │
 ├── examples/
 │    ├── hello.bp
 │    ├── loop.bp
 │
 ├── tests/
 │    ├── test_transpile.py
 │
 ├── README.md
 ├── setup.py
 ├── pyproject.toml
 └── requirements.txt
```

---

## 🗝️ Core Features

### 1. Bangla Keywords → Python Keywords
Create a mapping dictionary in `mappings.py`:
```python
KEYWORD_MAP = {
    "chhap": "print",
    "neoa": "input",
    "jodi": "if",
    "noile": "else",
    "jotokkhon": "while",
    "shuru": "def",
    "classh": "class",
    "phiredao": "return",
    "sotti": "True",
    "miththa": "False",
    "na": "not",
    "jog": "+",
    "biyog": "-",
    "gun": "*",
    "vag": "/",
    # add many more for full Python coverage
}
```

### 2. Tokenizer + Safe Replacement
- Use Python’s `tokenize` module to parse code.  
- Replace only `NAME` tokens matching Bangla transliterations.  
- Keep strings, comments, and indentation intact.  

### 3. Number Conversion
- Convert Bengali numerals (`০১২৩৪৫৬৭৮৯`) into ASCII (`0123456789`) when they appear as numbers.  
- Do **not** change inside strings or comments.

### 4. CLI Interface
- Command:  
  ```bash
  codebangla run file.bp
  codebangla compile file.bp -o file.py
  ```
- `run` transpiles + executes.
- `compile` transpiles only, saves output.

### 5. Examples
`examples/hello.bp`
```bangla
shuru main():
    chhap("Hello, Bangla Python!")
    
jodi __name__ == "__main__":
    main()
```

### 6. Testing
- Write pytest tests for transpiler correctness.  
- Example:
```python
def test_print():
    src = 'chhap("Hello")'
    result = transpile(src)
    assert result.strip() == 'print("Hello")'
```

---

## 🚀 Advanced Features (Future Scope)
1. **Full Python Coverage** → Support functions, classes, decorators, modules.  
2. **Error Messages in Bangla** → Convert Python errors into Bangla messages.  
3. **REPL** → `codebangla repl` for interactive Bangla coding.  
4. **Web Playground** → Browser-based editor (Monaco/CodeMirror) with Bangla transpilation.  
5. **AI Tutor Integration** → If code fails, explain the error in simple Bangla for students.  
6. **PyPI Package** → Publish as `pip install codebangla`.

---

## 🧑‍💻 Deliverables
- A working `codebangla` Python package.  
- CLI commands `codebangla run` and `codebangla compile`.  
- Example `.bp` files.  
- Tests for mappings and correctness.  
- Clear `README.md` documentation.  

---

⚡ **Instruction:**  
Build the entire project step by step exactly as described.  
Ensure all code is modular, well-documented, and beginner-friendly.  
The final package should allow a student to write:

```bangla
shuru main():
    chhap("Ami Banglay code likhtesi!")
    
main()
```

And execute it with:
```bash
codebangla run myfile.bp
```
