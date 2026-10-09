.file "_F_0805F5A0.S"
.thumb
    movs	r6, #0
    ldr	r2, =PlayerDuelData
    ldr	r4, =0x00002B08
    mov	r0, r8
    mul	r0, r4
    add	r3, r0, r2
    ldrb	r5, [r3, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r7, [r3, #28]
    and	r0, r7
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    bge	.L_skip
    mov	r9, r3
.L_loop:
    ldr	r1, =0x00002B08
    mov	r0, r8
    mul	r0, r1
    add	r0, r6, r0
    ldr	r2, =PlayerDuelData
    ldr	r3, =0x00002824
    add	r1, r2, r3
    add	r0, r0, r1
    ldrb	r7, [r0, #0]
    movs	r1, #127
    and	r1, r7
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r7, #7
    ldr	r4, =0x00002B08
    mul	r1, r4
    add	r0, r0, r1
    add	r4, r0, r2
    ldrh	r5, [r4, #36]
    lsl	r0, r5, #17
    lsr	r5, r0, #17
    add	r0, r4, #0
    add	r0, #49
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    mov	r1, sl
    add	r1, #4
    cmp	r0, r1
    bcs	.L_skip_2
    add	r0, r5, #0
    bl	F_080DCE18
    cmp	r0, #0
    bne	.L_skip_2
    add	r0, r5, #0
    bl	F_080DD328
    cmp	r0, #0
    bne	.L_skip_2
    add	r0, r4, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #10
    blt	.L_skip_2
    cmp	r0, #11
    ble	.L_skip_3
    cmp	r0, #16
    bne	.L_skip_2
.L_skip_3:
    add	r0, r7, #0
    bl	RemoveCardFromEffectRegister
.L_skip_2:
    add	r6, #1
    mov	r7, r9
    ldrb	r7, [r7, #27]
    lsr	r1, r7, #7
    movs	r0, #63
    mov	r2, r9
    ldrb	r2, [r2, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_loop
.L_skip:
    movs	r6, #0
    ldr	r2, =0x00002B08
    mov	r0, r8
    mul	r0, r2
    ldr	r3, =PlayerDuelData
    add	r1, r0, r3
    ldrh	r4, [r1, #28]
    lsl	r0, r4, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_skip_4
    bl	F_08061382
.L_skip_4:
    mov	r9, r2
    str	r1, [sp, #148]
.L_loop_2:
    mov	r5, r9
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r7, =PlayerDuelData
    ldr	r2, =0x000028A4
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r7, [r0, #0]
    movs	r1, #127
    and	r1, r7
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r7, #7
    mov	r3, r9
    mul	r3, r1
    add	r1, r3, #0
    add	r0, r0, r1
    ldr	r5, =PlayerDuelData
    add	r4, r0, r5
    ldrh	r1, [r4, #36]
    lsl	r0, r1, #17
    lsr	r5, r0, #17
    add	r0, r4, #0
    add	r0, #49
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    mov	r1, sl
    add	r1, #4
    cmp	r0, r1
    bcs	.L_skip_5
    add	r0, r5, #0
    bl	F_080DCE18
    cmp	r0, #0
    bne	.L_skip_5
    add	r0, r5, #0
    bl	F_080DD328
    cmp	r0, #0
    bne	.L_skip_5
    add	r0, r4, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #10
    blt	.L_skip_5
    cmp	r0, #11
    ble	.L_skip_6
    cmp	r0, #16
    bne	.L_skip_5
.L_skip_6:
    add	r0, r7, #0
    bl	RemoveCardFromEffectRegister
.L_skip_5:
    add	r6, #1
    ldr	r2, [sp, #148]
    ldrh	r2, [r2, #28]
    lsl	r0, r2, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop_2
    bl	F_08061382
    .ltorg
