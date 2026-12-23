.file "_F_0809F48C.S"
.thumb
F_0809F48C:
    push	{r4, r5, r6, r7, lr}
    ldr	r2, =SysState
    ldr	r0, =0x000001F3
    add	r7, r2, r0
    ldrb	r3, [r7, #0]
    lsr	r1, r3, #6
    add	r0, #1
    add	r5, r2, r0
    movs	r6, #63
    add	r0, r6, #0
    ldrb	r3, [r5, #0]
    and	r0, r3
    lsl	r4, r0, #2
    orr	r4, r1
    cmp	r4, #1
    beq	.L_skip
    cmp	r4, #1
    bgt	.L_skip_2
    cmp	r4, #0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r4, #2
    beq	.L_skip_5
    cmp	r4, #3
    beq	.L_skip_6
    b	.L_skip_4
.L_skip_3:
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	FadeOut
    cmp	r0, #1
    bne	.L_skip_4
    movs	r0, #128
    lsl	r0, r0, #19
    strh	r4, [r0, #0]
    bl	GetPlayingSong
    ldr	r1, =RoomState
    movs	r2, #162
    lsl	r2, r2, #1
    add	r1, r1, r2
    strh	r0, [r1, #0]
    movs	r0, #0
    bl	RoomCleanupForMenu
    b	.L_skip_7
    .ltorg
.L_skip:
    bl	InitPuzzleScreen
    b	.L_skip_8
.L_skip_5:
    bl	RunPuzzleScreen
.L_skip_8:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_4
.L_skip_7:
    ldrb	r3, [r7, #0]
    lsr	r0, r3, #6
    add	r1, r6, #0
    ldrb	r2, [r5, #0]
    and	r1, r2
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    movs	r2, #3
    and	r2, r1
    lsl	r2, r2, #6
    add	r0, r6, #0
    and	r0, r3
    orr	r0, r2
    strb	r0, [r7, #0]
    lsr	r1, r1, #2
    and	r1, r6
    movs	r0, #64
    neg	r0, r0
    ldrb	r3, [r5, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r5, #0]
    b	.L_skip_4
.L_skip_6:
    movs	r0, #249
    lsl	r0, r0, #1
    add	r2, r2, r0
    ldr	r1, =0xFFFFC03F
    add	r0, r1, #0
    ldrh	r3, [r2, #0]
    and	r0, r3
    strh	r0, [r2, #0]
    add	r0, r6, #0
    ldrb	r2, [r7, #0]
    and	r0, r2
    strb	r0, [r7, #0]
    movs	r0, #64
    neg	r0, r0
    ldrb	r3, [r5, #0]
    and	r0, r3
    strb	r0, [r5, #0]
    ldrh	r0, [r5, #0]
    and	r1, r0
    strh	r1, [r5, #0]
    ldr	r0, [r5, #0]
    ldr	r1, =0xFFC03FFF
    and	r0, r1
    str	r0, [r5, #0]
    ldr	r0, =RoomState
    movs	r1, #162
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    bl	PlayMusic
.L_skip_4:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
