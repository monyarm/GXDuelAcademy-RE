.file "eventGivePack.S"
.thumb
EventGivePack:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    movs	r1, #0
    mov	r9, r1
    ldrh	r0, [r0, #0]
    mov	r8, r0
    ldr	r3, =RoomState
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r3, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_21
    ldr	r7, =UnkRam_0203B610
    movs	r0, #0
    movs	r2, #0
    add	r1, r3, #0
    add	r1, #20
F_080A10CC:
    strh	r2, [r1, #0]
    add	r1, #2
    add	r0, #1
    cmp	r0, #7
    bls	F_080A10CC
    ldr	r4, =RoomState
    movs	r6, #0
    strh	r6, [r4, #18]
    bl	ClearScreenFade
    ldr	r5, =str_acquired_5_s_7
    mov	r0, r8
    bl	F_080BDC30
    add	r2, r0, #0
    add	r0, r7, #0
    add	r1, r5, #0
    bl	ReplaceStringInTemplate2
    add	r0, r7, #0
    movs	r1, #12
    bl	F_0809DBA0
    strh	r6, [r4, #16]
    movs	r1, #170
    lsl	r1, r1, #1
    add	r4, r4, r1
    movs	r0, #2
    ldrb	r1, [r4, #0]
    orr	r0, r1
    strb	r0, [r4, #0]
.L_skip_21:
    ldr	r0, =RoomState
    ldrh	r0, [r0, #16]
    cmp	r0, #6
    bhi	.L_skip_22
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_5
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable_5:
    .word .L_case_28
    .word .L_case_29
    .word .L_case_30
    .word .L_case_31
    .word .L_case_32
    .word .L_case_33
    .word .L_case_34
.L_case_28:
    bl	F_0809DBB4
    cmp	r0, #5
    bne	.L_skip_22
    b	.L_skip_23
.L_case_29:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    cmp	r0, #1
    bne	.L_skip_22
    movs	r0, #0
    bl	RoomCleanupForMenu
    ldr	r1, =RoomState
    ldrh	r0, [r1, #16]
    add	r0, #1
    strh	r0, [r1, #16]
    movs	r0, #1
    movs	r1, #1
    mov	r2, r8
    movs	r3, #1
    bl	F_080D9098
    b	.L_skip_22
    .ltorg
.L_case_30:
    bl	F_080D16F0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_22
    b	.L_skip_23
.L_case_31:
    bl	F_080D19D4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_22
    bl	F_0809BF5C
    bl	F_0809BF84
    b	.L_skip_23
.L_case_32:
    movs	r0, #0
    movs	r1, #0
    bl	RoomMenuTransitionUpdate
    cmp	r0, #1
    bne	.L_skip_22
    bl	FadeScreenToBlack
    b	.L_skip_23
.L_case_33:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    cmp	r0, #1
    bne	.L_skip_22
    movs	r0, #0
    mov	r9, r0
.L_skip_23:
    ldr	r1, =RoomState
    ldrh	r0, [r1, #16]
    add	r0, #1
    strh	r0, [r1, #16]
    b	.L_skip_22
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_34:
    movs	r1, #1
    mov	r9, r1
.L_skip_22:
    mov	r0, r9
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    movs	r6, #0
    ldrh	r2, [r0, #0]
    neg	r1, r2
    orr	r1, r2
    lsr	r7, r1, #31
    ldr	r3, =RoomState
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r3, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_24
    movs	r0, #0
    movs	r2, #0
    add	r1, r3, #0
    add	r1, #20
.L_loop_5:
    strh	r2, [r1, #0]
    add	r1, #2
    add	r0, #1
    cmp	r0, #7
    bls	.L_loop_5
    ldr	r4, =RoomState
    movs	r5, #0
    strh	r5, [r4, #18]
    bl	ClearScreenFade
    strh	r5, [r4, #16]
    movs	r1, #170
    lsl	r1, r1, #1
    add	r4, r4, r1
    movs	r0, #2
    ldrb	r2, [r4, #0]
    orr	r0, r2
    strb	r0, [r4, #0]
.L_skip_24:
    ldr	r0, =RoomState
    ldrh	r0, [r0, #16]
    cmp	r0, #5
    bhi	.L_skip_25
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_6
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable_6:
    .word .L_case_35
    .word .L_case_36
    .word .L_case_37
    .word .L_case_38
    .word .L_case_39
    .word .L_case_40
.L_case_35:
    movs	r0, #1
    bl	F_080E25BC
    cmp	r0, #1
    bne	.L_skip_25
    movs	r0, #1
    bl	RoomCleanupForMenu
    b	.L_skip_26
.L_case_36:
    bl	F_080DB820
    b	.L_skip_26
.L_case_37:
    bl	F_080DBB84
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_25
    bl	F_0809BF5C
    bl	F_0809BF84
    b	.L_skip_26
.L_case_38:
    movs	r0, #0
    movs	r1, #1
    bl	RoomMenuTransitionUpdate
    cmp	r0, #1
    bne	.L_skip_25
    cmp	r7, #1
    bne	.L_case_40
    bl	FadeScreenToBlack
    b	.L_skip_26
.L_case_39:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    cmp	r0, #1
    bne	.L_skip_25
    movs	r6, #0
.L_skip_26:
    ldr	r1, =RoomState
    ldrh	r0, [r1, #16]
    add	r0, #1
    strh	r0, [r1, #16]
    b	.L_skip_25
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_40:
    movs	r6, #1
.L_skip_25:
    add	r0, r6, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
