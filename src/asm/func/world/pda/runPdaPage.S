.file "runPdaPage.S"
.thumb
RunPdaPage:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #4
    ldr	r1, =SysState
    ldr	r0, =SysState_date_shown
    add	r1, r1, r0
    movs	r0, #64
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, =PdaScreen
    ldrb	r3, [r1, #1]
    movs	r0, #96
    and	r0, r3
    add	r6, r1, #0
    cmp	r0, #96
    beq	.L_skip_2
    ldr	r0, [r6, #0]
    movs	r1, #252
    lsl	r1, r1, #13
    and	r0, r1
    movs	r1, #240
    lsl	r1, r1, #11
    cmp	r0, r1
    bne	.L_skip_3
.L_skip_2:
    movs	r0, #96
    orr	r0, r3
    strb	r0, [r6, #1]
    b	.L_skip_4
    .ltorg
.L_skip_3:
    movs	r0, #97
    neg	r0, r0
    and	r0, r3
    movs	r1, #64
    orr	r0, r1
    strb	r0, [r6, #1]
    ldr	r0, [r6, #0]
    ldr	r1, =~PdaScreen_slide_distance_MASK
    and	r0, r1
    str	r0, [r6, #0]
    movs	r0, #0
    strh	r0, [r6, #4]
.L_skip_4:
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r6, #16]
    and	r0, r1
    strb	r0, [r6, #16]
    ldr	r0, =RunPdaNewMail+1
    str	r0, [r6, #20]
    b	.L_skip_5
    .ltorg
.L_skip:
    ldr	r4, =PdaScreen
    movs	r0, #2
    ldrb	r2, [r4, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_6
    movs	r0, #0
    bl	RunTextBox
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_6
    movs	r0, #3
    neg	r0, r0
    ldrb	r3, [r4, #0]
    and	r0, r3
    strb	r0, [r4, #0]
.L_skip_6:
    bl	PulsePdaCursor
    bl	DrawPdaMenu
    cmp	r0, #0
    bne	.L_skip_7
    b	.L_skip_5
.L_skip_7:
    ldr	r1, =PdaScreen
    movs	r0, #2
    ldrb	r2, [r1, #0]
    and	r0, r2
    add	r6, r1, #0
    cmp	r0, #0
    beq	.L_skip_8
    b	.L_skip_5
.L_skip_8:
    ldrh	r5, [r6, #0]
    lsl	r4, r5, #22
    lsr	r3, r4, #24
    mov	r9, r3
    ldr	r2, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r2, r0
    movs	r0, #64
    ldrh	r1, [r1, #0]
    and	r0, r1
    add	r7, r2, #0
    cmp	r0, #0
    beq	.L_skip_9
    add	r0, r3, #0
    movs	r1, #3
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_9
    lsr	r1, r4, #24
    sub	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    and	r0, r5
    orr	r0, r1
    strh	r0, [r6, #0]
    movs	r0, #9
    neg	r0, r0
    ldrb	r1, [r6, #1]
    and	r0, r1
    strb	r0, [r6, #1]
.L_skip_9:
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r7, r2
    movs	r0, #128
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
    ldrh	r5, [r6, #0]
    lsl	r4, r5, #22
    lsr	r0, r4, #24
    movs	r1, #3
    bl	__umodsi3
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_10
    lsr	r1, r4, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    and	r0, r5
    orr	r0, r1
    strh	r0, [r6, #0]
    movs	r0, #8
    ldrb	r3, [r6, #1]
    orr	r0, r3
    strb	r0, [r6, #1]
.L_skip_10:
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r7, r0
    movs	r0, #32
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    ldrh	r1, [r6, #0]
    mov	r8, r1
    mov	r2, r8
    lsl	r5, r2, #22
    lsr	r0, r5, #24
    cmp	r0, #1
    bls	.L_skip_11
    movs	r1, #3
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #2
    bne	.L_skip_12
    movs	r3, #163
    lsl	r3, r3, #1
    add	r1, r7, r3
    movs	r0, #64
    ldrh	r2, [r1, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_13
    movs	r0, #9
    neg	r0, r0
    ldrb	r3, [r6, #1]
    and	r0, r3
    strb	r0, [r6, #1]
.L_skip_13:
    movs	r0, #128
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_14
    movs	r0, #8
    ldrb	r1, [r6, #1]
    orr	r0, r1
    strb	r0, [r6, #1]
.L_skip_14:
    ldrh	r2, [r6, #0]
    lsr	r0, r2, #2
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    ldr	r3, =0x0000FFFE
    add	r0, r0, r3
    ldrb	r3, [r6, #1]
    lsl	r1, r3, #28
    lsr	r1, r1, #31
    add	r1, r1, r0
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    and	r0, r2
    orr	r0, r1
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    lsr	r4, r5, #24
    sub	r4, #1
    lsr	r0, r5, #24
    movs	r1, #3
    bl	__umodsi3
    sub	r4, r4, r0
    movs	r0, #255
    and	r4, r0
    lsl	r4, r4, #2
    ldr	r0, =0xFFFFFC03
    mov	r1, r8
    and	r0, r1
    orr	r0, r4
.L_skip_15:
    strh	r0, [r6, #0]
.L_skip_11:
    ldr	r4, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r4, r2
    movs	r0, #16
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_16
    ldrh	r7, [r6, #0]
    lsl	r5, r7, #22
    lsr	r0, r5, #24
    cmp	r0, #5
    bhi	.L_skip_16
    movs	r1, #3
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #2
    bne	.L_skip_17
    movs	r3, #163
    lsl	r3, r3, #1
    add	r1, r4, r3
    movs	r0, #64
    ldrh	r2, [r1, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_18
    movs	r0, #9
    neg	r0, r0
    ldrb	r3, [r6, #1]
    and	r0, r3
    strb	r0, [r6, #1]
.L_skip_18:
    movs	r0, #128
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_19
    movs	r0, #8
    ldrb	r1, [r6, #1]
    orr	r0, r1
    strb	r0, [r6, #1]
.L_skip_19:
    ldrh	r2, [r6, #0]
    lsr	r0, r2, #2
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r0, #1
    ldrb	r3, [r6, #1]
    lsl	r1, r3, #28
    lsr	r1, r1, #31
    add	r1, r1, r0
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    and	r0, r2
    orr	r0, r1
    b	.L_skip_20
    .ltorg
.L_skip_17:
    lsr	r4, r5, #24
    add	r4, #2
    lsr	r0, r5, #24
    movs	r1, #3
    bl	__umodsi3
    sub	r4, r4, r0
    movs	r0, #255
    and	r4, r0
    lsl	r4, r4, #2
    ldr	r0, =0xFFFFFC03
    and	r0, r7
    orr	r0, r4
.L_skip_20:
    strh	r0, [r6, #0]
.L_skip_16:
    add	r2, r6, #0
    ldrh	r1, [r2, #0]
    lsl	r0, r1, #22
    lsr	r0, r0, #24
    cmp	r9, r0
    beq	.L_skip_21
    ldr	r0, =0x000003FD
    and	r0, r1
    cmp	r0, #29
    bne	.L_skip_22
    mov	r0, r9
    cmp	r0, #6
    bne	.L_skip_23
    ldr	r0, =0xFFFFFC03
    and	r0, r1
    movs	r1, #20
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip_23:
    mov	r1, r9
    cmp	r1, #5
    bne	.L_skip_24
    ldr	r0, =0xFFFFFC03
    ldrh	r3, [r2, #0]
    and	r0, r3
    movs	r1, #24
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip_24:
    movs	r0, #9
    neg	r0, r0
    ldrb	r1, [r6, #1]
    and	r0, r1
    strb	r0, [r6, #1]
.L_skip_22:
    bl	F_080C4BDC
    movs	r0, #0
    bl	PlaySfx
.L_skip_21:
    ldr	r0, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r0, r0, r2
    ldrh	r1, [r0, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_25
    ldr	r2, =PdaScreen
    movs	r0, #97
.L_loop:
    neg	r0, r0
    ldrb	r3, [r2, #1]
    and	r0, r3
    movs	r1, #64
    orr	r0, r1
    strb	r0, [r2, #1]
    ldr	r0, [r2, #0]
    ldr	r1, =~PdaScreen_slide_distance_MASK
    and	r0, r1
    str	r0, [r2, #0]
    movs	r0, #0
    strh	r0, [r2, #4]
    sub	r0, #16
    ldrb	r1, [r2, #16]
    and	r0, r1
    strb	r0, [r2, #16]
    ldr	r1, =pda_pages
    movs	r0, #255
    lsl	r0, r0, #2
    ldrh	r3, [r2, #0]
    and	r0, r3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    str	r0, [r2, #20]
    movs	r0, #1
    bl	PlaySfx
    b	.L_skip_5
    .ltorg
.L_skip_25:
    movs	r4, #2
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r0, =SaveData
    ldrb	r0, [r0, #1]
    lsl	r0, r0, #26
    lsr	r0, r0, #27
    bl	F_080C52D4
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    cmp	r3, #0
    bne	.L_skip_26
    ldr	r2, =PdaScreen
    movs	r0, #97
    neg	r0, r0
    ldrb	r1, [r2, #1]
    and	r0, r1
    movs	r1, #64
    orr	r0, r1
    strb	r0, [r2, #1]
    ldr	r0, [r2, #0]
    ldr	r1, =~PdaScreen_slide_distance_MASK
    and	r0, r1
    str	r0, [r2, #0]
    strh	r3, [r2, #4]
    movs	r0, #2
    bl	PlaySfx
    movs	r0, #1
    b	.L_skip_27
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_26:
    ldr	r0, .L_pool_1
    ldr	r1, =PdaTextCanvas
    str	r4, [sp, #0]
    movs	r2, #128
    movs	r3, #1
    bl	InitTextBox
    ldr	r0, =0x000A0014
    ldr	r2, =str_you_have_too_many_forbidden_limited_card
    movs	r1, #0
    bl	ShowTextBoxFitted
    ldr	r1, =PdaScreen
    movs	r0, #2
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #3
    bl	PlaySfx
.L_skip_5:
    movs	r0, #0
.L_skip_27:
    add	sp, #4
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
.L_pool_1:
    .word 0x0202B0F0
    .ltorg
