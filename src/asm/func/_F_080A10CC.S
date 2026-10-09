.file "_F_080A10CC.S"
.thumb
.L_loop:
    strh	r2, [r1, #0]
    add	r1, #2
    add	r0, #1
    cmp	r0, #7
    bls	.L_loop
    ldr	r4, .L_pool
    movs	r6, #0
    strh	r6, [r4, #18]
    bl	F_080E2350
    .hword 0x4D10   @ ldr	r5, [pc, #64]	@ (0x80a1124)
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
    ldr	r0, .L_pool
    ldrh	r0, [r0, #16]
    cmp	r0, #6
    bhi	.L_skip
    lsl	r0, r0, #2
    .hword 0x4904   @ ldr	r1, [pc, #16]	@ (0x80a1128)
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
.L_pool:
    .word 0x03001820
    .hword 0xB610   @ setpan	#0
    lsl	r3, r0, #8
.L_pool_2:
    .word 0x0946CE2C
.L_pool_3:
    .word .L_jumptable
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
.L_case:
    bl	F_0809DBB4
    cmp	r0, #5
    bne	.L_skip
    b	.L_skip_2
.L_case_2:
    .hword 0x480B   @ ldr	r0, [pc, #44]	@ (0x80a1180)
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    cmp	r0, #1
    bne	.L_skip
    movs	r0, #0
    bl	RoomCleanupForMenu
    .hword 0x4906   @ ldr	r1, [pc, #24]	@ (0x80a1184)
    ldrh	r0, [r1, #16]
    add	r0, #1
    strh	r0, [r1, #16]
    movs	r0, #1
    movs	r1, #1
    mov	r2, r8
    movs	r3, #1
    bl	F_080D9098
    b	.L_skip
.L_pool_4:
    .word BaseMemoryAddr
.L_pool_5:
    .word 0x03001820
.L_case_3:
    bl	F_080D16F0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip
    b	.L_skip_2
.L_case_4:
    bl	F_080D19D4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip
    bl	F_0809BF5C
    bl	F_0809BF84
    b	.L_skip_2
.L_case_5:
    movs	r0, #0
    movs	r1, #0
    bl	RoomMenuTransitionUpdate
    cmp	r0, #1
    bne	.L_skip
    bl	F_080E254C
    b	.L_skip_2
.L_case_6:
    .hword 0x4808   @ ldr	r0, [pc, #32]	@ (0x80a11e0)
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    cmp	r0, #1
    bne	.L_skip
    movs	r0, #0
    mov	r9, r0
.L_skip_2:
    .hword 0x4903   @ ldr	r1, [pc, #12]	@ (0x80a11e4)
    ldrh	r0, [r1, #16]
    add	r0, #1
    strh	r0, [r1, #16]
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_6:
    .word BaseMemoryAddr
.L_pool_7:
    .word 0x03001820
.L_case_7:
    movs	r1, #1
    mov	r9, r1
.L_skip:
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
    .hword 0x4B13   @ ldr	r3, [pc, #76]	@ (0x80a1258)
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r3, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_3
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
    .hword 0x4C0A   @ ldr	r4, [pc, #40]	@ (0x80a1258)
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
.L_skip_3:
    .hword 0x4804   @ ldr	r0, [pc, #16]	@ (0x80a1258)
    ldrh	r0, [r0, #16]
    cmp	r0, #5
    bhi	.L_skip_4
    lsl	r0, r0, #2
    .hword 0x4902   @ ldr	r1, [pc, #8]	@ (0x80a125c)
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
.L_pool_8:
    .word 0x03001820
.L_pool_9:
    .word .L_jumptable_2
.L_jumptable_2:
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
    .word .L_case_11
    .word .L_case_12
    .word .L_case_13
.L_case_8:
    movs	r0, #1
    bl	F_080E25BC
    cmp	r0, #1
    bne	.L_skip_4
    movs	r0, #1
    bl	RoomCleanupForMenu
    b	.L_skip_5
.L_case_9:
    bl	F_080DB820
    b	.L_skip_5
.L_case_10:
    bl	F_080DBB84
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_4
    bl	F_0809BF5C
    bl	F_0809BF84
    b	.L_skip_5
.L_case_11:
    movs	r0, #0
    movs	r1, #1
    bl	RoomMenuTransitionUpdate
    cmp	r0, #1
    bne	.L_skip_4
    cmp	r7, #1
    bne	.L_case_13
    bl	F_080E254C
    b	.L_skip_5
.L_case_12:
    .hword 0x4807   @ ldr	r0, [pc, #28]	@ (0x80a12dc)
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    cmp	r0, #1
    bne	.L_skip_4
    movs	r6, #0
.L_skip_5:
    .hword 0x4903   @ ldr	r1, [pc, #12]	@ (0x80a12e0)
    ldrh	r0, [r1, #16]
    add	r0, #1
    strh	r0, [r1, #16]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_10:
    .word BaseMemoryAddr
.L_pool_11:
    .word 0x03001820
.L_case_13:
    movs	r6, #1
.L_skip_4:
    add	r0, r6, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
