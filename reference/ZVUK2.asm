; ЗВУК2 (file "zwuk2" on KLING.DSK), 53 bytes, loaded at $0302 by line 5
; and called with CALL 770. Disassembly.
;   $0300 (768) pitch      $0301 (769) duration
; Speaker click every 10*(pitch+1) CPU cycles.

0302  AD 01 03         LDA $0301      ; duration * 16 -> counter $0341:$0340
0305  48               PHA
0306  0A 0A 0A 0A      ASL A (x4)
030A  29 F0            AND #$F0
030C  8D 40 03         STA $0340
030F  68               PLA
0310  4A 4A 4A 4A      LSR A (x4)
0314  29 0F            AND #$0F
0316  8D 41 03         STA $0341
0319  A0 00            LDY #$00
031B  AE 00 03  click  LDX $0300
031E  AD 30 C0         LDA $C030      ; toggle the speaker
0321  88        loop   DEY
0322  D0 0A            BNE next
0324  CE 40 03         DEC $0340      ; every 256 passes
0327  D0 05            BNE next
0329  CE 41 03         DEC $0341
032C  30 05            BMI done
032E  CA        next   DEX
032F  D0 F0            BNE loop
0331  F0 E8            BEQ click
0333  60        done   RTS
