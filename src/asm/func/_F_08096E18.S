.file "_F_08096E18.S"
.thumb
F_08096E18:
    push	{r4, r5, lr}
    ldr	r1, =VRAM + 0x4AE
    movs	r0, #0
    ldr	r5, =DuelFieldState
    movs	r4, #19
.L_loop_2:
    add	r3, r1, #0
    add	r3, #64
    add	r2, r0, #1
    add	r0, r1, #0
    add	r0, #12
.L_loop:
    strh	r4, [r0, #0]
    sub	r0, #2
    cmp	r0, r1
    bge	.L_loop
    add	r1, r3, #0
    add	r0, r2, #0
    cmp	r0, #1
    ble	.L_loop_2
    ldr	r0, =0x0000FFF7
    ldrh	r1, [r5, #4]
    and	r0, r1
    strh	r0, [r5, #4]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
