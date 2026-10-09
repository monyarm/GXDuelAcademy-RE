.file "_F_08049944.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	r8, r0
    ldr	r4, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip
    cmp	r0, #128
    beq	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    movs	r2, #146
    lsl	r2, r2, #4
    add	r4, r4, r2
    movs	r0, #0
    strh	r0, [r4, #0]
    bl	CleanupCardActions
    movs	r7, #0
    mov	r9, r4
.L_loop_3:
    add	r3, r7, #1
    mov	sl, r3
    movs	r0, #11
    add	r1, r7, #0
    mul	r1, r0
    ldr	r2, =PlayerDuelData
    ldr	r3, =0x00005610
    add	r0, r2, r3
    add	r5, r1, r0
    movs	r6, #10
.L_loop:
    ldrb	r4, [r5, #0]
    cmp	r4, #255
    beq	.L_skip_4
    mov	r0, r8
    ldrh	r0, [r0, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r4, #0
    movs	r1, #1
    bl	SendCardToGraveyard
    movs	r0, #127
    and	r4, r0
    add	r0, r4, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_4
    mov	r1, r9
    ldrh	r0, [r1, #0]
    add	r0, #1
    strh	r0, [r1, #0]
.L_skip_4:
    add	r5, #1
    sub	r6, #1
    cmp	r6, #0
    bge	.L_loop
    movs	r6, #0
    ldr	r0, =0x00002B08
    add	r3, r7, #0
    mul	r3, r0
    ldr	r2, =PlayerDuelData
    add	r1, r3, r2
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r6, r0
    bge	.L_skip_5
    ldr	r7, =PlayerDuelData
    add	r4, r3, #0
    add	r5, r4, r7
.L_loop_2:
    add	r0, r6, r4
    ldr	r2, =0x00002824
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    mov	r3, r8
    ldrh	r3, [r3, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    movs	r1, #1
    bl	SendCardToGraveyard
    mov	r1, r9
    ldrh	r0, [r1, #0]
    add	r0, #1
    strh	r0, [r1, #0]
    add	r6, #1
    ldrb	r2, [r5, #27]
    lsr	r1, r2, #7
    movs	r0, #63
    ldrb	r3, [r5, #28]
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_loop_2
.L_skip_5:
    mov	r7, sl
    cmp	r7, #1
    ble	.L_loop_3
    bl	ProcessCardActions
    movs	r0, #127
    b	.L_return
    .ltorg
.L_skip:
    mov	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r2, #146
    lsl	r2, r2, #4
    add	r1, r4, r2
    ldrh	r3, [r1, #0]
    lsl	r2, r3, #2
    add	r2, r2, r3
    lsl	r1, r2, #4
    sub	r1, r1, r2
    lsl	r1, r1, #2
    bl	F_0801ABF0
    movs	r0, #126
    b	.L_return
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r4, r0, #0
    movs	r5, #15
    ldrb	r0, [r4, #8]
    and	r5, r0
    cmp	r5, #1
    bne	.L_skip_6
    ldr	r0, =PlayerDuelData
    mov	r8, r0
    ldrb	r2, [r4, #9]
    movs	r0, #127
    mov	ip, r0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r6, #128
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r7, =0x00002B08
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r8
    ldr	r2, [r1, #48]
    lsl	r2, r2, #12
    lsr	r2, r2, #24
    ldrb	r0, [r4, #0]
    lsl	r3, r0, #31
    lsr	r0, r3, #31
    and	r5, r0
    lsl	r0, r5, #7
    and	r0, r6
    movs	r1, #13
    orr	r0, r1
    cmp	r2, r0
    bne	.L_skip_6
    lsr	r0, r3, #31
    ldrb	r1, [r4, #9]
    ldrh	r4, [r4, #0]
    lsl	r4, r4, #23
    lsr	r3, r4, #24
    mov	r2, ip
    and	r2, r3
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    lsr	r4, r4, #24
    add	r2, r6, #0
    and	r2, r4
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    mul	r2, r7
    add	r3, r3, r2
    add	r3, r8
    ldrh	r3, [r3, #36]
    lsl	r2, r3, #17
    lsr	r2, r2, #17
    bl	F_08018570
.L_skip_6:
    movs	r0, #0
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
