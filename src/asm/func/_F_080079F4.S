.file "_F_080079F4.S"
.thumb
    push	{lr}
    ldr	r0, =demo_cyber_end_setup_2
    movs	r1, #18
    bl	F_08007F58
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
