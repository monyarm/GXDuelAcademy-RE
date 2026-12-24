.file "_F_0802503C.S"
.thumb
F_0802503C:
    push	{r4, r5, lr}
    ldr	r4, =Duelist
    ldr	r1, =0x00005630
    add	r0, r4, r1
    ldr	r2, [r0, #0]
    lsl	r0, r2, #9
    lsr	r0, r0, #24
    cmp	r0, #3
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r1, =MonsterRecord
    add	r1, #94
    movs	r3, #1
    add	r0, r3, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    ldr	r0, =0x00005669
    add	r1, r4, r0
    add	r0, r3, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_5:
    movs	r0, #255
    lsl	r0, r0, #15
    and	r2, r0
    movs	r0, #192
    lsl	r0, r0, #9
    cmp	r2, r0
    bne	.L_skip_6
    b	.L_skip_4
.L_skip_6:
    bl	F_080595CC
    cmp	r0, #0
    beq	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    ldr	r2, =EffectContext
    movs	r3, #241
    lsl	r3, r3, #3
    add	r1, r2, r3
    movs	r3, #254
    add	r0, r3, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    add	r4, r2, #0
    cmp	r0, #0
    bne	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    ldr	r1, =0x000007CA
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_11
    b	.L_skip_10
.L_skip_11:
    ldr	r2, =0x000007CC
    add	r1, r4, r2
    add	r0, r3, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_12
    b	.L_skip_10
.L_skip_12:
    ldr	r3, =0x000007BC
    add	r0, r4, r3
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r0, r0, #24
    cmp	r0, #6
    bls	.L_skip_13
    b	.L_skip_10
.L_skip_13:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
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
    bl	F_08023154
    ldr	r3, =EffectContext
    ldr	r1, =EffectContext_unk_916
    add	r0, r3, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #1
    bhi	.L_skip_14
    ldr	r2, =EffectContext_unk_918
    add	r0, r3, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #1
    bls	.L_skip_15
.L_skip_14:
    ldr	r0, =EffectContext_unk_7BC_0
    add	r3, r3, r0
    ldrh	r2, [r3, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #1
    ldr	r0, =0xFFFFFE01
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #0]
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    ldr	r1, =0x000007BC
    add	r0, r3, r1
    ldr	r1, =0xFFFFFE01
    ldrh	r2, [r0, #0]
    and	r1, r2
    b	.L_skip_16
    .ltorg
.L_case_2:
    ldr	r3, =0x00000916
    add	r0, r4, r3
    ldrh	r1, [r0, #0]
    cmp	r1, #1
    bls	.L_skip_17
    ldr	r2, =0x00000894
    add	r1, r4, r2
    ldrh	r2, [r0, #0]
    movs	r0, #0
    bl	RequestTargetSelectList
    ldr	r3, =0x000007BC
    add	r2, r4, r3
    ldr	r0, =0xFFFFFE01
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r1, #4
.L_loop:
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_8
    .ltorg
.L_skip_17:
    ldr	r2, =0x000007BC
    add	r0, r4, r2
    ldr	r1, =0xFFFFFE01
    ldrh	r3, [r0, #0]
    and	r1, r3
    movs	r2, #6
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r4, =EffectContext + EffectContext_unk_894
    add	r0, r4, #0
    add	r0, #130
    ldrh	r1, [r0, #0]
    add	r0, r4, #0
    bl	CopyTargetSelectResult
    sub	r4, #216
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #1
    ldr	r0, =0xFFFFFE01
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #0]
.L_case_4:
    ldr	r4, =EffectContext
    ldr	r0, =EffectContext_unk_918
    add	r2, r4, r0
    ldrh	r1, [r2, #0]
    cmp	r1, #1
    bls	.L_skip_19
    ldr	r3, =EffectContext_unk_916
    add	r0, r4, r3
    sub	r3, #130
    add	r1, r4, r3
    ldrh	r0, [r0, #0]
    add	r1, r0, r1
    ldrh	r2, [r2, #0]
    movs	r0, #1
    bl	RequestTargetSelectList
    ldr	r0, =EffectContext_unk_7BC_0
    add	r2, r4, r0
    ldr	r0, =0xFFFFFE01
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r1, #8
    b	.L_loop
    .ltorg
.L_skip_19:
    ldr	r2, =EffectContext_unk_7BC_0
    add	r0, r4, r2
    ldr	r1, =0xFFFFFE01
    ldrh	r3, [r0, #0]
    and	r1, r3
.L_skip_16:
    movs	r2, #10
.L_skip_18:
    orr	r1, r2
    strh	r1, [r0, #0]
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r0, =EffectContext_unk_916
    add	r1, r4, r0
    ldr	r2, =EffectContext_unk_894
    add	r0, r4, r2
    ldrh	r1, [r1, #0]
    add	r0, r1, r0
    ldr	r3, =EffectContext_unk_918
    add	r1, r4, r3
    ldrh	r1, [r1, #0]
    bl	CopyTargetSelectResult
    ldr	r0, =EffectContext_unk_7BC_0
    add	r3, r4, r0
    ldrh	r2, [r3, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #1
    ldr	r0, =0xFFFFFE01
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #0]
.L_case_6:
    ldr	r4, =EffectContext + EffectContext_unk_894
    add	r0, r4, #0
    add	r0, #128
    ldrb	r1, [r0, #0]
    add	r0, r4, #0
    bl	SortPendingEffects
    sub	r4, #216
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #1
    ldr	r0, =0xFFFFFE01
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #0]
    b	.L_skip_8
    .ltorg
.L_case_7:
    ldr	r4, =EffectContext + EffectContext_respond_to
    sub	r5, r4, #4
    ldrb	r1, [r5, #0]
    lsr	r0, r1, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    ldr	r2, =0xFFFFFDA4
    add	r0, r4, r2
    add	r1, r1, r0
    add	r0, r4, #0
    movs	r2, #24
    bl	LoadDataInWordChuncks
    bl	HandleWinCondition
    cmp	r0, #0
    beq	.L_skip_20
    movs	r1, #1
    add	r0, r1, #0
    ldrb	r3, [r5, #0]
    and	r0, r3
    strb	r0, [r5, #0]
    ldr	r0, =0xFFFFFDB9
    add	r2, r4, r0
    movs	r0, #0
    strb	r0, [r2, #0]
    ldr	r3, =0xFFFFFDB8
    add	r2, r4, r3
    add	r0, r1, #0
    ldrb	r3, [r2, #0]
    and	r0, r3
    strb	r0, [r2, #0]
    add	r0, r4, #0
    add	r0, #64
    ldrb	r2, [r0, #0]
    and	r1, r2
    strb	r1, [r0, #0]
    ldr	r0, [r4, #48]
    ldr	r1, =0xFFFC03FF
    and	r0, r1
    str	r0, [r4, #48]
    ldr	r2, =UnkRam_02019EE0
    ldr	r0, =0xFFFFFE01
    ldrh	r3, [r2, #0]
    and	r0, r3
    movs	r1, #18
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r2, =Duelist
    ldr	r0, =0x00005634
    add	r3, r2, r0
    ldr	r0, [r3, #0]
    ldr	r1, =0xFF807FFF
    and	r0, r1
    str	r0, [r3, #0]
    ldr	r1, =0x00005636
    add	r2, r2, r1
    ldr	r0, =0xFFFF807F
    ldrh	r3, [r2, #0]
    and	r0, r3
    strh	r0, [r2, #0]
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_20:
    ldrb	r2, [r5, #0]
    lsr	r1, r2, #1
    sub	r1, #1
    lsl	r1, r1, #1
    movs	r0, #1
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #0]
    movs	r1, #254
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_21
    ldr	r0, =0xFFFFFE01
    ldrh	r1, [r4, #48]
    and	r0, r1
    strh	r0, [r4, #48]
.L_skip_21:
    add	r2, r4, #0
    add	r2, #51
    movs	r0, #3
    ldrb	r3, [r2, #0]
    and	r0, r3
    movs	r1, #4
    orr	r0, r1
    strb	r0, [r2, #0]
    add	r1, r4, #0
    add	r1, #52
    movs	r0, #4
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    b	.L_skip_8
    .ltorg
.L_skip_10:
    bl	F_08023A48
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_8
    bl	F_08023D6C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_8
.L_skip_4:
    movs	r0, #0
    bl	F_08059B64
    cmp	r0, #0
    bne	.L_skip_8
.L_skip_2:
    movs	r0, #0
    b	.L_return
.L_skip_8:
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
