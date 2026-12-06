# Jnic-deobfed

> [!IMPORTANT]
> **300€ -> not worth it.** Worst obf in the world — 30 minutes work. Full deobfuscated, readable, buildable JNIC 3.7.0 source code with zero native DLL wrappers and zero ZKM leftovers.

[![Discord](https://img.shields.io/badge/Discord-Join%20Server-5865F2?style=for-the-badge&logo=discord&logoColor=white)](https://discord.gg/JyPtHQdf7W)

**Discord:** https://discord.gg/JyPtHQdf7W

---

## DEOBF?

| | | | |
| :---: | :---: | :---: | :---: |
| <img src="assets/deobf-1.png" width="200" alt="DEOBF? 1"> | <img src="assets/deobf-2.jpg" width="200" alt="DEOBF? 2"> | <img src="assets/deobf-3.jpg" width="200" alt="DEOBF? 3"> | <img src="assets/deobf-4.jpg" width="200" alt="DEOBF? 4"> |

---

## Overview

| Item | Details |
| :--- | :--- |
| **Target** | JNIC 3.7.0 (`300€ -> not worth it`, worst obf in the world, 30 minutes work) |
| **Source** | Full 88-class Java engine + `jni.h` & `crypto.h` resources |
| **Compiler** | Zig `>= 0.10.1` (auto-detected beside JAR, in `PATH`, or via `JNIC_ZIG`, verified with `zig env`) |
| **Output Path** | Relative `outputJAR` names are written next to `inputJAR` automatically |

## Build & Run

```powershell
.\gradlew.bat shadowJar --no-daemon
```

```powershell
java -jar build\libs\jnic-3.7.0-all.jar <inputJAR> <outputJAR> <configFile> [-debug]
```
