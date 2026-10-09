.file "_F_080A0BA0.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r1, r0, #0
    movs	r0, #0
    mov	r8, r0
    ldrh	r6, [r1, #0]
    ldr	r0, =0x03000040
    ldr	r2, =0x00000209
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #5
    cmp	r0, #4
    beq	.L_skip
    cmp	r0, #5
    beq	.L_skip_2
    movs	r4, #0
    b	.L_skip_3
    .ltorg
.L_skip:
    ldrh	r4, [r1, #2]
    b	.L_skip_3
.L_skip_2:
    ldrh	r4, [r1, #4]
.L_skip_3:
    ldr	r2, =0x03001820
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r2, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    add	r5, r2, #0
    cmp	r0, #0
    bne	.L_skip_4
    movs	r2, #0
    movs	r1, #7
    add	r0, r5, #0
    add	r0, #34
.L_loop:
    strh	r2, [r0, #0]
    sub	r0, #2
    sub	r1, #1
    cmp	r1, #0
    bge	.L_loop
    movs	r7, #0
    strh	r7, [r5, #18]
    movs	r0, #3
    add	r1, r6, #0
    bl	F_08006DD8
    cmp	r0, #0
    bne	.L_skip_5
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_5:
    ldr	r1, =0x03000040
    movs	r2, #130
    lsl	r2, r2, #2
    add	r1, r1, r2
    ldr	r0, =0xFFFFFC0F
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    ldr	r0, =BaseMemoryAddr
    lsl	r1, r6, #2
    add	r1, r1, r0
    ldr	r0, =0x00005E44
    add	r1, r1, r0
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    bl	F_080E2350
    strh	r7, [r5, #16]
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r5, r0
    movs	r0, #2
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip_4:
    ldr	r0, =0x03001820
    ldrh	r3, [r0, #16]
    add	r5, r0, #0
    cmp	r3, #4
    bls	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    lsl	r0, r3, #2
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
.L_case:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    cmp	r0, #1
    bne	.L_skip_7
    movs	r0, #0
    bl	RoomCleanupForMenu
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldr	r4, =0x03000040
    movs	r0, #129
    lsl	r0, r0, #2
    add	r1, r4, r0
    ldr	r0, [r1, #0]
    cmp	r0, #0
    beq	.L_skip_9
    movs	r0, #0
    strh	r0, [r5, #18]
    ldr	r0, [r1, #0]
    bl	CallFunctionBxR0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r1, =0x00000209
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #5
    ldr	r3, =BaseMemoryAddr
    lsl	r2, r6, #2
    cmp	r0, #4
    bne	.L_skip_10
    add	r1, r2, r3
    ldr	r4, =0x00005E44
    add	r1, r1, r4
    movs	r0, #2
    ldrb	r4, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
.L_skip_10:
    add	r2, r2, r3
    ldr	r0, =0x00005E44
    add	r2, r2, r0
    movs	r0, #4
    ldrb	r1, [r2, #0]
    orr	r0, r1
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r2, #0]
.L_skip_9:
    ldrh	r0, [r5, #16]
    add	r0, #1
    strh	r0, [r5, #16]
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    add	r0, r4, #0
    movs	r1, #1
    bl	RoomMenuTransitionUpdate
    cmp	r0, #1
    bne	.L_skip_7
    bl	F_080E254C
    b	.L_skip_8
.L_case_4:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    cmp	r0, #1
    bne	.L_skip_7
    movs	r2, #0
    mov	r8, r2
.L_skip_8:
    ldr	r1, =0x03001820
    ldrh	r0, [r1, #16]
    add	r0, #1
    strh	r0, [r1, #16]
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    cmp	r4, #0
    beq	.L_skip_11
    add	r0, r4, #0
    bl	F_0809FEE8
    ldr	r1, =0x03001820
    str	r0, [r1, #12]
    movs	r4, #170
    lsl	r4, r4, #1
    add	r1, r1, r4
    movs	r0, #4
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip_11:
    bl	F_080E6EF8
    movs	r4, #1
    mov	r8, r4
.L_skip_7:
    mov	r0, r8
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
    push	{r4, r5, r6, lr}
    movs	r6, #0
    ldr	r3, =0x03001820
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r3, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_12
    movs	r0, #0
    movs	r2, #0
    add	r1, r3, #0
    add	r1, #20
.L_loop_2:
    strh	r2, [r1, #0]
    add	r1, #2
    add	r0, #1
    cmp	r0, #7
    bls	.L_loop_2
    ldr	r4, =0x03001820
    movs	r5, #0
    strh	r5, [r4, #18]
    bl	F_080E2350
    strh	r5, [r4, #16]
    movs	r1, #170
    lsl	r1, r1, #1
    add	r4, r4, r1
    movs	r0, #2
    ldrb	r1, [r4, #0]
    orr	r0, r1
    strb	r0, [r4, #0]
.L_skip_12:
    ldr	r0, =0x03001820
    ldrh	r0, [r0, #16]
    cmp	r0, #8
    bhi	.L_skip_13
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable_2:
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
    .word .L_case_11
    .word .L_case_12
    .word .L_case_13
    .word .L_case_14
.L_case_6:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    cmp	r0, #1
    bne	.L_skip_13
    movs	r0, #1
    bl	RoomCleanupForMenu
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_7:
    bl	F_080CA71C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_13
    b	.L_skip_14
.L_case_8:
    bl	F_080CAABC
    cmp	r0, #1
    bne	.L_skip_13
    b	.L_skip_14
.L_case_9:
    bl	F_080CAAF0
    cmp	r0, #1
    bne	.L_skip_13
    b	.L_skip_14
.L_case_10:
    bl	F_080CADFC
    cmp	r0, #1
    bne	.L_skip_13
    b	.L_skip_14
.L_case_11:
    bl	F_080CAE18
    cmp	r0, #1
    bne	.L_skip_13
    b	.L_skip_14
.L_case_12:
    movs	r0, #0
    movs	r1, #1
    bl	RoomMenuTransitionUpdate
    cmp	r0, #1
    bne	.L_skip_13
    bl	F_080E254C
    b	.L_skip_14
.L_case_13:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    cmp	r0, #1
    bne	.L_skip_13
    movs	r6, #0
.L_skip_14:
    ldr	r1, =0x03001820
    ldrh	r0, [r1, #16]
    add	r0, #1
    strh	r0, [r1, #16]
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_14:
    movs	r6, #1
.L_skip_13:
    add	r0, r6, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, lr}
    movs	r6, #0
    ldr	r3, =0x03001820
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r3, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_15
    movs	r0, #0
    movs	r2, #0
    add	r1, r3, #0
    add	r1, #20
.L_loop_3:
    strh	r2, [r1, #0]
    add	r1, #2
    add	r0, #1
    cmp	r0, #7
    bls	.L_loop_3
    ldr	r4, =0x03001820
    movs	r5, #0
    strh	r5, [r4, #18]
    bl	F_080E2350
    strh	r5, [r4, #16]
    movs	r1, #170
    lsl	r1, r1, #1
    add	r4, r4, r1
    movs	r0, #2
    ldrb	r1, [r4, #0]
    orr	r0, r1
    strb	r0, [r4, #0]
.L_skip_15:
    ldr	r0, =0x03001820
    ldrh	r0, [r0, #16]
    cmp	r0, #6
    bhi	.L_skip_16
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable_3:
    .word .L_case_15
    .word .L_case_16
    .word .L_case_17
    .word .L_case_18
    .word .L_case_19
    .word .L_case_20
    .word .L_case_21
.L_case_15:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    cmp	r0, #1
    bne	.L_skip_16
    movs	r0, #0
    bl	RoomCleanupForMenu
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_16:
    movs	r0, #1
    bl	F_080B0234
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_16
    b	.L_skip_17
.L_case_17:
    bl	F_080B0744
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_16
    b	.L_skip_17
.L_case_18:
    bl	F_080B06F4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_16
    b	.L_skip_17
.L_case_19:
    movs	r0, #0
    movs	r1, #0
    bl	RoomMenuTransitionUpdate
    cmp	r0, #1
    bne	.L_skip_16
    bl	F_080E254C
    b	.L_skip_17
.L_case_20:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    cmp	r0, #1
    bne	.L_skip_16
    movs	r6, #0
.L_skip_17:
    ldr	r1, =0x03001820
    ldrh	r0, [r1, #16]
    add	r0, #1
    strh	r0, [r1, #16]
    b	.L_skip_16
    .ltorg
.L_case_21:
    movs	r6, #1
.L_skip_16:
    add	r0, r6, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, lr}
    movs	r6, #0
    ldr	r3, =0x03001820
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r3, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_18
    movs	r0, #0
    movs	r2, #0
    add	r1, r3, #0
    add	r1, #20
.L_loop_4:
    strh	r2, [r1, #0]
    add	r1, #2
    add	r0, #1
    cmp	r0, #7
    bls	.L_loop_4
    ldr	r4, =0x03001820
    movs	r5, #0
    strh	r5, [r4, #18]
    bl	F_080E2350
    strh	r5, [r4, #16]
    movs	r1, #170
    lsl	r1, r1, #1
    add	r4, r4, r1
    movs	r0, #2
    ldrb	r1, [r4, #0]
    orr	r0, r1
    strb	r0, [r4, #0]
.L_skip_18:
    ldr	r0, =0x03001820
    ldrh	r0, [r0, #16]
    cmp	r0, #5
    bhi	.L_skip_19
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_4
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable_4:
    .word .L_case_22
    .word .L_case_23
    .word .L_case_24
    .word .L_case_25
    .word .L_case_26
    .word .L_case_27
.L_case_22:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    cmp	r0, #1
    bne	.L_skip_19
    movs	r0, #0
    bl	RoomCleanupForMenu
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_23:
    bl	F_080E967C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_19
    b	.L_skip_20
.L_case_24:
    bl	F_080EA480
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_19
    bl	F_0809BF5C
    bl	F_0809BF84
    b	.L_skip_20
.L_case_25:
    movs	r0, #0
    movs	r1, #1
    bl	RoomMenuTransitionUpdate
    cmp	r0, #1
    bne	.L_skip_19
    bl	F_080E254C
    b	.L_skip_20
.L_case_26:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    cmp	r0, #1
    bne	.L_skip_19
    movs	r6, #0
.L_skip_20:
    ldr	r1, =0x03001820
    ldrh	r0, [r1, #16]
    add	r0, #1
    strh	r0, [r1, #16]
    b	.L_skip_19
    .ltorg
.L_case_27:
    movs	r6, #1
.L_skip_19:
    add	r0, r6, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    movs	r1, #0
    mov	r9, r1
    ldrh	r0, [r0, #0]
    mov	r8, r0
    ldr	r3, =0x03001820
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r3, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_21
    ldr	r7, =0x0203B610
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
    ldr	r4, =0x03001820
    movs	r6, #0
    strh	r6, [r4, #18]
    bl	F_080E2350
    ldr	r5, =0x0946CE2C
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
    ldr	r0, =0x03001820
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
    ldr	r1, =0x03001820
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
    bl	F_080E254C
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
    ldr	r1, =0x03001820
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
    ldr	r3, =0x03001820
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
    ldr	r4, =0x03001820
    movs	r5, #0
    strh	r5, [r4, #18]
    bl	F_080E2350
    strh	r5, [r4, #16]
    movs	r1, #170
    lsl	r1, r1, #1
    add	r4, r4, r1
    movs	r0, #2
    ldrb	r2, [r4, #0]
    orr	r0, r2
    strb	r0, [r4, #0]
.L_skip_24:
    ldr	r0, =0x03001820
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
    bl	F_080E254C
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
    ldr	r1, =0x03001820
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
