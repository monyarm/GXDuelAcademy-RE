.file "_F_0809E95C.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    sub	sp, #4
    mov	r2, sp
    ldr	r6, =0x03001820
    movs	r1, #163
    lsl	r1, r1, #1
    add	r0, r6, r1
    ldrh	r0, [r0, #0]
    movs	r1, #0
    strh	r0, [r2, #0]
    mov	r0, sp
    strh	r1, [r0, #2]
    movs	r0, #5
    mov	r1, sp
    bl	F_0809E280
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip
    bl	F_0809E334
    movs	r3, #165
    lsl	r3, r3, #1
    add	r0, r6, r3
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r5, =0x03000040
    ldr	r7, =0x00000222
    add	r4, r5, r7
    movs	r0, #64
    ldrb	r1, [r4, #0]
    orr	r0, r1
    strb	r0, [r4, #0]
    add	r3, #2
    add	r0, r6, r3
    movs	r3, #255
    add	r2, r3, #0
    ldrh	r0, [r0, #0]
    and	r2, r0
    lsl	r2, r2, #7
    ldr	r1, =0xFFFF807F
    add	r0, r1, #0
    ldrh	r7, [r4, #0]
    and	r0, r7
    orr	r0, r2
    strh	r0, [r4, #0]
    movs	r0, #167
    lsl	r0, r0, #1
    add	r4, r6, r0
    movs	r7, #137
    lsl	r7, r7, #2
    add	r2, r5, r7
    add	r0, r3, #0
    ldrb	r4, [r4, #0]
    and	r0, r4
    lsl	r0, r0, #7
    ldrh	r4, [r2, #0]
    and	r1, r4
    orr	r1, r0
    strh	r1, [r2, #0]
    sub	r7, #213
    add	r0, r6, r7
    ldrb	r0, [r0, #0]
    and	r3, r0
    lsl	r3, r3, #15
    ldr	r0, [r2, #0]
    ldr	r1, =0xFF807FFF
    and	r0, r1
    orr	r0, r3
    str	r0, [r2, #0]
    movs	r0, #249
    lsl	r0, r0, #1
    add	r2, r5, r0
    ldr	r0, =0xFFFFC03F
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r3, #128
    lsl	r3, r3, #1
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    .hword 0x480A
    ldr	r4, =0x00003844
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #7
    bl	FastModulo
    cmp	r0, #5
    bne	.L_skip_4
    bl	F_080E6E10
    ldr	r0, =0x03000040
    movs	r7, #249
    lsl	r7, r7, #1
    add	r2, r0, r7
    ldr	r0, =0xFFFFC03F
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r3, #192
    lsl	r3, r3, #2
    b	.L_skip_3
    .hword 0x0000
    .hword 0x0000
    lsl	r0, r0, #8
    .ltorg
.L_skip_4:
    .hword 0x4806
    movs	r4, #249
    lsl	r4, r4, #1
    add	r2, r0, r4
    ldr	r0, =0xFFFFC03F
    ldrh	r7, [r2, #0]
    and	r0, r7
    movs	r3, #160
    lsl	r3, r3, #1
.L_skip_3:
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #1
    b	.L_skip_5
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    .ltorg
.L_skip:
    .hword 0xF7FF
    .hword 0xFC2E, 0x2000   @ stc2	0, cr2, [lr], #-0
.L_skip_5:
    add	sp, #4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    sub	sp, #4
    movs	r7, #0
    ldr	r3, =0x03000040
    ldr	r1, =0x000001F3
    add	r0, r3, r1
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #6
    movs	r0, #250
    lsl	r0, r0, #1
    add	r1, r3, r0
    movs	r0, #63
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #2
    orr	r0, r2
    add	r4, r3, #0
    cmp	r0, #6
    bls	.L_skip_6
    b	.L_skip_7
.L_skip_6:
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
    movs	r4, #224
    lsl	r4, r4, #1
    add	r0, r4, #0
    movs	r1, #14
    bl	F_0809C760
    movs	r0, #4
    movs	r1, #28
    add	r2, r4, #0
    bl	F_080A80D4
    ldr	r3, =0x03001820
    str	r0, [r3, #36]
    ldr	r1, =0x097D7178
    ldrh	r1, [r1, #12]
    strh	r1, [r0, #10]
    ldr	r2, [r3, #36]
    movs	r0, #15
    ldrb	r1, [r2, #9]
    and	r0, r1
    movs	r1, #224
    orr	r0, r1
    strb	r0, [r2, #9]
    ldr	r1, [r3, #36]
    movs	r2, #192
    lsl	r2, r2, #3
    add	r0, r2, #0
    ldrh	r2, [r1, #12]
    orr	r0, r2
    strh	r0, [r1, #12]
    ldr	r1, [r3, #36]
    movs	r0, #31
    ldrh	r2, [r1, #20]
    and	r0, r2
    strh	r0, [r1, #20]
    ldr	r1, [r3, #36]
    movs	r0, #96
    ldrh	r2, [r1, #20]
    and	r0, r2
    strh	r0, [r1, #20]
    ldr	r1, =0x04000052
    movs	r0, #16
    strh	r0, [r1, #0]
    movs	r0, #60
    strh	r0, [r3, #18]
    ldr	r1, =0x03000040
    ldr	r3, =0x000001F3
    add	r6, r1, r3
    ldrb	r5, [r6, #0]
    lsr	r0, r5, #6
    movs	r2, #250
    lsl	r2, r2, #1
    add	r4, r1, r2
    movs	r3, #63
    add	r1, r3, #0
    ldrb	r2, [r4, #0]
    and	r1, r2
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    movs	r2, #3
    and	r2, r1
    lsl	r2, r2, #6
    add	r0, r3, #0
    and	r0, r5
    orr	r0, r2
    strb	r0, [r6, #0]
    lsr	r1, r1, #2
    and	r1, r3
    movs	r0, #64
    neg	r0, r0
    ldrb	r3, [r4, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #19
    bl	F_080E6D88
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldr	r0, =0x03001820
    ldrh	r1, [r0, #18]
    sub	r1, #1
    strh	r1, [r0, #18]
    movs	r2, #16
    and	r1, r2
    add	r5, r0, #0
    cmp	r1, #0
    beq	.L_skip_9
    ldr	r1, [r5, #36]
    movs	r2, #128
    lsl	r2, r2, #2
    add	r0, r2, #0
    ldrh	r3, [r1, #12]
    orr	r0, r3
    b	.L_skip_10
    .ltorg
.L_skip_9:
    ldr	r1, [r5, #36]
    ldr	r0, =0x0000FCFF
    ldrh	r2, [r1, #12]
    and	r0, r2
.L_skip_10:
    strh	r0, [r1, #12]
    movs	r3, #18
    ldrsh	r0, [r5, r3]
    cmp	r0, #0
    ble	.L_skip_11
    b	.L_skip_8
.L_skip_11:
    ldr	r1, =0x04000048
    ldr	r2, =0x00003F3F
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r3, =0x00003F1B
    add	r0, r3, #0
    strh	r0, [r1, #0]
    sub	r1, #10
    movs	r0, #240
    strh	r0, [r1, #0]
    add	r1, #4
    ldr	r2, =0x00001818
    add	r0, r2, #0
    strh	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #6
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =0x04000050
    ldr	r2, =0x00003FD8
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r0, #0
    strh	r0, [r1, #0]
    movs	r0, #30
    strh	r0, [r5, #18]
    movs	r0, #226
    lsl	r0, r0, #1
    movs	r1, #15
    bl	F_0809C79C
    add	r0, r5, #0
    add	r0, #40
    ldr	r1, =0x001C00F0
    ldr	r2, =0x0002001C
    ldr	r3, =0x000F01C4
    movs	r4, #128
    lsl	r4, r4, #3
    str	r4, [sp, #0]
    bl	F_080A8194
    strh	r0, [r5, #20]
    ldr	r1, =0x03000040
    ldr	r3, =0x000001F3
    add	r6, r1, r3
    ldrb	r5, [r6, #0]
    lsr	r0, r5, #6
    movs	r2, #250
    lsl	r2, r2, #1
    add	r4, r1, r2
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r5, =0x03001820
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrh	r1, [r5, #18]
    sub	r0, r1, r0
    strh	r0, [r5, #18]
    add	r1, r0, #0
    lsl	r0, r0, #16
    cmp	r0, #0
    bge	.L_skip_13
    movs	r1, #0
.L_skip_13:
    strh	r1, [r5, #18]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #3
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #18
    ldrsh	r1, [r5, r0]
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #4
    movs	r1, #30
    bl	BiosDiv
    movs	r4, #240
    sub	r4, r4, r0
    movs	r1, #18
    ldrsh	r0, [r5, r1]
    lsl	r0, r0, #3
    movs	r1, #30
    bl	BiosDiv
    movs	r2, #8
    sub	r2, r2, r0
    ldr	r0, =0x04000040
    lsl	r4, r4, #24
    lsr	r4, r4, #24
    strh	r4, [r0, #0]
    ldr	r1, =0x04000044
    ldr	r3, =0x00001830
    add	r0, r3, #0
    strh	r0, [r1, #0]
    ldr	r0, =0x04000054
    strh	r2, [r0, #0]
    movs	r1, #18
    ldrsh	r0, [r5, r1]
    cmp	r0, #0
    beq	.L_skip_14
    b	.L_skip_8
.L_skip_14:
    movs	r0, #30
    strh	r0, [r5, #18]
    ldr	r1, =0x03000040
    ldr	r2, =0x000001F3
    add	r6, r1, r2
    ldrb	r5, [r6, #0]
    lsr	r0, r5, #6
    movs	r3, #250
    lsl	r3, r3, #1
    add	r4, r1, r3
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r4, =0x03001820
    ldrh	r0, [r4, #18]
    sub	r0, #1
    strh	r0, [r4, #18]
    movs	r1, #208
    movs	r2, #18
    ldrsh	r0, [r4, r2]
    mul	r0, r1
    movs	r1, #30
    bl	BiosDiv
    add	r2, r0, #0
    add	r2, #32
    add	r0, r4, #0
    add	r0, #40
    movs	r3, #20
    ldrsh	r1, [r4, r3]
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r3, #224
    lsl	r3, r3, #13
    orr	r2, r3
    bl	F_080A8310
    movs	r1, #18
    ldrsh	r0, [r4, r1]
    cmp	r0, #0
    beq	.L_skip_15
    b	.L_skip_8
.L_skip_15:
    movs	r0, #60
    strh	r0, [r4, #18]
    ldr	r1, =0x03000040
    ldr	r2, =0x000001F3
    add	r6, r1, r2
    ldrb	r5, [r6, #0]
    lsr	r0, r5, #6
    movs	r3, #250
    lsl	r3, r3, #1
    add	r4, r1, r3
    b	.L_skip_12
    .ltorg
.L_case_5:
    ldr	r5, =0x03001820
    ldrh	r0, [r5, #18]
    sub	r0, #1
    strh	r0, [r5, #18]
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_16
    b	.L_skip_8
.L_skip_16:
    ldr	r0, [r5, #36]
    bl	F_080A8164
    movs	r4, #1
    movs	r1, #20
    ldrsh	r0, [r5, r1]
    cmp	r4, r0
    bhi	.L_skip_17
    add	r6, r5, #0
    add	r6, #40
.L_loop:
    ldmia	r6!, {r0}
    bl	F_080A8164
    add	r4, #1
    movs	r2, #20
    ldrsh	r0, [r5, r2]
    cmp	r4, r0
    bls	.L_loop
.L_skip_17:
    ldr	r1, =0x04000048
    ldr	r3, =0x00003F3F
    add	r0, r3, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00003F1F
    add	r0, r2, #0
    strh	r0, [r1, #0]
    ldr	r1, =0x03001820
    movs	r0, #30
    strh	r0, [r1, #18]
    ldr	r1, =0x03000040
    ldr	r3, =0x000001F3
    add	r6, r1, r3
    ldrb	r5, [r6, #0]
    lsr	r0, r5, #6
    movs	r2, #250
    lsl	r2, r2, #1
    add	r4, r1, r2
    b	.L_skip_12
    .ltorg
.L_case_6:
    ldr	r5, =0x03001820
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrh	r1, [r5, #18]
    sub	r0, r1, r0
    strh	r0, [r5, #18]
    add	r1, r0, #0
    lsl	r0, r0, #16
    cmp	r0, #0
    bge	.L_skip_18
    movs	r1, #0
.L_skip_18:
    strh	r1, [r5, #18]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #3
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #18
    ldrsh	r1, [r5, r0]
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #2
    movs	r1, #30
    bl	BiosDiv
    movs	r4, #8
    ldr	r2, =0x04000040
    movs	r1, #240
    strh	r1, [r2, #0]
    ldr	r3, =0x04000044
    add	r2, r0, #0
    add	r2, #36
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    movs	r1, #36
    sub	r1, r1, r0
    lsl	r1, r1, #24
    lsr	r1, r1, #16
    orr	r2, r1
    strh	r2, [r3, #0]
    ldr	r0, =0x04000054
    strh	r4, [r0, #0]
    movs	r1, #18
    ldrsh	r0, [r5, r1]
    cmp	r0, #0
    bne	.L_skip_8
    ldr	r1, =0x03000040
    ldr	r2, =0x000001F3
    add	r6, r1, r2
    ldrb	r5, [r6, #0]
    lsr	r0, r5, #6
    movs	r3, #250
    lsl	r3, r3, #1
    add	r4, r1, r3
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_7:
    ldr	r0, =0x04000048
    ldr	r1, =0x00003F3F
    add	r3, r1, #0
    strh	r3, [r0, #0]
    add	r0, #2
    strh	r3, [r0, #0]
    ldr	r1, =0x04000040
    movs	r0, #240
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r0, #160
    strh	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000DFFF
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, =0x04000050
    strh	r3, [r0, #0]
    ldr	r1, =0x04000054
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r2, =0x000001F3
    add	r6, r4, r2
    ldrb	r5, [r6, #0]
    lsr	r0, r5, #6
    movs	r3, #250
    lsl	r3, r3, #1
    add	r4, r4, r3
.L_skip_12:
    movs	r3, #63
    add	r1, r3, #0
    ldrb	r2, [r4, #0]
    and	r1, r2
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    movs	r2, #3
    and	r2, r1
    lsl	r2, r2, #6
    add	r0, r3, #0
    and	r0, r5
    orr	r0, r2
    strb	r0, [r6, #0]
    lsr	r1, r1, #2
    and	r1, r3
    movs	r0, #64
    neg	r0, r0
    ldrb	r3, [r4, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r4, #0]
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r0, #249
    lsl	r0, r0, #1
    add	r2, r3, r0
    ldr	r0, =0xFFFFC03F
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r3, #144
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r7, #1
.L_skip_8:
    add	r0, r7, #0
    add	sp, #4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
