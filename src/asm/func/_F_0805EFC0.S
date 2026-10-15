.file "_F_0805EFC0.S"
.thumb
    movs	r3, #0
    str	r3, [sp, #132]
    movs	r6, #0
    ldr	r5, =PlayerDuelData
    ldr	r0, =0x00002B08
    mov	r4, r8
    mul	r4, r0
    add	r2, r4, r5
    ldrb	r7, [r2, #31]
    lsr	r1, r7, #3
    add	r3, r2, #0
    add	r3, #32
    movs	r0, #3
    ldrb	r7, [r3, #0]
    and	r0, r7
    lsl	r0, r0, #5
    orr	r0, r1
    cmp	r6, r0
    blt	.L_skip
    bl	F_08061382
.L_skip:
    mov	sl, r5
    add	r7, r4, #0
    add	r5, r2, #0
    add	r4, r3, #0
    ldr	r0, =UnkRam_02020622
    mov	r9, r0
.L_loop:
    add	r0, r6, r7
    ldr	r1, =0x00002A24
    add	r1, sl
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    mov	r1, r9
    ldrb	r1, [r1, #0]
    cmp	r0, r1
    beq	.L_skip_2
    bl	RemoveCardFromEffectRegister
.L_skip_2:
    add	r6, #1
    ldrb	r2, [r5, #31]
    lsr	r1, r2, #3
    movs	r0, #3
    ldrb	r3, [r4, #0]
    and	r0, r3
    lsl	r0, r0, #5
    orr	r0, r1
    cmp	r6, r0
    blt	.L_loop
    bl	F_08061382
    .ltorg
