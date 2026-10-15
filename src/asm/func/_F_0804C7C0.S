.file "_F_0804C7C0.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    bl	CleanupCardActions
    movs	r5, #0
    add	r7, r6, #0
    add	r7, #9
.L_loop:
    add	r4, r7, r5
    ldrb	r1, [r4, #0]
    add	r0, r6, #0
    bl	F_0802C354
    cmp	r0, #0
    beq	.L_skip_2
    ldrb	r0, [r4, #0]
    ldrh	r1, [r6, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    movs	r1, #4
    bl	SendCardToGraveyard
.L_skip_2:
    add	r5, #1
    cmp	r5, #1
    ble	.L_loop
    bl	ProcessCardActions
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #264
    mov	r8, r0
    movs	r0, #8
    mov	r1, r8
    ldrb	r1, [r1, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    ldr	r6, =EffectContext
    ldr	r2, =0x000007C6
    add	r0, r6, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #120
    beq	.L_skip_5
    cmp	r0, #128
    beq	.L_skip_6
    b	.L_skip_4
.L_skip_6:
    movs	r3, #1
    neg	r3, r3
    str	r3, [sp, #256]
    movs	r6, #0
    movs	r7, #0
    movs	r0, #0
    ldr	r1, =PlayerDuelData
    mov	sl, r1
.L_loop_3:
    movs	r5, #0
    add	r2, r0, #1
    mov	r9, r2
    movs	r1, #11
    add	r3, r0, #0
    mul	r3, r1
.L_loop_2:
    add	r0, r5, r3
    ldr	r1, =0x00005610
    add	r1, sl
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    mov	r0, r8
    add	r1, r4, #0
    str	r3, [sp, #260]
    bl	F_0802A7CC
    ldr	r3, [sp, #260]
    cmp	r0, #0
    beq	.L_skip_7
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #7
    ldr	r0, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    ldr	r2, =UnkRam_02022278
    add	r1, r1, r2
    ldr	r1, [r1, #0]
    cmp	r1, r7
    bne	.L_skip_8
    add	r6, #1
.L_skip_8:
    cmp	r1, r7
    ble	.L_skip_7
    add	r7, r1, #0
    str	r4, [sp, #256]
    movs	r6, #1
.L_skip_7:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop_2
    mov	r0, r9
    cmp	r0, #1
    ble	.L_loop_3
    cmp	r6, #0
    beq	.L_skip_4
    cmp	r6, #1
    beq	.L_skip_9
    ldr	r1, =str_there_are_several_face_up_attack_positio
    mov	r0, sp
    add	r2, r7, #0
    bl	F_080E1FF0
    mov	r0, sp
    bl	AskQuestion
    ldr	r0, =EffectContext
    movs	r3, #146
    lsl	r3, r3, #4
    add	r0, r0, r3
    strh	r7, [r0, #0]
.L_loop_4:
    movs	r0, #120
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    mov	r1, r8
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    mov	r3, r8
    ldrh	r3, [r3, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    ldr	r1, [sp, #256]
    bl	F_080184C0
    b	.L_skip_4
.L_skip_5:
    ldr	r0, =0x00F000F0
    bl	F_08009094
    cmp	r0, #0
    beq	.L_loop_4
    ldr	r5, =PlayerDuelData
    ldr	r1, =0x00005668
    add	r0, r5, r1
    ldrb	r4, [r0, #0]
    mov	r0, r8
    add	r1, r4, #0
    bl	F_0802A7CC
    cmp	r0, #0
    beq	.L_skip_11
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #7
    ldr	r0, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r0, r5, #0
    add	r0, #40
    add	r1, r1, r0
    movs	r3, #146
    lsl	r3, r3, #4
    add	r2, r6, r3
    ldr	r0, [r1, #0]
    ldrh	r2, [r2, #0]
    cmp	r0, r2
    bne	.L_skip_11
    mov	r1, r8
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    mov	r3, r8
    ldrh	r3, [r3, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    add	r1, r4, #0
    bl	F_080184C0
    b	.L_skip_4
    .ltorg
.L_skip_11:
    movs	r0, #3
    bl	F_080E6D88
    b	.L_loop_4
.L_skip_4:
    movs	r0, #0
.L_skip_10:
    add	sp, #264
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
    add	r7, r0, #0
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    mov	r8, r1
    ldr	r5, =PlayerDuelData
    ldr	r0, =0x00002B08
    mov	r4, r8
    mul	r4, r0
    add	r1, r4, r5
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r6, r0, #1
    orr	r6, r2
    cmp	r6, #0
    beq	.L_skip_12
    movs	r0, #8
    ldrb	r1, [r7, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_12
    bl	CleanupCardActions
    cmp	r6, #0
    beq	.L_skip_13
    ldr	r1, =0x00002824
    add	r0, r5, r1
    add	r4, r4, r0
    add	r5, r6, #0
.L_loop_5:
    ldrb	r0, [r4, #0]
    ldrh	r1, [r7, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    movs	r1, #16
    bl	SendCardToGraveyard
    add	r4, #1
    sub	r5, #1
    cmp	r5, #0
    bne	.L_loop_5
.L_skip_13:
    bl	ProcessCardActions
    movs	r0, #36
    mov	r1, r8
    cmp	r1, #0
    beq	.L_skip_14
    ldr	r0, =0x00008024
.L_skip_14:
    bl	F_080220D4
    mov	r0, r8
    add	r1, r6, #0
    bl	F_0801B28C
.L_skip_12:
    movs	r0, #0
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
