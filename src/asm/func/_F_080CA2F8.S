.file "_F_080CA2F8.S"
.thumb
F_080CA2F8:
    push	{r4, r5, r6, lr}
    movs	r6, #130
    lsl	r6, r6, #15
    movs	r5, #24
    movs	r4, #5
.L_loop:
    lsr	r2, r6, #16
    add	r0, r5, #0
    movs	r1, #129
    lsl	r1, r1, #7
    bl	AddOamEntry
    movs	r0, #128
    lsl	r0, r0, #11
    add	r6, r6, r0
    add	r5, #32
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop
    ldr	r0, =StudentRankingScreen
    ldrb	r1, [r0, #0]
    add	r2, r0, #0
    cmp	r1, #4
    bls	.L_skip
    b	.L_case_6
.L_skip:
    lsl	r0, r1, #2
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
    ldrb	r0, [r2, #1]
    cmp	r0, #4
    bhi	.L_skip_2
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
    .word .L_case_9
.L_case_7:
    ldr	r0, =UnkRam_02019E48
    add	r1, r0, #0
    sub	r1, #152
    ldrb	r1, [r1, #2]
    lsr	r1, r1, #2
    add	r1, #2
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_8:
    ldr	r2, =StudentRankingScreen
    add	r0, r2, #0
    add	r0, #130
    ldrh	r0, [r0, #0]
    lsl	r3, r0, #22
    lsr	r0, r3, #24
    cmp	r0, #15
    bls	.L_skip_4
    add	r0, r2, #0
    add	r0, #128
    ldrh	r1, [r0, #0]
    ldr	r0, =0x000001FF
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    lsl	r1, r1, #23
    lsr	r1, r1, #23
    lsr	r0, r3, #24
    lsl	r0, r0, #3
    sub	r0, #120
    cmp	r1, r0
    bge	.L_skip_6
    add	r0, r2, #0
    add	r0, #152
    movs	r1, #5
    b	.L_skip_3
    .ltorg
.L_skip_5:
    add	r0, r2, #0
    add	r0, #152
    movs	r1, #6
    b	.L_skip_3
.L_skip_6:
    add	r0, r2, #0
    add	r0, #152
    movs	r1, #4
    b	.L_skip_3
.L_skip_4:
    add	r0, r2, #0
    add	r0, #152
    movs	r1, #3
.L_skip_3:
    movs	r2, #0
    bl	ObjAnimeSetAnim
    b	.L_skip_2
.L_case_9:
    ldr	r0, =UnkRam_02019E48
    add	r1, r0, #0
    sub	r1, #152
    ldrb	r1, [r1, #2]
    lsr	r2, r1, #2
    movs	r1, #3
    sub	r1, r1, r2
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r2, #0
    bl	ObjAnimeSetAnim
.L_skip_2:
    ldr	r2, =StudentRankingScreen
    add	r0, r2, #0
    add	r0, #128
    ldr	r0, [r0, #0]
    ldr	r1, =0x0003FE00
    and	r0, r1
    cmp	r0, #0
    bne	.L_case_6
    add	r0, r2, #0
    add	r0, #152
    ldr	r1, =0x00900070
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldr	r0, =UnkRam_02019E48
    ldr	r1, =0x00900070
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r0, =UnkRam_02019E48
    ldr	r1, =0x00900070
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r0, =UnkRam_02019E34
    ldr	r1, =0x009000E0
.L_skip_7:
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    b	.L_case_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r0, =UnkRam_02019E34
    movs	r1, #144
    lsl	r1, r1, #16
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
.L_case_6:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    movs	r3, #0
    cmp	r2, #21
    bhi	.L_case_11
    lsl	r0, r2, #2
    ldr	r1, =.L_jumptable_3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable_3:
    .word .L_case_10
    .word .L_case_10
    .word .L_case_10
    .word .L_case_10
    .word .L_case_10
    .word .L_case_10
    .word .L_case_10
    .word .L_case_10
    .word .L_case_11
    .word .L_case_11
    .word .L_case_11
    .word .L_case_11
    .word .L_case_12
    .word .L_case_13
    .word .L_case_14
    .word .L_case_15
    .word .L_case_11
    .word .L_case_16
    .word .L_case_11
    .word .L_case_17
    .word .L_case_17
    .word .L_case_18
.L_case_10:
    add	r3, r2, #0
    b	.L_case_11
.L_case_12:
    movs	r3, #8
    b	.L_case_11
.L_case_13:
    movs	r3, #9
    b	.L_case_11
.L_case_14:
    movs	r3, #10
    b	.L_case_11
.L_case_15:
    movs	r3, #11
    b	.L_case_11
.L_case_16:
    movs	r3, #12
    b	.L_case_11
.L_case_17:
    movs	r3, #13
    b	.L_case_11
.L_case_18:
    movs	r3, #14
.L_case_11:
    add	r0, r3, #0
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
