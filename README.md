# Building a CPU: From Wires to Verilog

This repo contains my CPU simulation in Turing Complete and my 4-bit and 8-bit Verilog designs.

<img src="ppfoto.jpeg" alt="Me with my circuit on a breadboard" width="480">

[My YouTube channel](https://www.youtube.com/@Mustafa_Furkan_Aktas)

## CPU simulation in Turing Complete

The registers, ALU and condition logic are marked in the overview below.

<img src="Turing_complet_cpu/turing_full.png" alt="Overview of my CPU simulation in Turing Complete" width="700">

<details>
<summary>A closer look at the parts</summary>

### Registers

![Registers](Turing_complet_cpu/registerlar.png)

### ALU

![ALU](Turing_complet_cpu/ALU.png)

### Condition logic

![Condition logic](Turing_complet_cpu/conditionlar.png)

</details>

<img src="Turing_complet_cpu/conrad_ruse_olmak.jpeg" alt="Me with the CPU simulation on screen" width="650">

## Verilog

### 4-bit

The register, register bank, ALU, datapath and top-level modules are in [CPU_4bit](CPU_4bit/CPU_4bit/src). The Gowin project file and pin assignments are also included in this version.

### 8-bit

The [CPU_8bit](CPU_8bit/CPU_8bit/src) folder contains the 8-bit version. It has four registers, lets me select each ALU input separately, and can write ALU results back to a register. The ALU supports addition, subtraction, AND and OR. I supply the control signals externally.

## Design notes

[Design overview](CPU_genel_tasarim-1.jpg) and [PDF notes](CPU_pdf_foto.pdf).
