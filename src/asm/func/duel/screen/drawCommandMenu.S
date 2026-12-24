.file "drawCommandMenu.S"
.thumb
DrawCommandMenu:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #56
    movs	r0, #128
    lsl	r0, r0, #2
    str	r0, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    ldr	r0, =CommandMenu
    ldrh	r1, [r0, #4]
    lsr	r0, r1, #4
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    str	r0, [sp, #8]
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    movs	r2, #1
    lsl	r2, r0
    str	r2, [sp, #12]
    movs	r0, #15
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip
    ldr	r0, [sp, #8]
    add	r0, #1
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    str	r0, [sp, #8]
.L_skip:
    ldr	r2, =DuelFieldState
    ldrb	r4, [r2, #3]
    lsl	r0, r4, #29
    lsr	r0, r0, #30
    cmp	r0, #1
    beq	.L_skip_2
    cmp	r0, #1
    bgt	.L_skip_3
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r0, #2
    beq	.L_skip_6
    b	.L_skip_5
.L_skip_4:
    add	r1, r2, #0
    add	r1, #40
    add	r4, r2, #0
    add	r4, #41
    ldrb	r5, [r4, #0]
    lsl	r0, r5, #8
    ldrb	r1, [r1, #0]
    orr	r0, r1
    bl	GetPlacePoint
    add	r3, r0, #0
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    bne	.L_skip_5
    movs	r0, #226
    lsl	r0, r0, #15
    b	.L_skip_7
.L_skip_2:
    add	r1, r2, #0
    add	r1, #40
    add	r4, r2, #0
    add	r4, #41
    ldrb	r6, [r4, #0]
    lsl	r0, r6, #8
    ldrb	r1, [r1, #0]
    orr	r0, r1
    bl	GetFieldCursorPosition
    add	r3, r0, #0
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    bne	.L_skip_5
    movs	r0, #244
    lsl	r0, r0, #15
    b	.L_skip_7
.L_skip_6:
    add	r1, r2, #0
    add	r1, #40
    add	r4, r2, #0
    add	r4, #41
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #8
    ldrb	r1, [r1, #0]
    orr	r0, r1
    bl	GetPlacePositionLayout2
    add	r3, r0, #0
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    bne	.L_skip_5
    movs	r0, #230
    lsl	r0, r0, #15
.L_skip_7:
    orr	r3, r0
.L_skip_5:
    add	r0, r3, #6
    lsl	r1, r0, #16
    lsr	r1, r1, #16
    mov	r9, r1
    lsr	r3, r3, #16
    mov	r8, r3
    ldr	r1, =DuelFieldState
    add	r2, r1, #0
    add	r2, #41
    add	r4, r1, #0
    str	r0, [sp, #36]
    ldrb	r2, [r2, #0]
    cmp	r2, #4
    bhi	.L_skip_8
    mov	r0, r8
    sub	r0, #14
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #16]
    b	.L_skip_9
    .ltorg
.L_skip_8:
    mov	r0, r8
    add	r0, #8
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #16]
    mov	r0, r8
    add	r0, #40
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_skip_9:
    mov	r8, r0
    ldr	r3, [sp, #8]
    lsl	r1, r3, #4
    add	r0, r1, #0
    add	r0, #8
    add	r0, r9
    add	r3, r1, #0
    cmp	r0, #232
    ble	.L_skip_10
    movs	r0, #224
    sub	r0, r0, r3
    b	.L_skip_11
.L_skip_10:
    movs	r0, #6
    ldrb	r5, [r4, #3]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_12
    add	r0, r4, #0
    add	r0, #41
    ldrb	r0, [r0, #0]
    cmp	r0, #5
    bne	.L_skip_12
    mov	r0, r9
    sub	r0, #8
.L_skip_11:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
.L_skip_12:
    ldr	r1, =CommandMenu
    ldrh	r2, [r1, #6]
    lsl	r0, r2, #4
    mov	r6, r8
    sub	r0, r6, r0
    add	r5, r1, #0
    cmp	r0, #0
    bge	.L_skip_13
    lsl	r0, r2, #20
    lsr	r0, r0, #16
    mov	r8, r0
.L_skip_13:
    movs	r7, #1
    add	r0, r3, #0
    add	r0, #8
    add	r0, r9
    str	r0, [sp, #20]
.L_loop_4:
    ldr	r0, =DuelState
    ldr	r0, [r0, #24]
    lsl	r0, r0, #7
    lsr	r0, r0, #16
    asr	r0, r7
    movs	r1, #1
    and	r0, r1
    add	r1, r7, #1
    str	r1, [sp, #32]
    cmp	r0, #0
    bne	.L_skip_14
    b	.L_skip_15
.L_skip_14:
    movs	r0, #0
    cmp	r7, #1
    bls	.L_skip_16
    ldrh	r2, [r5, #6]
    cmp	r2, #1
    bls	.L_skip_16
    movs	r0, #1
.L_skip_16:
    add	r3, r0, #0
    mov	r0, r8
    sub	r0, #16
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    movs	r4, #0
    ldr	r6, =DuelState
    ldrh	r6, [r6, #24]
    lsl	r0, r6, #23
    lsr	r0, r0, #28
    cmp	r7, r0
    bne	.L_skip_17
    ldrb	r5, [r5, #2]
    lsr	r0, r5, #2
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_18
    ldr	r1, =card_command_palettes
    add	r0, r7, r1
.L_loop:
    ldrb	r4, [r0, #0]
    b	.L_skip_19
    .ltorg
.L_skip_18:
    movs	r4, #0
    ldr	r1, =card_command_palettes
.L_skip_19:
    mov	r2, r9
    sub	r2, #18
    cmp	r3, #0
    beq	.L_skip_20
    ldr	r3, =CommandMenu
    ldrb	r3, [r3, #1]
    ldr	r5, [sp, #12]
    add	r0, r3, #0
.L_loop_2:
    mul	r0, r5
    sub	r0, #16
    mov	r6, r8
    sub	r0, r6, r0
    b	.L_skip_21
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_20:
    mov	r0, r8
.L_skip_21:
    lsl	r3, r0, #16
    orr	r3, r2
    add	r0, r7, r1
    ldrb	r0, [r0, #0]
    lsl	r2, r0, #12
    lsl	r0, r7, #1
    movs	r1, #223
    lsl	r1, r1, #1
    add	r0, r0, r1
    orr	r2, r0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r3, #0
    movs	r1, #64
    bl	AddOamEntry
.L_skip_17:
    ldr	r2, [sp, #4]
    lsl	r2, r2, #4
    mov	sl, r2
    mov	r6, r8
    add	r6, sl
    ldr	r3, =CommandMenu
    ldrb	r3, [r3, #1]
    ldr	r5, [sp, #12]
    add	r0, r3, #0
    mul	r0, r5
    ldr	r1, [sp, #4]
    mul	r0, r1
    sub	r0, r6, r0
    lsl	r0, r0, #16
    mov	r2, r9
    orr	r0, r2
    lsl	r4, r4, #12
    movs	r1, #2
    add	r2, r4, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #128
    lsl	r1, r1, #8
    bl	AddOamEntry
    ldr	r3, =CommandMenu
    ldrb	r3, [r3, #1]
    add	r0, r3, #0
    mul	r0, r5
    ldr	r5, [sp, #4]
    mul	r0, r5
    sub	r0, r6, r0
    lsl	r0, r0, #16
    ldr	r1, [sp, #20]
    orr	r0, r1
    movs	r1, #5
    add	r2, r4, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #128
    lsl	r1, r1, #8
    bl	AddOamEntry
    ldr	r2, [sp, #8]
    lsl	r0, r2, #16
    movs	r5, #0
    str	r4, [sp, #48]
    str	r0, [sp, #44]
    ldr	r3, [sp, #0]
    add	r3, #64
    str	r3, [sp, #52]
    ldr	r4, [sp, #4]
    add	r4, #1
    str	r4, [sp, #40]
    add	r0, r7, #1
    str	r0, [sp, #32]
    ldr	r1, [sp, #44]
    cmp	r1, #0
    beq	.L_skip_22
    mov	r0, sl
    add	r0, #2
    add	r0, r8
    str	r0, [sp, #24]
    ldr	r2, =CommandMenu
    mov	sl, r2
    str	r6, [sp, #28]
    ldr	r0, =card_command_palettes
    add	r6, r7, r0
.L_loop_3:
    lsl	r4, r5, #4
    add	r4, #8
    add	r4, r9
    mov	r3, sl
    ldrb	r3, [r3, #1]
    ldr	r1, [sp, #12]
    add	r0, r3, #0
    mul	r0, r1
    ldr	r2, [sp, #4]
    mul	r0, r2
    ldr	r3, [sp, #24]
    sub	r0, r3, r0
    lsl	r0, r0, #16
    orr	r0, r4
    ldrb	r1, [r6, #0]
    lsl	r2, r1, #12
    lsl	r1, r5, #1
    ldr	r3, [sp, #0]
    add	r1, r3, r1
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #64
    bl	AddOamEntry
    mov	r1, sl
    ldrb	r1, [r1, #1]
    ldr	r2, [sp, #12]
    add	r0, r1, #0
    mul	r0, r2
    ldr	r3, [sp, #4]
    mul	r0, r3
    ldr	r1, [sp, #28]
    sub	r0, r1, r0
    lsl	r0, r0, #16
    orr	r4, r0
    movs	r0, #3
    ldr	r2, [sp, #48]
    orr	r2, r0
    lsl	r2, r2, #16
    add	r0, r4, #0
    movs	r1, #64
    lsr	r2, r2, #16
    bl	AddOamEntry
    add	r0, r5, #1
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    ldr	r2, [sp, #44]
    cmp	r0, r2
    bcc	.L_loop_3
.L_skip_22:
    ldr	r3, [sp, #52]
    lsl	r0, r3, #16
    lsr	r0, r0, #16
    str	r0, [sp, #0]
    ldr	r4, [sp, #40]
    lsl	r0, r4, #16
    lsr	r0, r0, #16
    str	r0, [sp, #4]
    ldr	r5, =CommandMenu
.L_skip_15:
    ldr	r6, [sp, #32]
    lsl	r0, r6, #16
    lsr	r7, r0, #16
    cmp	r7, #15
    bhi	.L_skip_23
    b	.L_loop_4
.L_skip_23:
    ldr	r1, [sp, #36]
    lsl	r0, r1, #16
    lsr	r0, r0, #16
    mov	r9, r0
    ldr	r1, =DuelFieldState
    movs	r0, #6
    ldrb	r2, [r1, #3]
    and	r0, r2
    add	r4, r1, #0
    cmp	r0, #0
    bne	.L_skip_24
    add	r0, r4, #0
    add	r0, #41
    ldrb	r0, [r0, #0]
    cmp	r0, #5
    bne	.L_skip_24
    mov	r0, r9
    sub	r0, #8
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
.L_skip_24:
    add	r0, r4, #0
    add	r0, #41
    ldrb	r0, [r0, #0]
    cmp	r0, #4
    bhi	.L_skip_25
    ldrb	r5, [r5, #1]
    ldr	r3, [sp, #12]
    add	r0, r5, #0
    mul	r0, r3
    sub	r0, #16
    ldr	r4, [sp, #16]
    add	r0, r4, r0
    lsl	r0, r0, #16
    mov	r5, r9
    orr	r5, r0
    mov	r9, r5
    movs	r1, #128
    lsl	r1, r1, #8
    ldr	r2, =0x00000401
    mov	r0, r9
.L_loop_5:
    bl	AddOamEntry
    b	.L_skip_26
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_25:
    ldrb	r5, [r5, #1]
    ldr	r6, [sp, #12]
    add	r0, r5, #0
    mul	r0, r6
    sub	r0, #16
    ldr	r1, [sp, #16]
    sub	r0, r1, r0
    lsl	r0, r0, #16
    mov	r2, r9
    orr	r2, r0
    mov	r9, r2
    movs	r1, #128
    lsl	r1, r1, #8
    ldr	r2, =0x00000401
    movs	r3, #128
    lsl	r3, r3, #6
    mov	r0, r9
    bl	AddFlippedOamEntry
.L_skip_26:
    add	sp, #56
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
