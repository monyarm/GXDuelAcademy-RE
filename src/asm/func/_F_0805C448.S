.file "_F_0805C448.S"
.thumb
    movs	r4, #1
    str	r4, [sp, #128]
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r2, =0x00002B08
    mov	r0, r8
    mul	r0, r2
    add	r0, r0, r1
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_skip
    bl	F_08061382
.L_skip:
    ldr	r5, =UnkRam_02020620
    mov	r9, r5
.L_loop_2:
    mov	r0, r8
    mul	r0, r2
    add	r0, r6, r0
    ldr	r7, =0x000028A4
    add	r1, r1, r7
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    movs	r3, #1
    movs	r5, #0
    add	r7, r6, #1
    mov	r0, r9
    ldrh	r0, [r0, #0]
    cmp	r5, r0
    bge	.L_skip_2
    ldr	r4, =UnkRam_02020622
    sub	r0, r4, #2
    ldrh	r2, [r0, #0]
.L_loop:
    add	r0, r5, r4
    ldrb	r0, [r0, #0]
    cmp	r1, r0
    bne	.L_skip_3
    movs	r3, #0
.L_skip_3:
    add	r5, #1
    cmp	r5, r2
    bge	.L_skip_2
    cmp	r3, #0
    bne	.L_loop
.L_skip_2:
    cmp	r3, #0
    beq	.L_skip_4
    add	r0, r1, #0
    bl	RemoveCardFromEffectRegister
.L_skip_4:
    add	r6, r7, #0
    ldr	r1, =PlayerDuelData
    ldr	r2, =0x00002B08
    mov	r0, r8
    mul	r0, r2
    add	r0, r0, r1
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop_2
    bl	F_08061382
    .ltorg
