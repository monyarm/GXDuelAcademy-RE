.file "eventNpcFadeOut.S"
.thumb
EventNpcFadeOut:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    ldrh	r6, [r0, #0]
    movs	r0, #0
    mov	r9, r0
    ldr	r1, =RoomState
    movs	r2, #170
    lsl	r2, r2, #1
    add	r4, r1, r2
    ldrb	r2, [r4, #0]
    movs	r0, #2
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    movs	r3, #0
    mov	r0, r9
    strh	r0, [r1, #18]
    movs	r0, #2
    orr	r0, r2
    strb	r0, [r4, #0]
    movs	r4, #0
    ldr	r5, =UnkRam_03002EF0
.L_loop:
    movs	r0, #172
    mul	r0, r4
    add	r0, r0, r5
    ldrh	r0, [r0, #12]
    cmp	r0, r6
    beq	.L_skip_2
    cmp	r6, #36
    bne	.L_skip_3
.L_skip_2:
    lsl	r0, r4, #16
    lsr	r0, r0, #16
    movs	r1, #3
    bl	F_08001A08
    movs	r3, #1
.L_skip_3:
    add	r4, #1
    cmp	r4, #1
    bls	.L_loop
    cmp	r3, #0
    bne	.L_skip_4
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r1, =REG_BLDALPHA
    movs	r2, #128
    lsl	r2, r2, #5
    add	r0, r2, #0
    strh	r0, [r1, #0]
    sub	r1, #2
    ldr	r3, =0x0000104F
    add	r0, r3, #0
    strh	r0, [r1, #0]
    ldr	r1, =RoomState
    movs	r0, #20
    strh	r0, [r1, #18]
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    ldrh	r2, [r1, #18]
    movs	r3, #18
    ldrsh	r0, [r1, r3]
    cmp	r0, #0
    ble	.L_skip_5
    sub	r0, r2, #1
    strh	r0, [r1, #18]
    movs	r2, #18
    ldrsh	r0, [r1, r2]
    lsl	r0, r0, #4
    movs	r1, #20
    bl	Div
    add	r4, r0, #0
    ldr	r2, =REG_BLDALPHA
    movs	r0, #16
    sub	r0, r0, r4
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    lsl	r1, r4, #24
    lsr	r1, r1, #16
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_6
    .ltorg
.L_skip_5:
    movs	r3, #18
    ldrsh	r1, [r1, r3]
    movs	r0, #1
    neg	r0, r0
    cmp	r1, r0
    beq	.L_skip_7
    cmp	r1, #0
    bne	.L_skip_6
    movs	r4, #0
    ldr	r0, =UnkRam_03002EF0
    mov	r8, r0
    ldr	r7, =table_17D6F8C
    movs	r5, #220
    lsl	r5, r5, #1
    add	r5, r8
.L_loop_2:
    movs	r0, #172
    mul	r0, r4
    add	r0, r8
    ldrh	r0, [r0, #12]
    cmp	r0, r6
    beq	.L_skip_8
    cmp	r6, #36
    bne	.L_skip_9
.L_skip_8:
    ldrh	r0, [r7, #2]
    strh	r0, [r5, #0]
    movs	r0, #88
    strh	r0, [r5, #2]
    lsl	r0, r4, #16
    lsr	r0, r0, #16
    movs	r1, #176
    lsl	r1, r1, #15
    ldrh	r2, [r7, #2]
    orr	r1, r2
    bl	F_08002024
.L_skip_9:
    add	r5, #20
    add	r4, #1
    cmp	r4, #1
    bls	.L_loop_2
    ldr	r1, =RoomState
    ldrh	r0, [r1, #18]
    sub	r0, #1
    strh	r0, [r1, #18]
    b	.L_skip_6
    .ltorg
.L_skip_7:
    movs	r4, #0
    ldr	r5, =UnkRam_03002EF0
.L_loop_3:
    movs	r0, #172
    mul	r0, r4
    add	r0, r0, r5
    ldrh	r0, [r0, #12]
    cmp	r0, r6
    beq	.L_skip_10
    cmp	r6, #36
    bne	.L_skip_11
.L_skip_10:
    lsl	r0, r4, #16
    lsr	r0, r0, #16
    movs	r1, #1
    bl	F_08001A08
.L_skip_11:
    add	r4, #1
    cmp	r4, #1
    bls	.L_loop_3
    ldr	r1, =REG_BLDALPHA
    ldr	r3, =0x00001010
    add	r0, r3, #0
    strh	r0, [r1, #0]
    sub	r1, #2
    ldr	r2, =0x00003F3F
    add	r0, r2, #0
    strh	r0, [r1, #0]
    movs	r3, #1
    mov	r9, r3
.L_skip_6:
    mov	r0, r9
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
