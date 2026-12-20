.file "effectCut5011.S"
.thumb
EffectCut5011:
@ used only by cut card 5011 (Seal of the Ancients); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r7, #0
    movs	r0, #1
    mov	r8, r0
.L_loop:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    mov	r1, r8
    sub	r0, r1, r0
    add	r1, r7, #0
    bl	GetMonsterCardNumber
    cmp	r0, #0
    beq	.L_skip_2
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    mov	r1, r8
    sub	r0, r1, r0
    add	r1, r7, #0
    bl	IsMonsterFaceUp
    cmp	r0, #0
    bne	.L_skip_2
    ldrb	r1, [r5, #0]
    mov	r0, r8
    and	r0, r1
    movs	r3, #1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r3, =0x00008001
.L_skip_3:
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    mov	r0, r8
    sub	r1, r0, r1
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    lsl	r2, r7, #24
    lsr	r2, r2, #16
    add	r0, r3, #0
    bl	QueueActionParams
    mov	r0, r8
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r1, #58
    cmp	r0, #0
    bne	.L_skip_4
    ldr	r1, =0x0000803A
.L_skip_4:
    lsl	r0, r7, #16
    lsr	r6, r0, #16
    add	r0, r1, #0
    add	r1, r6, #0
    movs	r2, #0
    bl	QueueActionParams
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r4, r0, #31
    add	r0, r4, #0
    mov	r1, r8
    sub	r0, r1, r0
    movs	r1, #0
    add	r2, r7, #0
    bl	GetCardLocationAtSlot
    add	r1, r0, #0
    add	r0, r4, #0
    bl	F_0801AA64
    mov	r0, r8
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r1, #58
    cmp	r0, #0
    bne	.L_skip_5
    ldr	r1, =0x0000803A
.L_skip_5:
    add	r0, r1, #0
    add	r1, r6, #0
    movs	r2, #0
    bl	QueueActionParams
.L_skip_2:
    add	r7, #1
    cmp	r7, #10
    ble	.L_loop
.L_skip:
    movs	r0, #0
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
