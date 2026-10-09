.file "_F_080152B0.S"
.thumb
    ldrb	r3, [r7, #2]
    lsl	r0, r3, #27
    lsr	r0, r0, #27
    cmp	r0, #13
    beq	.L_skip
    cmp	r0, #13
    bgt	.L_skip_2
    cmp	r0, #7
    beq	.L_skip_3
    b	.L_skip_4
    add	r1, r7, r3
    .hword 0x0000
.L_skip_2:
    cmp	r0, #15
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    movs	r0, #3
    ldr	r4, [sp, #48]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r1, =0x0000191C
    ldr	r0, [sp, #56]
    bl	F_08011B30
    add	r2, r0, #0
    cmp	r2, #0
    bge	.L_skip_6
    lsl	r0, r2, #5
    sub	r0, r0, r2
    lsl	r0, r0, #2
    add	r0, r0, r2
    lsl	r0, r0, #2
    ldr	r1, [r7, #8]
    sub	r1, r1, r0
    str	r1, [r7, #8]
.L_skip_6:
    cmp	r2, #0
    ble	.L_skip_4
    lsl	r0, r2, #5
    sub	r0, r0, r2
    lsl	r0, r0, #2
    add	r0, r0, r2
    lsl	r0, r0, #2
    ldr	r1, [r7, #4]
    add	r1, r1, r0
    str	r1, [r7, #4]
    b	.L_skip_4
    .ltorg
.L_skip:
    movs	r0, #3
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_4
    movs	r0, #157
    lsl	r0, r0, #5
    movs	r2, #1
    ldr	r6, [sp, #56]
    lsl	r2, r6
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #10
    str	r1, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r3, #1
    bl	ShowConfirmationPrompt
    lsl	r1, r0, #5
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    add	r0, r0, r1
    str	r0, [r7, #8]
    b	.L_skip_4
.L_skip_5:
    movs	r0, #1
    ldr	r1, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    ldr	r4, =0x000014CF
    movs	r0, #0
    add	r1, r4, #0
    movs	r2, #255
    bl	F_08010C78
    add	r5, r0, #0
    movs	r0, #1
    add	r1, r4, #0
    movs	r2, #255
    bl	F_08010C78
    add	r4, r5, r0
    cmp	r4, #0
    ble	.L_skip_4
    movs	r0, #0
    movs	r1, #15
    bl	F_08010D64
    movs	r1, #200
    mul	r4, r1
    add	r1, r0, #0
    mul	r1, r4
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
    movs	r0, #1
    movs	r1, #15
    bl	F_08010D64
    add	r1, r0, #0
    mul	r1, r4
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
    movs	r0, #0
    movs	r1, #18
    bl	F_08010D64
    add	r1, r0, #0
    mul	r1, r4
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
    movs	r0, #1
    movs	r1, #18
    bl	F_08010D64
    add	r1, r0, #0
    mul	r1, r4
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
.L_skip_4:
    movs	r0, #1
    ldr	r2, [sp, #48]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_9
    b	.L_skip_8
.L_skip_9:
    add	r0, r7, #0
    movs	r1, #1
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r0, =0x00001192
    movs	r5, #14
    str	r5, [sp, #0]
    movs	r4, #0
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    lsl	r1, r0, #5
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, =0x0000121A
    str	r5, [sp, #0]
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r0
    lsl	r1, r1, #4
    ldr	r0, [r7, #4]
    sub	r0, r0, r1
    str	r0, [r7, #4]
.L_skip_10:
    add	r0, r7, #0
    movs	r1, #2
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_11
    ldr	r0, =0x00001192
    movs	r5, #14
    str	r5, [sp, #0]
    movs	r4, #0
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r0
    lsl	r1, r1, #4
    ldr	r0, [r7, #4]
    sub	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, =0x0000121A
    str	r5, [sp, #0]
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    lsl	r1, r0, #5
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
.L_skip_11:
    add	r0, r7, #0
    movs	r1, #3
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_12
    ldr	r0, =0x000011B2
    movs	r5, #14
    str	r5, [sp, #0]
    movs	r4, #0
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    lsl	r1, r0, #5
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, =0x000011FC
    str	r5, [sp, #0]
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r0
    lsl	r1, r1, #4
    ldr	r0, [r7, #4]
    sub	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, =0x000013F6
    movs	r1, #131
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #32
    bl	ShowConfirmationPrompt
    lsl	r1, r0, #5
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    ldr	r0, [r7, #4]
    sub	r0, r0, r1
    str	r0, [r7, #4]
.L_skip_12:
    add	r0, r7, #0
    movs	r1, #4
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_13
    ldr	r0, =0x000011B2
    movs	r5, #14
    str	r5, [sp, #0]
    movs	r4, #0
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r0
    lsl	r1, r1, #4
    ldr	r0, [r7, #4]
    sub	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, =0x000011FC
    str	r5, [sp, #0]
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    lsl	r1, r0, #5
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
.L_skip_13:
    add	r0, r7, #0
    movs	r1, #5
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_14
    ldr	r0, =0x000011B5
    movs	r5, #14
    str	r5, [sp, #0]
    movs	r4, #0
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    lsl	r1, r0, #5
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, =0x00001207
    str	r5, [sp, #0]
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r0
    lsl	r1, r1, #4
    ldr	r0, [r7, #4]
    sub	r0, r0, r1
    str	r0, [r7, #4]
.L_skip_14:
    add	r0, r7, #0
    movs	r1, #6
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_8
    ldr	r0, =0x000011B5
    movs	r5, #14
    str	r5, [sp, #0]
    movs	r4, #0
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r0
    lsl	r1, r1, #4
    ldr	r0, [r7, #4]
    sub	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, =0x00001207
    str	r5, [sp, #0]
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    lsl	r1, r0, #5
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, =0x0000182A
    str	r5, [sp, #0]
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r2, r1, #4
    sub	r2, r2, r1
    lsl	r2, r2, #2
    ldr	r0, [r7, #4]
    add	r0, r0, r2
    str	r0, [r7, #4]
.L_skip_8:
    bl	F_08011228
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    add	r1, r2, #0
    ldr	r0, =0x00001346
    cmp	r2, r0
    bne	.L_skip_15
    b	.L_skip_16
.L_skip_15:
    cmp	r2, r0
    bgt	.L_skip_17
    sub	r0, #35
    cmp	r2, r0
    beq	.L_skip_18
    cmp	r2, r0
    bgt	.L_skip_19
    ldr	r0, =0x000010F5
    cmp	r2, r0
    ble	.L_skip_20
    b	.L_skip_21
.L_skip_20:
    sub	r0, #5
    cmp	r2, r0
    bge	.L_skip_22
    b	.L_skip_21
.L_skip_22:
    ldr	r4, =0x097D621C
    ldrb	r3, [r7, #2]
    lsl	r1, r3, #27
    lsr	r0, r1, #26
    ldr	r5, =0xFFFFEF10
    add	r2, r2, r5
    lsl	r3, r2, #1
    add	r3, r3, r2
    lsl	r3, r3, #4
    add	r0, r0, r3
    add	r0, r0, r4
    movs	r6, #0
    ldrsh	r2, [r0, r6]
    ldr	r0, [r7, #4]
    add	r0, r0, r2
    str	r0, [r7, #4]
    lsr	r1, r1, #26
    add	r1, r1, r3
    add	r1, r1, r4
    movs	r0, #0
    ldrsh	r1, [r1, r0]
    ldr	r0, [r7, #8]
    add	r0, r0, r1
    b	.L_skip_23
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_19:
    ldr	r0, =0x00001344
    cmp	r2, r0
    beq	.L_skip_24
    add	r0, #1
    cmp	r2, r0
    beq	.L_skip_25
    b	.L_skip_21
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    ldr	r0, =0x00001349
    cmp	r2, r0
    bne	.L_skip_26
    b	.L_skip_27
.L_skip_26:
    cmp	r2, r0
    bgt	.L_skip_28
    sub	r0, #2
    cmp	r2, r0
    beq	.L_skip_29
    add	r0, #1
    cmp	r2, r0
    bne	.L_skip_30
    b	.L_skip_31
.L_skip_30:
    b	.L_skip_21
    .ltorg
.L_skip_28:
    ldr	r0, =0x0000150B
    cmp	r1, r0
    bne	.L_skip_32
    b	.L_skip_33
.L_skip_32:
    ldr	r0, =0x0000183F
    cmp	r1, r0
    bne	.L_skip_34
    b	.L_skip_35
.L_skip_34:
    b	.L_skip_21
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    ldr	r1, [sp, #44]
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    ldr	r2, [sp, #44]
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    blt	.L_skip_36
    b	.L_skip_21
.L_skip_36:
    ldr	r0, [r7, #8]
    movs	r3, #250
    lsl	r3, r3, #1
    add	r0, r0, r3
    b	.L_skip_23
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_24:
    add	r0, r7, #0
    movs	r1, #5
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_37
    b	.L_skip_21
.L_skip_37:
    ldr	r0, [r7, #4]
    movs	r4, #250
    lsl	r4, r4, #1
    add	r0, r0, r4
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    ldr	r5, =0xFFFFFE70
    add	r0, r0, r5
    b	.L_skip_23
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_25:
    add	r0, r7, #0
    movs	r1, #3
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_38
    b	.L_skip_21
.L_skip_38:
    ldr	r0, [r7, #4]
    movs	r6, #250
    lsl	r6, r6, #1
    add	r0, r0, r6
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    ldr	r1, =0xFFFFFE70
    add	r0, r0, r1
    b	.L_skip_23
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    add	r0, r7, #0
    movs	r1, #4
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_21
    ldr	r0, [r7, #4]
    movs	r2, #250
    lsl	r2, r2, #1
    add	r0, r0, r2
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    ldr	r3, =0xFFFFFE70
    add	r0, r0, r3
    b	.L_skip_23
    .ltorg
.L_skip_29:
    add	r0, r7, #0
    movs	r1, #6
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_21
    ldr	r0, [r7, #4]
    movs	r4, #250
    lsl	r4, r4, #1
    add	r0, r0, r4
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    ldr	r5, =0xFFFFFE70
    add	r0, r0, r5
    b	.L_skip_23
    .ltorg
.L_skip_31:
    add	r0, r7, #0
    movs	r1, #1
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_21
    ldr	r0, [r7, #4]
    movs	r6, #250
    lsl	r6, r6, #1
    add	r0, r0, r6
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    ldr	r1, =0xFFFFFE70
    add	r0, r0, r1
    b	.L_skip_23
    .ltorg
.L_skip_27:
    add	r0, r7, #0
    movs	r1, #2
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_21
    ldr	r0, [r7, #4]
    movs	r2, #250
    lsl	r2, r2, #1
    add	r0, r0, r2
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    ldr	r3, =0xFFFFFE70
    add	r0, r0, r3
    b	.L_skip_23
    .ltorg
.L_skip_33:
    add	r0, r7, #0
    movs	r1, #3
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_21
    ldr	r0, [r7, #4]
    add	r0, #200
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    add	r0, #200
    str	r0, [r7, #8]
    ldrb	r2, [r7, #3]
    lsl	r1, r2, #28
    lsr	r0, r1, #28
    cmp	r0, #1
    bls	.L_skip_21
    sub	r0, #1
    movs	r1, #15
    and	r0, r1
    movs	r1, #16
    neg	r1, r1
    and	r1, r2
    orr	r1, r0
    strb	r1, [r7, #3]
    b	.L_skip_21
.L_skip_35:
    movs	r0, #31
    ldrb	r4, [r7, #2]
    and	r0, r4
    cmp	r0, #16
    bne	.L_skip_21
    ldr	r0, [r7, #4]
    add	r0, #200
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    add	r0, #200
.L_skip_23:
    str	r0, [r7, #8]
.L_skip_21:
    movs	r2, #1
    ldr	r0, [sp, #48]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_39
    ldr	r0, =PlayerDuelData
    ldr	r5, =0x0000562E
    add	r0, r0, r5
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    ldr	r6, [sp, #56]
    cmp	r6, r0
    bne	.L_skip_39
    movs	r0, #28
    and	r0, r1
    cmp	r0, #12
    bne	.L_skip_39
    ldr	r0, =0x00001483
    sub	r1, r2, r6
    lsl	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #14
    str	r1, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r3, #1
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    beq	.L_skip_40
    ldr	r0, [r7, #4]
    ldr	r1, =0xFFFFFED4
    add	r0, r0, r1
    str	r0, [r7, #4]
.L_skip_40:
    ldr	r1, =0x000015A2
    ldr	r0, [sp, #56]
    movs	r2, #255
    bl	F_08010C78
    movs	r1, #200
    mul	r1, r0
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
.L_skip_39:
    movs	r0, #3
    ldr	r2, [sp, #48]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_41
    ldr	r0, [sp, #44]
    bl	F_08010DE4
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_41
    ldr	r0, =0x0000138E
    movs	r1, #131
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #32
    bl	ShowConfirmationPrompt
    add	r1, r0, #0
    cmp	r1, #0
    beq	.L_skip_41
    lsl	r0, r1, #5
    sub	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, r0, r1
    lsl	r0, r0, #2
    ldr	r1, [r7, #4]
    add	r1, r1, r0
    str	r1, [r7, #4]
    ldr	r1, [r7, #8]
    add	r1, r1, r0
    str	r1, [r7, #8]
.L_skip_41:
    movs	r0, #2
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_42
    ldr	r1, =0x00001429
    ldr	r0, [sp, #56]
    movs	r2, #255
    bl	F_08010C78
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r2, r1, #4
    sub	r2, r2, r1
    lsl	r2, r2, #2
    ldr	r0, [r7, #8]
    add	r0, r0, r2
    str	r0, [r7, #8]
.L_skip_42:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    ldr	r5, [sp, #44]
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldr	r1, =0x0000152D
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_43
    movs	r0, #1
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_43
    add	r0, r5, #0
    movs	r1, #14
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_43
    movs	r0, #150
    lsl	r0, r0, #4
    str	r0, [r7, #4]
.L_skip_43:
    ldr	r0, [r7, #4]
    cmp	r0, #0
    bge	.L_skip_44
    movs	r0, #0
    str	r0, [r7, #4]
.L_skip_44:
    ldr	r0, [r7, #8]
    cmp	r0, #0
    bge	F_08015980
    movs	r0, #0
    str	r0, [r7, #8]
F_08015980:
    add	sp, #64
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
