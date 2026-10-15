.file "_F_08041BD0.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r6, r0, #0
    add	r7, r1, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r5, r0, #24
    cmp	r5, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r2, =EffectContext
    mov	r8, r2
    ldr	r4, =0x000007C6
    add	r4, r8
    ldrb	r0, [r4, #0]
    cmp	r0, #127
    beq	.L_skip_3
    cmp	r0, #128
    bne	.L_skip_2
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #2
    ble	.L_skip_2
    add	r0, r6, #0
    add	r1, r7, #0
    bl	F_08033BE0
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, =0x000007C7
    add	r0, r8
    strb	r5, [r0, #0]
    ldrb	r0, [r4, #0]
    sub	r0, #1
    strb	r0, [r4, #0]
.L_skip_3:
    movs	r7, #0
    ldr	r1, =PlayerDuelData
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldr	r3, =0x00002B08
    mul	r0, r3
    add	r0, r0, r1
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r7, r0
    bge	.L_skip_2
    mov	r9, r1
    ldr	r0, =card_number_to_id
    mov	sl, r0
    ldr	r1, =UnkRam_020204C7
    mov	r8, r1
.L_loop:
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    mul	r0, r3
    add	r0, r7, r0
    ldr	r1, =0x00002924
    add	r1, r9
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    movs	r1, #127
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r5, #7
    mul	r1, r3
    add	r0, r0, r1
    add	r0, r9
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r4, [r0, #0]
    mov	r2, r8
    ldrb	r0, [r2, #0]
    str	r3, [sp, #0]
    bl	F_0806FA18
    ldr	r3, [sp, #0]
    cmp	r4, r0
    bne	.L_skip_4
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    movs	r3, #0
    mov	r1, r8
    ldrb	r1, [r1, #0]
    cmp	r1, #1
    bls	.L_skip_5
    movs	r3, #16
.L_skip_5:
    add	r1, r5, #0
    movs	r2, #1
    bl	RecordMonsterSet
    mov	r2, r8
    ldrb	r0, [r2, #0]
    add	r0, #1
    strb	r0, [r2, #0]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #2
    bls	.L_skip_6
    movs	r0, #126
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    add	r7, #1
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    mul	r0, r3
    add	r0, r9
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r7, r0
    blt	.L_loop
    b	.L_skip_2
.L_skip_6:
    movs	r0, #127
    b	.L_skip_7
.L_skip_2:
    movs	r0, #0
.L_skip_7:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    ldr	r0, =EffectContext
    ldr	r2, =0x000007C6
    add	r0, r0, r2
    ldrb	r6, [r0, #0]
    cmp	r6, #127
    beq	.L_skip_10
    cmp	r6, #128
    beq	.L_skip_11
    b	.L_skip_9
.L_skip_11:
    movs	r0, #15
    ldrb	r1, [r5, #8]
    and	r0, r1
    cmp	r0, #1
    beq	.L_skip_12
    b	.L_skip_9
.L_skip_12:
    ldrb	r4, [r5, #9]
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_080616B8
    cmp	r0, #0
    bne	.L_skip_13
    b	.L_skip_9
.L_skip_13:
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_08051680
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    and	r6, r4
    lsr	r2, r6, #7
    ldr	r0, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r3, #40
    add	r1, r1, r3
    ldr	r1, [r1, #0]
    add	r0, r5, #0
    bl	F_080516C8
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    lsr	r2, r2, #24
    add	r1, r4, #0
    bl	F_080184C0
    movs	r0, #127
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
    lsr	r0, r2, #24
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r2, [r0, #0]
    ldr	r0, =0x0000145E
    cmp	r2, r0
    beq	.L_skip_14
    cmp	r2, r0
    bgt	.L_skip_15
    sub	r0, #209
    cmp	r2, r0
    beq	.L_skip_16
    b	.L_skip_9
    .ltorg
.L_skip_15:
    ldr	r0, =0x00001718
    cmp	r2, r0
    beq	.L_skip_17
    b	.L_skip_9
    .ltorg
.L_skip_16:
    ldrb	r2, [r5, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    ldrb	r2, [r5, #12]
    lsl	r1, r2, #8
    ldrb	r2, [r5, #11]
    orr	r1, r2
    bl	F_0801ABF0
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrb	r2, [r5, #12]
    lsl	r1, r2, #8
    ldrb	r5, [r5, #11]
    orr	r1, r5
    bl	F_0801ABF0
    b	.L_skip_9
.L_skip_14:
    movs	r0, #1
    ldrb	r5, [r5, #0]
    and	r0, r5
    movs	r1, #45
    cmp	r0, #0
    beq	.L_skip_18
    ldr	r1, =0x0000802D
.L_skip_18:
    add	r0, r1, #0
    movs	r1, #1
    movs	r2, #1
    bl	DrawDialogueNumber
    b	.L_skip_9
    .ltorg
.L_skip_17:
    ldrb	r0, [r5, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r4, #250
    lsl	r4, r4, #2
    add	r1, r4, #0
    bl	F_0801ABF0
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    add	r1, r4, #0
    bl	F_0801ABF0
.L_skip_9:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
