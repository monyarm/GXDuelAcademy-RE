.file "_F_08081D88.S"
.thumb
F_08081D88:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r5, r0, #0
    mov	r8, r1
    movs	r1, #0
    ldr	r0, =DuelState
    ldr	r2, =DuelState_unk_424
    add	r0, r0, r2
    ldr	r3, [r0, #0]
    movs	r2, #144
    lsl	r2, r2, #2
    add	r0, r3, r2
    ldrb	r0, [r0, #0]
    lsl	r2, r0, #24
    lsr	r0, r2, #25
    cmp	r0, #3
    bls	.L_skip
    sub	r1, r0, #3
.L_skip:
    add	r1, r1, r5
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r3, r0
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r0, r0, #24
    bl	GetCardFrame
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    lsl	r1, r5, #1
    add	r0, r1, #3
    mov	r3, r8
    mul	r3, r0
    add	r0, r3, #0
    movs	r3, #240
    lsl	r3, r3, #1
    add	r0, r0, r3
    lsl	r3, r0, #16
    add	r6, r1, #0
    cmp	r2, #7
    beq	.L_skip_2
    movs	r0, #15
    and	r0, r2
    add	r0, #1
    lsl	r0, r0, #12
    movs	r2, #174
    lsl	r2, r2, #1
    add	r1, r2, #0
    orr	r0, r1
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    b	.L_skip_3
    .ltorg
.L_skip_2:
    movs	r2, #174
    lsl	r2, r2, #1
.L_skip_3:
    add	r0, r3, #0
    movs	r1, #128
    bl	AddOamEntry
    movs	r4, #0
    lsl	r7, r5, #7
    add	r0, r6, #3
    mov	r3, r8
    mul	r3, r0
    add	r0, r3, #0
    movs	r1, #240
    lsl	r1, r1, #1
    add	r0, r0, r1
    lsl	r6, r0, #16
    movs	r5, #32
.L_loop:
    add	r0, r5, #0
    orr	r0, r6
    lsl	r2, r4, #2
    movs	r3, #144
    lsl	r3, r3, #2
    add	r2, r2, r3
    add	r2, r7, r2
    movs	r3, #224
    lsl	r3, r3, #7
    add	r1, r3, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #128
    bl	AddOamEntry
    add	r5, #32
    add	r4, #1
    cmp	r4, #6
    ble	.L_loop
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
