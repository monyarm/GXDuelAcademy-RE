.file "_F_08014F18.S"
.thumb
    movs	r0, #3
    ldr	r2, [sp, #48]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    b	F_080152B0
.L_skip:
    movs	r4, #0
    movs	r5, #0
.L_loop_2:
    movs	r6, #0
    add	r3, r5, #1
    mov	r9, r3
    cmp	r4, #0
    bne	.L_skip_2
    ldr	r0, =PlayerDuelData
    mov	r8, r0
    movs	r0, #11
    mul	r5, r0
.L_loop:
    add	r0, r6, r5
    ldr	r1, =0x00005610
    add	r1, r8
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_3
    ldr	r1, [sp, #44]
    cmp	r3, r1
    beq	.L_skip_3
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
    bge	.L_skip_3
    add	r0, r3, #0
    movs	r1, #4
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    add	r4, #1
.L_skip_3:
    add	r6, #1
    cmp	r6, #9
    bgt	.L_skip_2
    cmp	r4, #0
    beq	.L_loop
.L_skip_2:
    mov	r5, r9
    cmp	r5, #1
    bgt	.L_skip_4
    cmp	r4, #0
    beq	.L_loop_2
.L_skip_4:
    movs	r0, #224
    ldrb	r2, [r7, #2]
    and	r0, r2
    cmp	r0, #128
    bne	.L_skip_5
    add	r4, #1
.L_skip_5:
    cmp	r4, #0
    bgt	.L_skip_6
    b	F_080152B0
.L_skip_6:
    ldr	r0, [r7, #4]
    movs	r3, #250
    lsl	r3, r3, #1
    add	r0, r0, r3
    b	F_080152AE
    .ltorg
