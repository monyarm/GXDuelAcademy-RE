.file "roomCleanupForMenu.S"
.thumb
RoomCleanupForMenu:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    movs	r6, #0
    ldr	r0, =UnkRam_03002EF0
    movs	r1, #228
    lsl	r1, r1, #1
    add	r5, r0, r1
.L_loop:
    lsl	r0, r6, #16
    lsr	r4, r0, #16
    add	r0, r4, #0
    bl	F_080019CC
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip
    movs	r0, #4
    ldrb	r2, [r5, #0]
    orr	r0, r2
    strb	r0, [r5, #0]
    add	r0, r4, #0
    bl	F_08001990
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r1, #5
    neg	r1, r1
    add	r0, r1, #0
    ldrb	r2, [r5, #0]
    and	r0, r2
    strb	r0, [r5, #0]
.L_skip_2:
    add	r5, #20
    add	r6, #1
    cmp	r6, #1
    bls	.L_loop
    ldr	r4, =RoomState
    movs	r0, #170
    lsl	r0, r0, #1
    add	r2, r4, r0
    movs	r0, #16
    ldrb	r1, [r2, #0]
    orr	r0, r1
    movs	r1, #32
    orr	r0, r1
    strb	r0, [r2, #0]
    bl	BgResetOffsets
    ldr	r1, =UnkRam_030030D0
    movs	r2, #210
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r0, =RoomState_unk_155
    add	r2, r4, r0
    movs	r0, #8
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #57
    neg	r1, r1
    and	r0, r1
    strb	r0, [r2, #0]
    cmp	r7, #1
    bne	.L_return
    bl	GetPlayingSong
    movs	r2, #162
    lsl	r2, r2, #1
    add	r1, r4, r2
    strh	r0, [r1, #0]
    bl	F_080E6E10
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
