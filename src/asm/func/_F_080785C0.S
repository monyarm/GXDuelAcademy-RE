.file "_F_080785C0.S"
.thumb
F_080785C0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    movs	r6, #0
    ldr	r7, =Duelist
    ldr	r0, =card_number_to_id
    mov	sl, r0
    ldr	r1, =0x00005669
    add	r1, r1, r7
    mov	r8, r1
    ldr	r2, =0x0000149C
    mov	r9, r2
.L_loop:
    movs	r0, #11
    mul	r0, r6
    ldr	r2, =TargetSelect - Duelist + TargetSelect_field + 0xA
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip
    movs	r5, #127
    and	r5, r4
    add	r0, r5, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip
    add	r0, r4, #0
    movs	r1, #31
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    lsl	r0, r5, #2
    add	r0, r0, r5
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r7
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r0, [r0, #0]
    cmp	r0, r9
    bne	.L_skip
    movs	r0, #192
    lsl	r0, r0, #16
    orr	r4, r0
    add	r0, r4, #0
    movs	r1, #0
    bl	TriggerCardEffectEventAtLocation
    movs	r1, #2
    neg	r1, r1
    add	r0, r1, #0
    mov	r2, r8
    ldrb	r2, [r2, #0]
    and	r0, r2
    mov	r1, r8
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r6, #1
    cmp	r6, #1
    ble	.L_loop
    ldr	r1, =Duelist
    ldr	r2, =0x00005669
    add	r1, r1, r2
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
.L_skip_2:
    strb	r0, [r1, #0]
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
