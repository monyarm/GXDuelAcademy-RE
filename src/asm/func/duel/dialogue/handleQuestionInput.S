.file "handleQuestionInput.S"
.thumb
HandleQuestionInput:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r1, =PromptState
    ldr	r2, =PromptState_kind
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    add	r4, r1, #0
    cmp	r0, #6
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
.L_case:
    ldr	r2, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r2, r0
    movs	r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_3
    movs	r0, #163
    lsl	r0, r0, #1
    add	r1, r2, r0
    sub	r0, #70
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r0, #2
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    cmp	r2, #0
    bne	.L_skip_5
    movs	r3, #1
    add	r0, r3, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r1, =0x00000814
    add	r0, r4, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_7
    cmp	r0, #1
    beq	.L_skip_8
    movs	r0, #1
    bl	PlaySfx
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r2, =0x00000814
    add	r1, r4, r2
    movs	r2, #0
    movs	r0, #1
    strh	r0, [r1, #0]
.L_skip_8:
    ldr	r1, =0x00000816
    add	r0, r4, r1
    strh	r2, [r0, #0]
.L_skip_3:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_6:
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #192
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_9
    b	.L_skip_2
.L_skip_9:
    ldr	r1, =PromptState
    ldr	r0, =PromptState_cursor
    add	r1, r1, r0
    b	.L_skip_10
    .ltorg
.L_case_3:
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r2, [r0, #0]
    movs	r1, #1
    add	r0, r1, #0
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_11
    ldr	r2, =0x00000814
    add	r0, r4, r2
    ldrh	r0, [r0, #0]
    and	r1, r0
    add	r2, #2
    add	r0, r4, r2
    strh	r1, [r0, #0]
    b	.L_skip_12
    .ltorg
.L_skip_11:
    movs	r0, #192
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_13
    b	.L_skip_2
.L_skip_13:
    ldr	r0, =0x00000814
    add	r1, r4, r0
    b	.L_skip_10
    .ltorg
.L_case_4:
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r0, r1, r2
    ldrh	r2, [r0, #0]
    movs	r0, #1
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_14
    ldr	r1, =0x00000814
    add	r0, r4, r1
    ldrh	r1, [r0, #0]
    ldr	r2, =0x00000816
    add	r0, r4, r2
    strh	r1, [r0, #0]
    b	.L_skip_12
    .ltorg
.L_skip_14:
    movs	r3, #2
    add	r0, r3, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    cmp	r5, #0
    beq	.L_skip_15
    ldr	r1, =0x00000814
    add	r0, r4, r1
    strh	r3, [r0, #0]
.L_skip_7:
    ldr	r2, =0x00000816
    add	r0, r4, r2
    strh	r3, [r0, #0]
    b	.L_skip_3
    .ltorg
.L_skip_15:
    movs	r0, #128
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_16
    ldr	r0, =0x00000814
    add	r2, r4, r0
    ldrh	r0, [r2, #0]
    add	r0, #1
    strh	r0, [r2, #0]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #2
    bls	.L_skip_16
    strh	r5, [r2, #0]
.L_skip_16:
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #64
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_17
    b	.L_skip_2
.L_skip_17:
    ldr	r0, =0x00000814
    add	r1, r4, r0
    ldrh	r0, [r1, #0]
    sub	r0, #1
    strh	r0, [r1, #0]
    lsl	r0, r0, #24
    cmp	r0, #0
    blt	.L_skip_18
    b	.L_skip_2
.L_skip_18:
    movs	r0, #2
    strh	r0, [r1, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_19
    ldr	r2, =0x00000814
    add	r0, r4, r2
    ldrh	r2, [r0, #0]
    cmp	r2, #0
    beq	.L_skip_20
    cmp	r2, #1
    beq	.L_skip_20
    b	.L_skip_12
.L_skip_20:
    ldr	r1, =0x00000816
    add	r0, r4, r1
    b	.L_skip_21
    .ltorg
.L_skip_19:
    movs	r0, #48
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_22
    b	.L_skip_2
.L_skip_22:
    ldr	r2, =0x00000814
    add	r1, r4, r2
.L_skip_10:
    movs	r0, #1
    ldrh	r2, [r1, #0]
    sub	r0, r0, r2
    strh	r0, [r1, #0]
    b	.L_skip_2
    .ltorg
.L_case_6:
    ldr	r0, =0x00000808
    add	r7, r4, r0
    ldrh	r0, [r7, #0]
    cmp	r0, #1
    bne	.L_skip_23
    b	.L_skip_24
.L_skip_23:
    cmp	r0, #1
    bgt	.L_skip_25
    cmp	r0, #0
    beq	.L_skip_26
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_25:
    cmp	r0, #2
    bne	.L_skip_27
    b	.L_skip_28
.L_skip_27:
    b	.L_skip_2
.L_skip_26:
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r2, #1
    mov	r8, r2
    mov	r5, r8
    and	r5, r1
    cmp	r5, #0
    beq	.L_skip_29
    ldr	r1, =0x00000812
    add	r0, r4, r1
    ldrb	r1, [r0, #0]
    ldr	r2, =0x00000814
    add	r0, r4, r2
    ldrh	r2, [r0, #0]
    add	r2, #1
    cmp	r1, r2
    bne	.L_skip_30
    b	.L_skip_31
.L_skip_30:
    ldr	r1, =0x00000816
    add	r0, r4, r1
    b	.L_skip_21
    .ltorg
.L_skip_29:
    movs	r0, #16
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_32
    ldr	r2, =0x00000814
    add	r6, r4, r2
    ldrh	r4, [r6, #0]
    add	r0, r4, #0
    movs	r1, #10
    bl	__udivsi3
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #1
    sub	r4, r4, r0
    add	r4, #1
    strh	r4, [r6, #0]
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    cmp	r4, #9
    bls	.L_skip_33
    strh	r5, [r6, #0]
.L_skip_33:
    ldrh	r1, [r6, #0]
    add	r0, r1, r0
    strh	r0, [r6, #0]
    mov	r2, r8
    strh	r2, [r7, #0]
    b	.L_skip_2
    .ltorg
.L_skip_32:
    movs	r0, #32
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_34
    ldr	r0, =0x00000814
    add	r5, r4, r0
    ldrh	r4, [r5, #0]
    add	r0, r4, #0
    movs	r1, #10
    bl	__udivsi3
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r1, r0, #1
    sub	r4, r4, r1
    sub	r4, #1
    strh	r4, [r5, #0]
    lsl	r4, r4, #16
    cmp	r4, #0
    bge	.L_skip_35
    movs	r0, #9
    strh	r0, [r5, #0]
.L_skip_35:
    ldrh	r2, [r5, #0]
    add	r0, r2, r1
    strh	r0, [r5, #0]
    mov	r0, r8
    strh	r0, [r7, #0]
    b	.L_skip_2
    .ltorg
.L_skip_34:
    movs	r0, #192
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_36
    b	.L_skip_2
.L_skip_36:
    ldr	r2, =0x00000814
    add	r1, r4, r2
    ldrh	r0, [r1, #0]
    cmp	r0, #9
    bhi	.L_skip_37
    add	r0, #10
    b	.L_skip_38
    .ltorg
.L_skip_37:
    sub	r0, #10
.L_skip_38:
    strh	r0, [r1, #0]
    ldr	r0, =0x00000808
    add	r1, r4, r0
    movs	r0, #1
    strh	r0, [r1, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_24:
    movs	r0, #0
    bl	DrawOfferedTypeName
    movs	r0, #2
    strh	r0, [r7, #0]
    b	.L_skip_2
.L_skip_28:
    ldr	r0, =OBJ_PLTT + 0x180
    ldr	r2, =0x00000814
    add	r1, r4, r2
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #5
    ldr	r2, =icon_palettes
    add	r1, r1, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
    movs	r0, #0
    strh	r0, [r7, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_7:
    add	r3, r4, #0
    ldr	r0, =0x00000808
    add	r5, r3, r0
    ldrh	r0, [r5, #0]
    cmp	r0, #1
    beq	.L_skip_40
    cmp	r0, #1
    bgt	.L_skip_41
    cmp	r0, #0
    beq	.L_skip_42
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_41:
    cmp	r0, #2
    beq	.L_skip_43
    b	.L_skip_2
.L_skip_42:
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r4, #1
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_44
    ldr	r2, =0x00000812
    add	r0, r3, r2
    ldrb	r1, [r0, #0]
    add	r2, #2
    add	r0, r3, r2
    ldrh	r2, [r0, #0]
    add	r2, #1
    cmp	r1, r2
    beq	.L_skip_31
    ldr	r1, =0x00000816
    add	r0, r3, r1
.L_skip_21:
    strh	r2, [r0, #0]
.L_skip_12:
    movs	r0, #1
    bl	PlaySfx
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_31:
    movs	r0, #3
    bl	PlaySfx
    b	.L_skip_2
.L_skip_44:
    movs	r0, #32
    and	r0, r1
.L_skip_39:
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    cmp	r2, #0
    beq	.L_skip_45
    ldr	r2, =0x00000814
    add	r1, r3, r2
    ldrh	r0, [r1, #0]
    sub	r0, #1
    strh	r0, [r1, #0]
    lsl	r0, r0, #16
    cmp	r0, #0
    bge	.L_skip_46
    movs	r0, #5
    strh	r0, [r1, #0]
    b	.L_skip_46
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_45:
    movs	r0, #16
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, =0x00000814
    add	r1, r3, r0
    ldrh	r0, [r1, #0]
    add	r0, #1
    strh	r0, [r1, #0]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #5
    bls	.L_skip_46
    strh	r2, [r1, #0]
.L_skip_46:
    strh	r4, [r5, #0]
    b	.L_skip_2
    .ltorg
.L_skip_40:
    movs	r0, #1
    bl	DrawOfferedTypeName
    movs	r0, #2
    b	.L_skip_47
.L_skip_43:
    ldr	r0, =OBJ_PLTT + 0x180
    ldr	r2, =0x00000814
    add	r1, r4, r2
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #5
    ldr	r2, =icon_attribute_large_light_pal
    add	r1, r1, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
    movs	r0, #0
.L_skip_47:
    strh	r0, [r5, #0]
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
