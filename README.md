# Building a CPU: From Wires to Verilog

Turing Complete'te yaptığım işlemciyi ve Verilog ile geliştirdiğim 4 bit ve 8 bit tasarımlarımı burada topluyorum.

<img src="ppfoto.jpeg" alt="Breadboard üzerindeki devremle bir fotoğraf" width="480">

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

### 8 bit

[CPU_8bit](CPU_8bit/CPU_8bit/src) klasöründe 8 bit sürüm var. Bu sürümde dört register, ALU'nun iki girişini ayrı seçme ve işlem sonucunu register'a geri yazma bulunuyor. ALU'da toplama, çıkarma, AND ve OR işlemleri var. Kontrol sinyallerini dışarıdan veriyorum.

## Tasarım notlarım

[Genel tasarım görseli](CPU_genel_tasarim-1.jpg) ve [PDF notlarım](CPU_pdf_foto.pdf).
