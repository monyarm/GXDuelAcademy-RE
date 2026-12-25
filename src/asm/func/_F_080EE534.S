.file "_F_080EE534.S"
.thumb
F_080EE534:
    push	{r4, r5, r6, r7, lr}
    movs	r7, #0
    ldr	r3, =SysState
    ldr	r1, =0x000001F3
    add	r0, r3, r1
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #6
    movs	r5, #250
    lsl	r5, r5, #1
    add	r1, r3, r5
    movs	r0, #63
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #2
    orr	r0, r2
    mov	ip, r3
    cmp	r0, #5
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    lsl	r0, r0, #2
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
    .word .L_case_6
.L_case:
    movs	r4, #0
    movs	r2, #0
    ldr	r0, =MapScreen
    add	r3, r0, #0
    ldrh	r0, [r3, #32]
    cmp	r4, r0
    bcs	.L_skip_3
    ldr	r0, =MapMenu
    movs	r5, #26
    ldrsh	r1, [r0, r5]
    add	r5, r0, #0
    cmp	r1, #0
    bgt	.L_skip_4
.L_loop:
    add	r2, #1
    ldrh	r0, [r3, #32]
    cmp	r2, r0
    bcs	.L_skip_3
    lsl	r0, r2, #3
    sub	r0, r0, r2
    lsl	r0, r0, #2
    add	r0, r0, r5
    movs	r1, #26
    ldrsh	r0, [r0, r1]
    cmp	r0, #0
    ble	.L_loop
.L_skip_4:
    movs	r4, #1
.L_skip_3:
    ldr	r1, =MapScreen
    add	r1, #44
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    movs	r4, #1
.L_skip_5:
    cmp	r4, #0
    beq	.L_skip_6
    b	.L_skip_2
.L_skip_6:
    ldr	r6, =0x000001F3
    add	r6, ip
    ldrb	r5, [r6, #0]
    lsr	r0, r5, #6
    movs	r4, #250
    lsl	r4, r4, #1
    add	r4, ip
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldr	r4, =MapScreen
    ldr	r0, [r4, #12]
    movs	r1, #4
    bl	Mod
    add	r5, r0, #0
    cmp	r5, #0
    bne	.L_skip_8
    ldr	r0, [r4, #12]
    movs	r1, #4
    bl	Div
    ldrh	r1, [r4, #32]
    cmp	r0, r1
    bcc	.L_skip_9
    str	r5, [r4, #12]
    ldr	r1, =SysState
    ldr	r2, =0x000001F3
    add	r6, r1, r2
    ldrb	r5, [r6, #0]
    lsr	r0, r5, #6
    add	r2, #1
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
    ldrb	r5, [r4, #0]
    and	r0, r5
    orr	r0, r1
    strb	r0, [r4, #0]
    b	.L_skip_8
    .ltorg
.L_skip_9:
    bl	SlideInMapMenuEntry
.L_skip_8:
    ldr	r1, =MapScreen
    ldr	r0, [r1, #12]
    add	r0, #1
    str	r0, [r1, #12]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r2, =MapMenu
    ldr	r5, =MapScreen
    ldrh	r3, [r5, #32]
    sub	r1, r3, #1
    lsl	r0, r1, #3
    sub	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, r0, r2
    movs	r1, #26
    ldrsh	r0, [r0, r1]
    cmp	r0, #0
    ble	.L_skip_10
    b	.L_skip_2
.L_skip_10:
    movs	r4, #0
    cmp	r4, r3
    bcs	.L_skip_11
.L_loop_2:
    add	r0, r4, #0
    bl	SlideOutMapMenuEntry
    add	r4, #1
    ldrh	r2, [r5, #32]
    cmp	r4, r2
    bcc	.L_loop_2
.L_skip_11:
    ldr	r1, =MapScreen
    add	r1, #44
    movs	r0, #1
    ldrb	r5, [r1, #0]
    orr	r0, r5
    strb	r0, [r1, #0]
    ldr	r1, =SysState
    ldr	r0, =0x000001F3
    add	r6, r1, r0
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r2, =MapMenu
    ldr	r0, =MapScreen
    ldrh	r1, [r0, #32]
    sub	r1, #1
    lsl	r0, r1, #3
    sub	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, r0, r2
    movs	r1, #26
    ldrsh	r0, [r0, r1]
    cmp	r0, #0
    bgt	.L_skip_2
    ldr	r6, =0x000001F3
    add	r6, ip
    ldrb	r5, [r6, #0]
    lsr	r0, r5, #6
    movs	r4, #250
    lsl	r4, r4, #1
    add	r4, ip
    b	.L_skip_7
    .ltorg
.L_case_5:
    ldr	r0, =MapScreen
    add	r4, r0, #0
    add	r4, #44
    movs	r0, #1
    ldrb	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    bl	SlideInLocationPicture
    cmp	r0, #1
    bne	.L_skip_2
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r4, #0]
    and	r0, r2
    strb	r0, [r4, #0]
    ldr	r1, =SysState
    ldr	r5, =0x000001F3
    add	r6, r1, r5
.L_skip_12:
    ldrb	r5, [r6, #0]
    lsr	r0, r5, #6
    movs	r2, #250
    lsl	r2, r2, #1
    add	r4, r1, r2
.L_skip_7:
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
    ldrb	r5, [r4, #0]
    and	r0, r5
    orr	r0, r1
    strb	r0, [r4, #0]
    b	.L_skip_2
    .ltorg
.L_case_6:
    movs	r0, #1
    bl	ShowMapCursor
    movs	r0, #1
    bl	ShowMapPins
    bl	FreeMapMenuSprites
    ldr	r1, =MapScreen
    movs	r0, #0
    str	r0, [r1, #12]
    ldr	r0, =SysState
    movs	r1, #249
    lsl	r1, r1, #1
    add	r2, r0, r1
    ldr	r0, =0xFFFFC03F
    ldrh	r5, [r2, #0]
    and	r0, r5
    movs	r1, #128
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r7, #1
.L_skip_2:
    bl	RunMapAreaName
    cmp	r7, #0
    bne	.L_skip_13
    bl	MoveMapMenu
    bl	PlaceMapCharacterIcons
.L_skip_13:
    ldr	r0, =MapScreen
    add	r4, r0, #0
    add	r4, #44
    movs	r0, #1
    ldrb	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_14
    bl	SlideInLocationPicture
    cmp	r0, #1
    bne	.L_skip_14
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r4, #0]
    and	r0, r2
    strb	r0, [r4, #0]
.L_skip_14:
    add	r0, r7, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
