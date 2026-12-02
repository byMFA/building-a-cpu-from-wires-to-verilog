# Building a CPU: From Wires to Verilog

Turing Complete işlemcim ve 4 bit Verilog tasarımım.

## Turing Complete

İşlemcinin genel görünümü. Register, ALU ve koşul devrelerini görsel üzerinde işaretledim.

<img src="Turing_complet_cpu/turing_full.png" alt="Turing Complete işlemcimin genel görünümü" width="700">

<details>
<summary>Parçaları daha yakından görmek için</summary>

### Registerlar

![Registerlar](Turing_complet_cpu/registerlar.png)

### ALU

![ALU](Turing_complet_cpu/ALU.png)

### Koşullar

![Koşul devreleri](Turing_complet_cpu/conditionlar.png)

</details>

<img src="Turing_complet_cpu/conrad_ruse_olmak.jpeg" alt="Turing Complete tasarımım açıkken çektiğim fotoğraf" width="650">

## Verilog

### 4 bit

Register, register bankası, ALU, veri yolu ve üst modül dosyaları [CPU_4bit](CPU_4bit/CPU_4bit/src) klasöründe. Gowin proje dosyası ve pin bağlantıları da bu sürümün içinde.

