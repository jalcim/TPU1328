# Release v.1.0.0

## Contenu
- GDS final avec seal ring et fillers (TPU1328.gds)
- Netlist SPICE pour LVS (TPU1328.spice)
- Netlist gate-level post-synthese (TPU1328.nl.v)

## Verifications
- DRC : clean (KLayout 0 erreurs, Magic 0 erreurs, 77 etapes LibreLane)
- Timing typ (25C) : setup ws = +2.53 ns
- Timing fast (-40C) : setup ws = +3.39 ns
- Timing slow (125C) : setup ws = -0.103 ns (violation 1.3% de la periode de 8 ns)
- Hold : clean sur les 3 corners (min = +0.141 ns)
- Seal ring : present (etape 63)
- Fillers : inseres (etape 64)

## Architecture
- RTL structurel : flip-flops instancies via serial_dff (cellule PDK sg13g2_dfrbpq_2)
- Variante structurelle du tensorcore comportemental (IHP__TPU9012)

## Changements
- Soumission initiale pour shuttle March-2026
