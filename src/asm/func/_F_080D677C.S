.file "_F_080D677C.S"
.thumb
    push	{r4, lr}
    add	r4, r0, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    movs	r0, #14
    movs	r1, #2
    bl	F_080DEE70
    add	r0, r4, #0
    bl	F_080026DC
    ldr	r0, =card_stats
    lsl	r4, r4, #2
    add	r4, r4, r0
    ldr	r0, [r4, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    ldr	r1, =0x00000707
    cmp	r0, #20
    bhi	.L_skip
    ldr	r1, =0x00000808
.L_skip:
    ldr	r0, =VRAM + 0x43C0
    bl	F_080E0CB8
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
