# DNARG-VI

An experimental Direct3D 12 research and console-to-PC runtime compatibility layer.

> **Disclaimer:**  
> This project contains **no copyrighted game code, proprietary binaries, or leaked assets**. It is an independent, clean-room compatibility layer. Users must supply their own legally obtained software dumps and packages. This project is not affiliated with, endorsed by, or associated with Rockstar Games, Take-Two Interactive, or Microsoft.

---

## 1. Project Overview

DNARG-VI is a research runtime layer designed to translate modern console graphics pipelines, memory management, and system calls to native Direct3D 12 and Windows APIs:
* **Ahead-of-Time (AOT) Shader Recompilation:** Converts console RDNA2 bytecode into DXIL (DirectX Intermediate Language).
* **D3D12 Memory Management:** Experimental sub-allocation and residency management to balance host system memory and dedicated VRAM.
* **Low-Overhead Host Interop:** Direct translation of hardware draw and dispatch calls without high-overhead virtualization.

---

## 2. System Requirements

Running modern graphics translation layers requires high-end hardware:

| Component | Minimum | Recommended |
| :--- | :--- | :--- |
| **Operating System** | Windows 10/11 x64 (Version 21H2+) | Windows 11 x64 |
| **CPU** | x86-64 with AVX2 support | 8+ physical cores (e.g., Intel i7/i9, AMD Ryzen 7/9) |
| **RAM** | 32 GB RAM (Commit limit: 64 GB+) | 64 GB RAM |
| **GPU** | D3D12 with Feature Level 12_2 (Shader Model 6.6) | AMD Radeon RX 7900 XTX / NVIDIA RTX 4080+ (16+ GB VRAM) |
| **Storage** | High-speed NVMe SSD | PCIe Gen 4 NVMe SSD |

---

## 3. Build & Compilation Prerequisites

To build the project from source, you must install the following toolchains on your PC:

1. **Rust Toolchain:**  
   Install via [rustup.rs](https://rustup.rs/) using the pinned MSVC toolchain:
   ```powershell
   rustup default stable-x86_64-pc-windows-msvc
   ```
2. **Microsoft Visual C++ Build Tools:**  
   Download from [Microsoft Visual Studio Build Tools](https://visualstudio.microsoft.com/visual-cpp-build-tools/).  
   * Workload required: **Desktop development with C++** (provides `cl.exe` and `link.exe`).
3. **Windows 10/11 SDK:**  
   Included in the C++ Build Tools installation (provides `dxil.dll` for shader validation).

---

## 4. Building the Project

1. **Clone the repository:**
   ```powershell
   git clone https://github.com/<your-username>/DNARG-VI.git
   cd DNARG-VI
   ```

2. **Compile the release binary:**
   ```powershell
   cargo build --release -p dnarg-vi
   ```
   The compiled binary will be located at:
   ```text
   target\release\dnarg-vi.exe
   ```

---

## 5. Usage & Configuration

DNARG-VI requires an unencrypted, user-supplied title directory.

1. **Create the configuration file:**  
   Copy the example configuration:
   ```powershell
   copy config.example.toml config.toml
   ```
2. **Edit `config.toml`:**
   ```toml
   [paths]
   # Absolute path to your legal title dump (outside the repository directory)
   game_dir = 'D:\Games\TitleDump'
   cache_dir = 'D:\Games\DNARG_Cache'
   ```
3. **Run the executable:**
   ```powershell
   target\release\dnarg-vi.exe run "D:\Games\TitleDump\title.exe" --execute
   ```

---

## 6. Security Notice

* **No Automated Installers:** DNARG-VI will **never** include scripts (`.bat`, `.cmd`, `.vbs`, or `.exe`) designed to download third-party software, drivers, or security tools.
* **Malware Caution:** Never download builds of this project from untrusted third-party mirrors, Discord channels, or file-hosting links claiming to be "pre-packaged" or "1-click playable". Always compile directly from the official source repository.
* **System Protection:** Ensure your built-in Windows Security (Microsoft Defender) is active and up to date.

---

## 7. Contributor Guidelines & Clean-Room Policy

To protect the project and its contributors, all contributions must follow strict clean-room development rules:

1. **Zero Leaked Material:**  
   No code, comments, symbols, or documentation derived from confidential leaks, proprietary SDKs, or decompiled copyrighted binaries may be committed.
2. **Pull Request Protocol:**  
   * All PRs must implement functionality based solely on public D3D12/Vulkan specifications or documented clean-room reverse engineering.
   * Any PR containing proprietary signatures, trade secrets, or copyrighted game files will be rejected immediately without review.
3. **Submitting Contributions:**
   * Fork the repository.
   * Create a feature branch (`git checkout -b feature/improved-suballocator`).
   * Commit your changes with descriptive messages.
   * Open a Pull Request for review.

---

## 8. License

Distributed under the **GNU General Public License v3.0 (GPLv3)**. See `LICENSE` for details.
