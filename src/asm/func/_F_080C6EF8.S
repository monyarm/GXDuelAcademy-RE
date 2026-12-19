.file "_F_080C6EF8.S"
.thumb
F_080C6EF8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #4
    ldr	r1, =UnkRam_02019D70
    movs	r0, #16
    ldrb	r2, [r1, #10]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    ldrb	r0, [r1, #0]
    cmp	r0, #0
    beq	.L_skip
    bl	F_080C6DE0
.L_skip:
    ldr	r1, =UnkRam_02019D70
    movs	r0, #4
    ldrb	r3, [r1, #8]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_2
    ldrb	r0, [r1, #0]
    cmp	r0, #2
    beq	.L_skip_3
    add	r0, r1, #0
    add	r0, #36
    movs	r1, #2
    movs	r2, #1
    bl	ObjAnimeSetAnim
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    add	r0, r1, #0
    add	r0, #36
    bl	ObjAnimeUpdate
.L_skip_4:
    ldr	r0, =UnkRam_02019D94
    movs	r1, #128
    lsl	r1, r1, #14
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
.L_skip_2:
    ldr	r5, =UnkRam_02019D70
    ldrb	r0, [r5, #0]
    cmp	r0, #0
    blt	.L_skip_5
    cmp	r0, #1
    ble	.L_skip_6
    cmp	r0, #4
    bgt	.L_skip_5
    cmp	r0, #3
    blt	.L_skip_5
.L_skip_6:
    movs	r0, #10
    ldrb	r1, [r5, #8]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_5
    add	r4, r5, #0
    add	r4, #16
    add	r0, r4, #0
    movs	r1, #0
    movs	r2, #1
    bl	ObjAnimeSetAnim
    movs	r6, #1
    add	r0, r6, #0
    ldrb	r2, [r5, #8]
    and	r0, r2
    ldr	r1, =0x00880010
    cmp	r0, #0
    bne	.L_skip_7
    ldr	r1, =0x00780010
.L_skip_7:
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    movs	r1, #1
    movs	r2, #1
    bl	ObjAnimeSetAnim
    ldrb	r5, [r5, #8]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    mvn	r0, r0
    and	r0, r6
    ldr	r1, =0x00880010
    cmp	r0, #0
    bne	.L_skip_8
    ldr	r1, =0x00780010
.L_skip_8:
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
.L_skip_5:
    ldr	r1, =UnkRam_02019D70
    ldrb	r3, [r1, #0]
    cmp	r3, #2
    bls	.L_skip_9
    ldrh	r0, [r1, #4]
    cmp	r0, #0
    bne	.L_skip_10
.L_skip_9:
    ldrh	r0, [r1, #2]
.L_skip_10:
    cmp	r0, #0
    beq	.L_skip_11
    ldr	r4, =UnkRam_02019D70
    ldrh	r1, [r4, #8]
    lsl	r0, r1, #20
    asr	r0, r0, #24
    ldr	r2, =0x00000201
    add	r0, r0, r2
    movs	r1, #196
    lsl	r1, r1, #14
    orr	r0, r1
    ldr	r2, =0x000030E0
    movs	r1, #192
    bl	AddOamEntry
    ldrh	r4, [r4, #8]
    lsl	r0, r4, #20
    asr	r0, r0, #24
    ldr	r3, =0x00001405
    add	r0, r0, r3
    movs	r1, #244
    lsl	r1, r1, #14
    orr	r0, r1
    movs	r1, #128
    movs	r2, #116
    bl	F_080E30D8
.L_skip_11:
    ldr	r0, =UnkRam_02019D70
    ldrb	r1, [r0, #0]
    add	r2, r0, #0
    cmp	r1, #4
    bls	.L_skip_12
    b	.L_skip_13
.L_skip_12:
    lsl	r0, r1, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_3
.L_case:
    movs	r5, #0
    movs	r0, #129
    lsl	r0, r0, #7
    mov	r8, r0
    ldr	r7, =UnkRam_02019D70
    movs	r6, #32
.L_loop:
    movs	r0, #240
    lsl	r0, r0, #15
    orr	r0, r6
    ldrb	r2, [r7, #8]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    movs	r2, #1
    bic	r2, r1
    lsl	r2, r2, #12
    lsl	r4, r5, #2
    add	r1, r4, #0
    add	r1, #96
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r1, r8
    bl	AddOamEntry
    movs	r0, #136
    lsl	r0, r0, #16
    orr	r0, r6
    ldrb	r3, [r7, #8]
    lsl	r2, r3, #31
    lsr	r2, r2, #31
    lsl	r2, r2, #12
    add	r4, #160
    orr	r2, r4
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r1, r8
    bl	AddOamEntry
    add	r6, #32
    add	r5, #1
    cmp	r5, #5
    ble	.L_loop
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    movs	r5, #0
    movs	r4, #16
.L_loop_2:
    movs	r0, #128
    lsl	r0, r0, #16
    orr	r0, r4
    lsl	r2, r5, #2
    movs	r1, #240
    lsl	r1, r1, #1
    add	r2, r2, r1
    movs	r3, #128
    lsl	r3, r3, #5
    add	r1, r3, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #129
    lsl	r1, r1, #7
    bl	AddOamEntry
    add	r4, #32
    add	r5, #1
    cmp	r5, #5
    ble	.L_loop_2
    b	.L_skip_13
.L_case_3:
    ldrb	r1, [r2, #8]
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_14
    ldrb	r0, [r2, #0]
    cmp	r0, #3
    bhi	.L_skip_15
    ldrb	r0, [r2, #1]
    cmp	r0, #0
    beq	.L_skip_16
.L_skip_15:
    movs	r5, #0
    movs	r4, #16
.L_loop_3:
    movs	r7, #240
    lsl	r7, r7, #15
    add	r0, r4, #0
    orr	r0, r7
    lsl	r2, r5, #3
    movs	r1, #152
    lsl	r1, r1, #2
    add	r3, r1, #0
    add	r2, r2, r3
    movs	r1, #128
    lsl	r1, r1, #5
    add	r6, r1, #0
    orr	r2, r6
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    ldr	r1, =0x000040C0
    str	r3, [sp, #0]
    bl	AddOamEntry
    add	r4, #64
    add	r5, #1
    ldr	r3, [sp, #0]
    cmp	r5, #2
    ble	.L_loop_3
    lsl	r0, r5, #6
    add	r0, #16
    orr	r0, r7
    ldr	r1, =0x00008080
    lsl	r2, r5, #3
    add	r2, r2, r3
    orr	r2, r6
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    bl	AddOamEntry
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    movs	r5, #0
    movs	r4, #16
.L_loop_4:
    movs	r0, #128
    lsl	r0, r0, #16
    orr	r0, r4
    lsl	r2, r5, #2
    movs	r3, #136
    lsl	r3, r3, #2
    add	r2, r2, r3
    movs	r3, #128
    lsl	r3, r3, #5
    add	r1, r3, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #129
    lsl	r1, r1, #7
    bl	AddOamEntry
    add	r4, #32
    add	r5, #1
    cmp	r5, #5
    ble	.L_loop_4
    b	.L_skip_13
.L_skip_14:
    movs	r0, #8
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_17
    movs	r5, #0
    movs	r4, #16
.L_loop_5:
    movs	r0, #240
    lsl	r0, r0, #15
    orr	r0, r4
    lsl	r2, r5, #3
    movs	r1, #184
    lsl	r1, r1, #2
    add	r2, r2, r1
    movs	r3, #128
    lsl	r3, r3, #5
    add	r1, r3, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    ldr	r1, =0x000040C0
    bl	AddOamEntry
    add	r4, #64
    add	r5, #1
    cmp	r5, #5
    ble	.L_loop_5
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    movs	r5, #0
    movs	r0, #129
    lsl	r0, r0, #7
    mov	r8, r0
    add	r7, r2, #0
    movs	r6, #32
.L_loop_6:
    movs	r0, #240
    lsl	r0, r0, #15
    orr	r0, r6
    ldrb	r2, [r7, #8]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    movs	r2, #1
    bic	r2, r1
    lsl	r2, r2, #12
    lsl	r4, r5, #2
    add	r1, r4, #0
    add	r1, #96
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r1, r8
    bl	AddOamEntry
    movs	r0, #136
    lsl	r0, r0, #16
    orr	r0, r6
    ldrb	r3, [r7, #8]
    lsl	r2, r3, #31
    lsr	r2, r2, #31
    lsl	r2, r2, #12
    add	r4, #160
    orr	r2, r4
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r1, r8
    bl	AddOamEntry
    add	r6, #32
    add	r5, #1
    cmp	r5, #5
    ble	.L_loop_6
.L_skip_13:
    add	sp, #4
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
