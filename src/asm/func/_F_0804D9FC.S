.file "_F_0804D9FC.S"
.thumb
    push	{lr}
    add	r2, r0, #0
    add	r3, r1, #0
    movs	r0, #8
    ldrb	r1, [r2, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    ldr	r0, [r2, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #224
    lsl	r1, r1, #8
    cmp	r0, r1
    bne	.L_skip_2
    add	r0, r2, #0
    add	r1, r3, #0
    bl	F_0803B424
    b	.L_skip_3
.L_skip_2:
    add	r0, r2, #0
    add	r1, r3, #0
    bl	F_08045DBC
.L_skip_3:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_4
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #128
    bne	.L_skip_5
    ldrh	r1, [r4, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    bl	F_08018850
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    movs	r1, #21
    movs	r2, #0
    movs	r3, #0
    bl	F_08026970
    movs	r0, #127
    b	.L_return_2
    .ltorg
.L_skip_5:
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x00005656
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_6
    ldrb	r4, [r4, #0]
    lsl	r1, r4, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #250
    lsl	r1, r1, #2
    bl	F_0801ABF0
    b	.L_skip_4
    .ltorg
.L_skip_6:
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    movs	r1, #250
    lsl	r1, r1, #2
    bl	F_0801ABF0
.L_skip_4:
    movs	r0, #0
.L_return_2:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #12
    add	r7, r0, #0
    movs	r0, #8
    ldrb	r1, [r7, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    ldr	r5, =EffectContext
    ldr	r4, =0x000007C6
    add	r2, r5, r4
    ldrb	r0, [r2, #0]
    add	r3, r5, #0
    cmp	r0, #126
    beq	.L_skip_9
    cmp	r0, #126
    bgt	.L_skip_10
    cmp	r0, #125
    bne	.L_skip_11
    b	.L_skip_12
.L_skip_11:
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    cmp	r0, #127
    beq	.L_skip_13
    cmp	r0, #128
    beq	.L_skip_14
    b	.L_skip_8
.L_skip_14:
    ldrh	r1, [r7, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    bl	F_08018850
    ldrb	r7, [r7, #0]
    lsl	r0, r7, #31
    lsr	r0, r0, #31
    movs	r1, #22
    movs	r2, #0
    movs	r3, #0
    bl	F_08026970
    movs	r0, #127
    b	.L_skip_15
.L_skip_13:
    ldr	r0, =PlayerDuelData
    ldr	r4, =0x00005656
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    cmp	r1, #0
    bne	.L_skip_16
    b	.L_skip_8
.L_skip_16:
    ldr	r4, =0x000007C7
    add	r0, r5, r4
    strb	r1, [r0, #0]
    ldrb	r0, [r2, #0]
    sub	r0, #1
    strb	r0, [r2, #0]
.L_skip_9:
    ldr	r0, =0x000007C7
    add	r4, r3, r0
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    bne	.L_skip_17
    b	.L_skip_8
.L_skip_17:
    movs	r0, #15
    str	r0, [sp, #0]
    movs	r0, #0
    str	r0, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    bne	.L_skip_18
    b	.L_skip_8
.L_skip_18:
    movs	r0, #1
    ldrb	r1, [r7, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_19
    b	.L_skip_20
.L_skip_19:
    ldrh	r0, [r7, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r7, #0
    movs	r1, #1
    bl	F_08072D44
    add	r5, r0, #0
    cmp	r5, #255
    beq	.L_skip_21
    add	r0, r7, #0
    add	r1, r5, #0
    bl	F_08051680
    cmp	r0, #0
    beq	.L_skip_21
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r7, [r7, #0]
    lsl	r2, r7, #23
    lsr	r2, r2, #24
    add	r1, r5, #0
    bl	F_080184C0
    ldrb	r0, [r4, #0]
    sub	r0, #1
    strb	r0, [r4, #0]
    b	.L_skip_22
    .ltorg
.L_skip_21:
    ldrh	r4, [r7, #0]
    lsl	r2, r4, #23
    lsr	r2, r2, #24
    add	r0, r7, #0
    movs	r1, #0
    bl	F_08072D44
    add	r5, r0, #0
    cmp	r5, #255
    beq	.L_skip_23
    add	r0, r7, #0
    add	r1, r5, #0
    bl	F_08051680
    cmp	r0, #0
    beq	.L_skip_23
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r7, [r7, #0]
    lsl	r2, r7, #23
    lsr	r2, r2, #24
    add	r1, r5, #0
    bl	F_080184C0
    ldr	r0, =EffectContext
    ldr	r4, =0x000007C7
    add	r0, r0, r4
    ldrb	r1, [r0, #0]
    sub	r1, #1
    strb	r1, [r0, #0]
    lsl	r1, r1, #24
    cmp	r1, #0
    beq	.L_skip_8
    b	.L_skip_24
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_23:
    movs	r2, #0
    ldr	r0, =TargetSelect
    mov	r9, r0
    ldr	r1, =UnkRam_020204C7
    mov	r8, r1
.L_loop_2:
    movs	r6, #0
    movs	r0, #11
    mul	r0, r2
    mov	r1, r9
    add	r4, r0, r1
.L_loop:
    ldrb	r5, [r4, #0]
    cmp	r5, #255
    beq	.L_skip_25
    add	r0, r7, #0
    add	r1, r5, #0
    str	r2, [sp, #8]
    bl	F_08051680
    ldr	r2, [sp, #8]
    cmp	r0, #0
    beq	.L_skip_25
    ldrb	r4, [r7, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    ldrh	r7, [r7, #0]
    lsl	r2, r7, #23
    lsr	r2, r2, #24
    add	r1, r5, #0
    bl	F_080184C0
    mov	r1, r8
.L_loop_4:
    ldrb	r0, [r1, #0]
    sub	r0, #1
    strb	r0, [r1, #0]
.L_skip_22:
    lsl	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip_8
.L_skip_24:
    movs	r0, #126
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_25:
    add	r4, #1
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop
    add	r2, #1
    cmp	r2, #1
    ble	.L_loop_2
    b	.L_skip_8
.L_skip_20:
    ldr	r0, =str_select_monster_to_destroy
    bl	AskQuestion
.L_loop_3:
    movs	r0, #125
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldr	r0, =0x00F000F0
    bl	F_08009094
    cmp	r0, #0
    beq	.L_loop_3
    ldr	r0, =PlayerDuelData
    ldr	r4, =0x00005668
    add	r0, r0, r4
    ldrb	r4, [r0, #0]
    add	r0, r7, #0
    add	r1, r4, #0
    bl	F_08051680
    cmp	r0, #0
    beq	.L_skip_26
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r7, [r7, #0]
    lsl	r2, r7, #23
    lsr	r2, r2, #24
    add	r1, r4, #0
    bl	F_080184C0
    ldr	r4, =0x000007C7
    add	r1, r5, r4
    b	.L_loop_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_26:
    movs	r0, #3
    bl	F_080E6D88
    b	.L_loop_3
.L_skip_8:
    movs	r0, #0
.L_skip_15:
    add	sp, #12
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
