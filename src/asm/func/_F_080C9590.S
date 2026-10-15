.file "_F_080C9590.S"
.thumb
    push	{r4, r5, lr}
    ldr	r5, =VRAM + 0x900
    movs	r4, #0
.L_loop:
    lsl	r1, r4, #16
    lsr	r1, r1, #16
    add	r0, r5, #0
    bl	F_080C956C
    add	r5, #192
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
