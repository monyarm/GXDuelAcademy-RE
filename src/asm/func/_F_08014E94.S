.file "_F_08014E94.S"
.thumb
    movs	r0, #1
    ldr	r1, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    b	F_080152B0
.L_skip:
    movs	r5, #0
    ldr	r2, =PlayerDuelData
    mov	r8, r2
    movs	r3, #11
    mov	sl, r3
.L_loop_2:
    movs	r6, #0
    add	r4, r5, #1
    mov	r9, r4
    mov	r4, sl
    mul	r4, r5
.L_loop:
    add	r0, r6, r4
    ldr	r1, =0x00005610
    add	r1, r8
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_2
    ldr	r5, [sp, #44]
    cmp	r3, r5
    beq	.L_skip_2
    movs	r1, #127
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, =0x00002B08
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r8
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_2
    add	r0, r3, #0
    movs	r1, #4
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, [r7, #4]
    movs	r1, #250
    lsl	r1, r1, #2
    add	r0, r0, r1
    str	r0, [r7, #4]
.L_skip_2:
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop
    mov	r5, r9
    cmp	r5, #1
    ble	.L_loop_2
    b	F_080152B0
    .ltorg
