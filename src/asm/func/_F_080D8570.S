.file "_F_080D8570.S"
.thumb
F_080D8570:
    push	{r4, r5, r6, lr}
    movs	r4, #0
    movs	r2, #0
    ldr	r6, =ShopState
    movs	r5, #1
    ldr	r3, =SaveData
.L_loop:
    cmp	r2, #31
    ble	.L_skip
    add	r1, r2, #0
    sub	r1, #32
    ldr	r0, [r6, #108]
    lsr	r0, r1
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_2
    b	.L_skip_3
    .ltorg
.L_skip:
    ldr	r0, [r6, #104]
    lsr	r0, r2
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_3
.L_skip_2:
    ldr	r1, =SaveData_unk_4C08
    add	r0, r3, r1
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #1
    add	r0, r4, r0
    lsl	r0, r0, #16
    lsr	r4, r0, #16
.L_skip_3:
    add	r3, #4
    add	r2, #1
    cmp	r2, #PACK_COUNT - 1
    ble	.L_loop
    add	r0, r4, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
