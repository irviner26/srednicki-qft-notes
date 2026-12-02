#import "@preview/physica:0.9.8": ket, dd, dv

#let stateket() = $ket(psi"," t)$
#let lorentzmatrix(a, b) = $Lambda^(#a)_(#b)$
#let conjugate(a) = $#a^dagger$
#let commute(a, b) = $[#a, #b]$
#let anticommute(a, b) = ${#a, #b}$
#let bidir(a) = $accent(#a, arrow.l.r)$
#let ddp(a) = $dd(#a, d: cal(D))$
#let fd(..args) = $dv(d: delta, ..args)$
