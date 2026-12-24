.file "runActivationSettings.S"
.thumb
RunActivationSettings:
    push	{r4, r5, r6, lr}
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r5, [r0, #0]
    ldr	r0, =ScreenWork
    ldrb	r2, [r0, #0]
    add	r6, r0, #0
    cmp	r2, #4
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    lsl	r0, r2, #2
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
.L_case:
    bl	F_0808BE1C
    movs	r0, #64
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r1, =ScreenWork
    ldrb	r2, [r1, #4]
    lsl	r0, r2, #28
    lsr	r0, r0, #28
    add	r6, r1, #0
    cmp	r0, #1
    bls	.L_skip_4
    movs	r0, #1
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #3
.L_skip_5:
    strb	r0, [r6, #0]
    ldrh	r0, [r6, #2]
    sub	r0, #1
    strh	r0, [r6, #2]
    lsl	r0, r0, #16
    cmp	r0, #0
    bge	.L_skip_6
    bl	GetActivationSettingCount
    sub	r0, #1
    strh	r0, [r6, #2]
.L_skip_6:
    movs	r0, #0
    bl	PlaySfx
.L_skip_3:
    movs	r0, #128
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r1, =ScreenWork
    ldrb	r3, [r1, #4]
    lsl	r0, r3, #28
    lsr	r0, r0, #28
    add	r6, r1, #0
    cmp	r0, #2
    bhi	.L_skip_8
    movs	r0, #2
    b	.L_skip_9
    .ltorg
.L_skip_8:
    movs	r0, #4
.L_skip_9:
    strb	r0, [r6, #0]
    ldrh	r4, [r6, #2]
    add	r4, #1
    strh	r4, [r6, #2]
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    bl	GetActivationSettingCount
    cmp	r4, r0
    blt	.L_skip_10
    movs	r0, #0
    strh	r0, [r6, #2]
.L_skip_10:
    movs	r0, #0
    bl	PlaySfx
.L_skip_7:
    movs	r3, #1
    add	r0, r5, #0
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_11
    ldr	r1, =activation_setting_events
    ldr	r2, =ScreenWork
    ldrh	r4, [r2, #2]
    lsl	r0, r4, #1
    add	r0, r0, r1
    add	r1, r3, #0
    ldrh	r0, [r0, #0]
    lsl	r1, r0
    ldr	r0, [r2, #12]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    ldr	r0, [r2, #16]
    eor	r0, r1
    str	r0, [r2, #16]
.L_skip_11:
    movs	r0, #128
    lsl	r0, r0, #1
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_12
    ldr	r4, =ScreenWork
    ldrh	r1, [r4, #8]
    lsl	r0, r1, #20
    lsr	r0, r0, #20
    bl	GetCardEffectFlags
    ldr	r1, [r4, #16]
    orr	r1, r0
    str	r1, [r4, #16]
    ldrh	r2, [r4, #8]
    lsl	r0, r2, #20
    lsr	r0, r0, #20
    bl	F_0800DB44
    cmp	r0, #0
    bne	.L_skip_12
    ldr	r0, [r4, #16]
    ldr	r1, =0xFFFDFFFF
    and	r0, r1
    ldr	r1, =0xFFFBFFFF
    and	r0, r1
    str	r0, [r4, #16]
.L_skip_12:
    movs	r0, #128
    lsl	r0, r0, #2
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_13
    bl	GetActivationSettingFlags
    ldr	r1, =ScreenWork
    str	r0, [r1, #16]
.L_skip_13:
    movs	r0, #2
    and	r5, r0
    cmp	r5, #0
    bne	.L_skip_14
    b	.L_skip_2
.L_skip_14:
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x00001FFF
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =REG_BLDCNT
    movs	r3, #255
    lsl	r3, r3, #6
    add	r0, r3, #0
    strh	r0, [r1, #0]
    movs	r0, #2
    bl	PlaySfx
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    bl	F_0808BE1C
    ldr	r3, =ScreenWork
    ldrh	r0, [r3, #24]
    add	r0, #1
    strh	r0, [r3, #24]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #3
    bhi	.L_skip_15
    b	.L_skip_2
.L_skip_15:
    ldrb	r2, [r3, #4]
    lsl	r0, r2, #28
    lsr	r0, r0, #28
    sub	r0, #1
    movs	r1, #15
    and	r0, r1
    movs	r1, #16
    neg	r1, r1
    and	r1, r2
    orr	r1, r0
    strb	r1, [r3, #4]
    movs	r0, #0
    strh	r0, [r3, #24]
    strb	r0, [r3, #0]
    ldr	r2, =REG_WIN0V
    lsl	r1, r1, #28
    lsr	r0, r1, #23
    sub	r0, #32
    add	r0, #48
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    lsl	r1, r1, #1
    movs	r4, #240
    lsl	r4, r4, #24
    add	r1, r1, r4
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    bl	F_0808BE1C
    ldr	r3, =ScreenWork
    ldrh	r0, [r3, #24]
    add	r0, #1
    strh	r0, [r3, #24]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #3
    bls	.L_skip_2
    ldrb	r2, [r3, #4]
    lsl	r0, r2, #28
    lsr	r0, r0, #28
    add	r0, #1
    movs	r1, #15
    and	r0, r1
    movs	r1, #16
    neg	r1, r1
    and	r1, r2
    orr	r1, r0
    strb	r1, [r3, #4]
    movs	r0, #0
    strh	r0, [r3, #24]
    strb	r0, [r3, #0]
    ldr	r2, =REG_WIN0V
    lsl	r1, r1, #28
    lsr	r0, r1, #23
    sub	r0, #32
    add	r0, #48
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    lsl	r1, r1, #1
    movs	r3, #240
    lsl	r3, r3, #24
    add	r1, r1, r3
.L_skip_16:
    lsr	r1, r1, #16
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldrh	r0, [r6, #6]
    cmp	r0, #0
    bne	.L_skip_17
    movs	r0, #128
    lsl	r0, r0, #1
    strh	r0, [r6, #6]
.L_skip_17:
    ldrh	r0, [r6, #6]
    sub	r0, #8
    strh	r0, [r6, #6]
    ldrh	r0, [r6, #24]
    add	r0, #1
    strh	r0, [r6, #24]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #3
    bls	.L_skip_18
    ldrh	r4, [r6, #2]
    ldrh	r0, [r6, #6]
    lsr	r1, r0, #5
    sub	r0, r1, #1
    strh	r0, [r6, #2]
    cmp	r0, #0
    bge	.L_skip_19
    add	r0, r1, #7
    strh	r0, [r6, #2]
.L_skip_19:
    sub	r0, r4, #2
    bl	DrawActivationSettingRow
    strh	r4, [r6, #2]
    movs	r0, #0
    strh	r0, [r6, #24]
    strb	r0, [r6, #0]
.L_skip_18:
    bl	F_0808BE1C
    b	.L_skip_2
.L_case_5:
    add	r1, r6, #0
    movs	r0, #128
    lsl	r0, r0, #1
    ldrh	r2, [r1, #6]
    cmp	r2, r0
    bne	.L_skip_20
    movs	r0, #0
    strh	r0, [r1, #6]
.L_skip_20:
    ldrh	r0, [r1, #6]
    add	r0, #8
    strh	r0, [r1, #6]
    ldrh	r0, [r1, #24]
    add	r0, #1
    strh	r0, [r1, #24]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #3
    bls	.L_skip_21
    ldrh	r4, [r1, #2]
    ldrh	r3, [r1, #6]
    lsr	r2, r3, #5
    add	r0, r2, #4
    strh	r0, [r1, #2]
    cmp	r0, #7
    bls	.L_skip_22
    sub	r0, r2, #4
    strh	r0, [r1, #2]
.L_skip_22:
    add	r0, r4, #1
    bl	DrawActivationSettingRow
    strh	r4, [r6, #2]
    movs	r0, #0
    strh	r0, [r6, #24]
    strb	r0, [r6, #0]
.L_skip_21:
    bl	F_0808BE1C
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
