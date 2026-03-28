# TPU1328 — TensorCore Convolution Accelerator (Structural)

Accelerateur materiel de convolution 3x3 sur flux serie pour inference CNN.
Technologie IHP SG13G2 130nm. **Architecture structurelle** (serial_dff avec cellules PDK).

## Caracteristiques

- Convolution 3x3 sur flux serie (28 pixels/ligne, MNIST)
- 8 bits par pixel, kernel configurable
- Frequence cible : 125 MHz
- Die : 1200x1200 um, core : 470x470 um
- 28 pads IO (clk, rst_n, 8x data_in, kernel_we, 8x result, alive, 6x power)
- Logo Nebula integre comme macro decorative
- RTL structurel : flip-flops instancies via serial_dff (cellule PDK sg13g2_dfrbpq_2)

## Structure

- `doc/` : metadonnees et documentation
- `TPU1328-main/` : sources RTL structurel, contraintes, resultats PnR
- `TPU1328-main/rtl/sg13g2/` : modeles Verilog des cellules PDK (simulation)
- `dependencies/` : bondpad_70x70_novias, logo_nebula
- `release/v.1.0.0/` : GDS et netlist finaux

## Outils

- Synthese : Yosys
- Place & Route : OpenROAD
- Flow : LibreLane
- DRC : KLayout + Magic
