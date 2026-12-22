.file "_F_080D16F0.S"
.thumb
F_080D16F0:
    push	{r4, r5, lr}
    ldr	r0, =UnkRam_0203B630
    ldr	r1, =0x00001814
    bl	FastClearMemory
    ldr	r0, =ShopState
    add	r2, r0, #0
    add	r2, #118
    ldrh	r1, [r2, #0]
    lsl	r0, r1, #22
    lsr	r0, r0, #24
    cmp	r0, #84
    bcs	.L_skip
    ldr	r0, =0xFFFFFC03
    and	r0, r1
    movs	r1, #96
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #4
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =0xFFFFFC03
    and	r0, r1
    movs	r3, #144
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #4
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
.L_skip_2:
    strb	r0, [r2, #0]
    bl	F_080D4558
    movs	r4, #0
    ldr	r0, =ShopState
    add	r5, r0, #6
.L_loop:
    ldrh	r1, [r5, #0]
    cmp	r1, #0
    beq	.L_skip_3
    add	r0, r4, #0
    bl	F_080D2574
.L_skip_3:
    add	r5, #2
    add	r4, #1
    cmp	r4, #PACK_COUNT - 1
    ble	.L_loop
    movs	r0, #1
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
