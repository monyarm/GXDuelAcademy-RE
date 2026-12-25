.file "drawNameEntryPage.S"
.thumb
DrawNameEntryPage:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    ldr	r4, =ScreenWork
    ldrh	r0, [r4, #0]
    lsl	r1, r0, #21
    lsr	r1, r1, #28
    movs	r0, #1
    lsl	r0, r1
    movs	r2, #9
    neg	r2, r2
    add	r1, r2, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #0]
    ldr	r1, =TextState
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    movs	r0, #21
    movs	r1, #13
    bl	InitTextCanvas
    ldrh	r4, [r4, #0]
    lsl	r0, r4, #21
    lsr	r0, r0, #28
    cmp	r0, #6
    bhi	.L_skip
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
    .word .L_case
.L_case_2:
    ldr	r1, =keyboard_jp_1
    mov	r8, r1
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r2, =keyboard_jp_2
    mov	r8, r2
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r0, =keyboard_jp_3
    b	.L_skip_2
    .ltorg
.L_case_5:
    ldr	r1, =keyboard_jp_4
    mov	r8, r1
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    ldr	r2, =keyboard_jp_5
    mov	r8, r2
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case:
    ldr	r0, =keyboard_jp_0
.L_skip_2:
    mov	r8, r0
.L_skip:
    movs	r1, #2
    mov	sl, r1
    ldr	r0, =ScreenWork
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #21
    lsr	r0, r1, #28
    cmp	r0, #5
    bhi	.L_skip_3
    movs	r2, #0
    str	r2, [sp, #4]
    mov	r9, r2
.L_loop:
    movs	r6, #1
    ldr	r0, [sp, #0]
    cmp	r0, #0
    beq	.L_skip_4
    movs	r6, #2
.L_skip_4:
    movs	r7, #0
    mov	r1, r8
    ldrh	r5, [r1, #0]
    movs	r2, #2
    add	r8, r2
    ldr	r0, =0x0000FFFF
    cmp	r5, r0
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    ldr	r1, [sp, #0]
    cmp	r1, #0
    beq	.L_skip_7
    lsl	r2, r6, #16
    lsr	r2, r2, #16
    mov	r0, sl
    lsl	r3, r0, #16
    lsr	r3, r3, #16
    movs	r0, #1
    add	r1, r5, #0
    bl	DrawShadowedCharacter
    b	.L_skip_8
    .ltorg
.L_skip_7:
    lsl	r1, r5, #24
    lsr	r1, r1, #24
    lsl	r2, r6, #16
    lsr	r2, r2, #16
    mov	r0, sl
    lsl	r4, r0, #16
    lsr	r4, r4, #16
    movs	r0, #0
    add	r3, r4, #0
    bl	DrawShadowedCharacter
    lsr	r1, r5, #8
    add	r2, r6, #0
    add	r2, #8
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r0, #0
    add	r3, r4, #0
    bl	DrawShadowedCharacter
.L_skip_8:
    add	r6, #16
    cmp	r7, #4
    bne	.L_skip_9
    add	r6, #8
.L_skip_9:
    add	r7, #1
    cmp	r7, #9
    bgt	.L_skip_10
    mov	r1, r8
    ldrh	r5, [r1, #0]
    movs	r2, #2
    add	r8, r2
    ldr	r0, =0x0000FFFF
    cmp	r5, r0
    bne	.L_skip_5
    movs	r1, #1
    str	r1, [sp, #4]
.L_skip_10:
    ldr	r2, [sp, #4]
    cmp	r2, #0
    beq	.L_skip_11
    b	.L_skip_6
.L_skip_11:
    movs	r0, #16
    add	sl, r0
    movs	r1, #1
    add	r9, r1
    mov	r2, r9
    cmp	r2, #5
    ble	.L_loop
    b	.L_skip_6
    .ltorg
.L_skip_3:
    lsr	r0, r1, #28
    sub	r0, #6
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #8]
    movs	r0, #0
    mov	r9, r0
    b	.L_skip_12
.L_loop_4:
    movs	r7, #0
    mov	r1, sl
    lsl	r4, r1, #16
    b	.L_skip_13
.L_loop_2:
    cmp	r1, #127
    bls	.L_skip_14
    lsl	r2, r6, #16
    lsr	r2, r2, #16
    movs	r0, #1
    lsr	r3, r4, #16
    bl	DrawShadowedCharacter
    add	r6, #16
    add	r5, #2
    add	r7, #1
    b	.L_skip_15
.L_skip_14:
    lsl	r2, r6, #16
    lsr	r2, r2, #16
    movs	r0, #0
    lsr	r3, r4, #16
    bl	DrawShadowedCharacter
    add	r6, #8
    add	r5, #1
.L_skip_15:
    add	r7, #1
.L_skip_13:
    cmp	r7, #7
    bgt	.L_skip_16
    movs	r0, #0
    ldrsb	r0, [r5, r0]
    ldrb	r2, [r5, #0]
    cmp	r0, #0
    blt	.L_skip_17
    ldrb	r1, [r5, #0]
    b	.L_skip_18
.L_skip_17:
    ldrb	r0, [r5, #0]
    lsl	r1, r0, #8
    ldrb	r0, [r5, #1]
    orr	r1, r0
.L_skip_18:
    cmp	r2, #0
    bne	.L_loop_2
.L_skip_16:
    movs	r6, #90
    mov	r1, r8
    add	r1, #1
    ldr	r0, [sp, #8]
    bl	GetMiscStrings
    add	r5, r0, #0
    cmp	r5, #0
    beq	.L_skip_6
    movs	r7, #0
    movs	r1, #16
    add	r1, sl
    mov	r8, r1
    mov	r4, r9
    add	r4, #1
    b	.L_skip_19
.L_loop_3:
    cmp	r1, #127
    bls	.L_skip_20
    lsl	r2, r6, #16
    lsr	r2, r2, #16
    mov	r0, sl
    lsl	r3, r0, #16
    lsr	r3, r3, #16
    movs	r0, #1
    bl	DrawShadowedCharacter
    add	r6, #16
    add	r5, #2
    add	r7, #1
    b	.L_skip_21
.L_skip_20:
    lsl	r2, r6, #16
    lsr	r2, r2, #16
    mov	r0, sl
    lsl	r3, r0, #16
    lsr	r3, r3, #16
    movs	r0, #0
    bl	DrawShadowedCharacter
    add	r6, #8
    add	r5, #1
.L_skip_21:
    add	r7, #1
.L_skip_19:
    cmp	r7, #7
    bgt	.L_skip_22
    movs	r0, #0
    ldrsb	r0, [r5, r0]
    ldrb	r2, [r5, #0]
    cmp	r0, #0
    blt	.L_skip_23
    ldrb	r1, [r5, #0]
    b	.L_skip_24
.L_skip_23:
    ldrb	r0, [r5, #0]
    lsl	r1, r0, #8
    ldrb	r0, [r5, #1]
    orr	r1, r0
.L_skip_24:
    cmp	r2, #0
    bne	.L_loop_3
.L_skip_22:
    mov	sl, r8
    mov	r9, r4
.L_skip_12:
    mov	r1, r9
    cmp	r1, #5
    bgt	.L_skip_6
    movs	r6, #2
    lsl	r4, r1, #1
    ldr	r0, [sp, #8]
    add	r1, r4, #0
    bl	GetMiscStrings
    add	r5, r0, #0
    mov	r8, r4
    cmp	r5, #0
    bne	.L_loop_4
.L_skip_6:
    ldr	r0, =VRAM + 0x83A0
    movs	r1, #0
    bl	CopyTextToBg
    ldr	r2, =VRAM + 0x110E
    mov	r8, r2
    movs	r0, #29
    movs	r1, #0
    mov	r9, r1
.L_loop_6:
    mov	r4, r9
    add	r4, #1
    mov	r3, r8
    add	r3, #64
    mov	r2, r8
    movs	r7, #20
.L_loop_5:
    add	r1, r0, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    strh	r1, [r2, #0]
    add	r2, #2
    sub	r7, #1
    cmp	r7, #0
    bge	.L_loop_5
    mov	r8, r3
    mov	r9, r4
    cmp	r4, #12
    ble	.L_loop_6
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
