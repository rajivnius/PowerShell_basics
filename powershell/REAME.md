# PowerShell Learning Collection

This repository contains **PowerShell scripts and examples** that cover fundamental and intermediate concepts. Each folder focuses on a specific topic, making it easy to learn and practice core PowerShell features.

---

## 📘 Overview

This collection includes practical examples for learning:

* Conditions
* Error Handling
* File Operations
* Functions
* Hashtables
* Loops
* Regular Expressions (Regex)

Along with individual scripts:

* `arrays.ps1` – Working with arrays
* `var.ps1` – Variables and data types

---

## 📂 Folder Structure and Descriptions

Below is an explanation of what you’ll find in each folder:

### **conditions/**

* Examples of `if`, `else`, and `switch` statements.
* Demonstrates conditional branching and input validation.

### **error-handling/**

* Shows how to use `try`, `catch`, `finally`, and `$ErrorActionPreference`.
* Learn how to handle runtime errors gracefully.

### **file/**

* Covers reading and writing files using `Get-Content`, `Set-Content`, and `Add-Content`.
* Includes examples for working with CSV and text files.

### **functions/**

* Demonstrates how to define and call custom PowerShell functions.
* Covers parameter usage, return values, and scope.

### **hashtables/**

* Examples of creating and manipulating hashtables.
* Includes nested hashtables and looping through key-value pairs.

### **loops/**

* Demonstrates different loop types: `for`, `foreach`, `while`, `do-while`.
* Includes nested loop and break/continue examples.

### **regex/**

* Shows how to use regular expressions in PowerShell.
* Examples for pattern matching, validation, and replacements.

---

## 🧠 Scripts in Root Directory

* **arrays.ps1** – Demonstrates array creation, indexing, and iteration.
* **var.ps1** – Covers variable declaration, types, and scope.

---

## ⚙️ How to Run Scripts

To execute any script, open PowerShell and run:

```powershell
pwsh ./foldername/script.ps1
```

Or simply:

```powershell
./script.ps1
```

(Ensure your PowerShell execution policy allows script execution — you can enable it temporarily with `Set-ExecutionPolicy -Scope Process Bypass`.)

---

## 🧩 Recommended Learning Order

1. `var.ps1` – Learn variables
2. `arrays.ps1` – Arrays and collections
3. `conditions/` – Decision making
4. `loops/` – Iteration
5. `functions/` – Reusable code
6. `hashtables/` – Data storage
7. `regex/` – Pattern matching
8. `file/` – File I/O
9. `error-handling/` – Handling exceptions

---

## 💡 Tip

Experiment with each script and modify the examples — PowerShell is best learned by doing!

---

**Author:** Rajiv
**License:** MIT
**Language:** PowerShell
