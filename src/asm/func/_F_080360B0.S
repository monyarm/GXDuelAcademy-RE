.file "_F_080360B0.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r5, r0, #0
    mov	r8, r1
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    movs	r1, #32
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    ldr	r6, =PlayerDuelData
    ldrh	r0, [r5, #0]
    lsl	r4, r0, #23
    lsr	r1, r4, #24
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r0, #128
    mov	ip, r0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r7, =0x00002B08
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r1, r6
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r3, #0
    and	r0, r1
    cmp	r0, #5
    bne	.L_skip
    add	r1, r2, #0
    add	r0, r3, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r0, ip
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r1, r6
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip
    ldr	r1, =0x0000562E
    add	r0, r6, r1
    ldrb	r2, [r0, #0]
    lsl	r0, r2, #30
    ldrb	r1, [r5, #0]
    lsl	r3, r1, #31
    lsr	r0, r0, #31
    lsr	r1, r3, #31
    cmp	r0, r1
    bne	.L_skip_2
    movs	r0, #28
    and	r0, r2
    cmp	r0, #4
    bne	.L_skip_2
    lsr	r0, r3, #31
    lsr	r1, r4, #24
    movs	r2, #150
    lsl	r2, r2, #1
    bl	F_08030280
    cmp	r0, #0
    bne	.L_skip_3
.L_skip_2:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    add	r0, r5, #0
    mov	r1, r8
    bl	F_080318E4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
.L_skip:
    movs	r0, #1
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, lr}
    sub	sp, #8
    add	r5, r0, #0
    ldr	r0, =0x000016CB
    movs	r4, #14
    str	r4, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    add	r1, r0, #0
    cmp	r1, #0
    bne	.L_skip_4
    ldr	r0, =0x000016E4
    str	r4, [sp, #0]
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    beq	.L_skip_5
.L_skip_4:
    ldr	r2, =PlayerDuelData
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    ldr	r1, =0x00002B08
    mul	r1, r0
    add	r1, r1, r2
    ldrb	r0, [r1, #31]
    lsr	r2, r0, #3
    add	r1, #32
    movs	r0, #3
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #5
    orr	r0, r2
    cmp	r0, #1
    bhi	.L_skip_6
.L_skip_5:
    movs	r0, #0
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    movs	r0, #1
.L_skip_7:
    add	sp, #8
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, lr}
    add	r4, r0, #0
    add	r5, r1, #0
    ldr	r2, =PlayerDuelData
    ldrb	r0, [r4, #0]
    lsl	r3, r0, #31
    lsr	r1, r3, #31
    ldr	r0, =0x00002B08
    mul	r0, r1
    add	r0, r0, r2
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r0, #0
    bne	.L_skip_8
    lsr	r0, r3, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    beq	.L_skip_8
    add	r0, r4, #0
    add	r1, r5, #0
    bl	EffectActivationGatekeeper
    cmp	r0, #0
    beq	.L_skip_8
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_080318E4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    movs	r0, #0
.L_return_2:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
