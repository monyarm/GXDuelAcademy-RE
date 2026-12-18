.file "_F_0809A0C8.S"
.thumb
F_0809A0C8:
    push	{r4, lr}
    movs	r4, #0
    ldr	r1, =DuelFieldState
    movs	r0, #255
    lsl	r0, r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_13
    bl	F_08093678
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r1, #3
    ldrh	r0, [r0, #0]
    and	r1, r0
    neg	r0, r1
    orr	r0, r1
    lsr	r4, r0, #31
.L_skip_13:
    bl	F_08006210
    add	r0, r4, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
