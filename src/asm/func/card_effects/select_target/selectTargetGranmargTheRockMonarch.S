.file "selectTargetGranmargTheRockMonarch.S"
.thumb
SelectTargetGranmargTheRockMonarch:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #4
    add	r7, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r4, r0, r1
    ldr	r0, [r4, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r7, #8]
    and	r0, r1
    strb	r0, [r7, #8]
    movs	r0, #1
    ldrb	r1, [r7, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    movs	r2, #0
    ldr	r0, =PlayerDuelData
    mov	r8, r0
.L_loop_2:
    movs	r6, #0
    movs	r0, #11
    add	r1, r2, #0
    mul	r1, r0
    ldr	r0, =TargetSelect - PlayerDuelData
    add	r0, r8
    add	r5, r1, r0
.L_loop:
    ldrb	r4, [r5, #0]
    cmp	r4, #255
    beq	.L_skip_3
    add	r0, r7, #0
    add	r1, r4, #0
    str	r2, [sp, #0]
    bl	CanTargetGranmargTheRockMonarch
    ldr	r2, [sp, #0]
    cmp	r0, #0
    beq	.L_skip_3
    add	r0, r7, #0
    add	r1, r4, #0
    bl	F_08051680
    ldr	r2, [sp, #0]
    cmp	r0, #0
    bne	.L_skip_4
.L_skip_3:
    add	r5, #1
    add	r6, #1
    cmp	r6, #10
    ble	.L_loop
    add	r2, #1
    cmp	r2, #1
    ble	.L_loop_2
.L_skip_4:
    movs	r0, #1
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =str_select_card_on_the_field_to_destroy
    bl	AskQuestion
    ldr	r2, [r4, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #0]
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, [pc, #48]
    bl	F_08009094
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    add	r0, r7, #0
    add	r1, r4, #0
    bl	CanTargetGranmargTheRockMonarch
    cmp	r0, #0
    beq	.L_skip_7
    add	r0, r7, #0
    add	r1, r4, #0
    bl	F_08051680
    cmp	r0, #0
    beq	.L_skip_7
    movs	r0, #1
    bl	F_080E6D88
    b	.L_skip_4
    .hword 0x0000
    lsl	r2, r2, #3
    lsl	r2, r2, #3
    .ltorg
.L_skip_7:
    movs	r0, #3
    bl	F_080E6D88
.L_skip_6:
    movs	r0, #0
.L_skip_5:
    add	sp, #4
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
