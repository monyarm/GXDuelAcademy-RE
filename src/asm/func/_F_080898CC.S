.file "_F_080898CC.S"
.thumb
    push {lr}
    ldr r0, =VRAM + 0x5100
    movs r1, #0
    bl F_080E0A84
    pop {r0}
    bx r0
    .hword 0
    .ltorg
