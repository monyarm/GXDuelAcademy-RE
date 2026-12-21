.file "eventNpcFadeIn.S"
.thumb
@ Event opcode 48: fades a character in over the given number of frames.
EventNpcFadeIn:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldrb	r1, [r0, #0]
    mov	r9, r1
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    mov	r8, r0
    movs	r2, #0
    mov	sl, r2
    ldr	r1, =RoomState
    movs	r0, #170
    lsl	r0, r0, #1
    add	r4, r1, r0
    ldrb	r2, [r4, #0]
    movs	r0, #2
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    movs	r3, #0
    mov	r0, sl
    strh	r0, [r1, #18]
    movs	r0, #2
    orr	r0, r2
    strb	r0, [r4, #0]
    movs	r5, #0
    ldr	r4, =UnkRam_03002EF0
.L_loop:
    movs	r0, #172
    mul	r0, r5
    add	r0, r0, r4
    ldrh	r0, [r0, #12]
    cmp	r0, r9
    bne	.L_skip_2
    lsl	r0, r5, #16
    lsr	r0, r0, #16
    movs	r1, #3
    bl	F_08001A08
    movs	r3, #1
.L_skip_2:
    add	r5, #1
    cmp	r5, #1
    bls	.L_loop
    cmp	r3, #0
    bne	.L_skip_3
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_3:
    ldr	r1, =REG_BLDALPHA
    movs	r0, #16
    strh	r0, [r1, #0]
    sub	r1, #2
    ldr	r2, =0x0000104F
    add	r0, r2, #0
    strh	r0, [r1, #0]
    ldr	r1, =RoomState
    movs	r0, #20
    strh	r0, [r1, #18]
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    ldrh	r0, [r1, #18]
    sub	r0, #1
    strh	r0, [r1, #18]
    lsl	r0, r0, #16
    cmp	r0, #0
    blt	.L_skip_4
    movs	r2, #18
    ldrsh	r0, [r1, r2]
    lsl	r0, r0, #4
    movs	r1, #20
    bl	Div
    add	r5, r0, #0
    ldr	r2, =REG_BLDALPHA
    lsl	r1, r5, #24
    lsr	r1, r1, #24
    movs	r0, #16
    sub	r0, r0, r5
    lsl	r0, r0, #24
    lsr	r0, r0, #16
    orr	r1, r0
    strh	r1, [r2, #0]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r1, =REG_BLDALPHA
    movs	r2, #128
    lsl	r2, r2, #5
    add	r0, r2, #0
    strh	r0, [r1, #0]
.L_skip_5:
    movs	r5, #0
    ldr	r7, =UnkRam_03002EF0
    ldr	r1, =table_17D6F8C
    movs	r0, #220
    lsl	r0, r0, #1
    add	r6, r7, r0
    mov	r2, r8
    lsl	r0, r2, #1
    add	r0, r0, r1
    mov	r8, r0
.L_loop_2:
    movs	r0, #172
    mul	r0, r5
    add	r0, r0, r7
    ldrh	r0, [r0, #12]
    cmp	r0, r9
    bne	.L_skip_6
    lsl	r0, r5, #16
    lsr	r0, r0, #16
    mov	r1, r8
    ldrh	r4, [r1, #0]
    movs	r1, #176
    lsl	r1, r1, #15
    orr	r1, r4
    bl	F_08002024
    strh	r4, [r6, #0]
    movs	r0, #88
    strh	r0, [r6, #2]
.L_skip_6:
    add	r6, #20
    add	r5, #1
    cmp	r5, #1
    bls	.L_loop_2
    ldr	r0, =RoomState
    movs	r2, #18
    ldrsh	r1, [r0, r2]
    cmp	r1, #0
    bne	.L_skip_7
    movs	r5, #0
    ldr	r4, =UnkRam_03002EF0
.L_loop_3:
    movs	r0, #172
    mul	r0, r5
    add	r0, r0, r4
    ldrh	r0, [r0, #12]
    cmp	r0, r9
    bne	.L_skip_8
    lsl	r0, r5, #16
    lsr	r0, r0, #16
    movs	r1, #1
    bl	F_08001A08
.L_skip_8:
    add	r5, #1
    cmp	r5, #1
    bls	.L_loop_3
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r0, #1
    neg	r0, r0
    cmp	r1, r0
    bne	.L_skip_9
    ldr	r1, =REG_BLDALPHA
    ldr	r2, =0x00001010
    add	r0, r2, #0
    strh	r0, [r1, #0]
    sub	r1, #2
    ldr	r2, =0x00003F3F
    add	r0, r2, #0
    strh	r0, [r1, #0]
    movs	r0, #1
    mov	sl, r0
.L_skip_9:
    mov	r0, sl
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
