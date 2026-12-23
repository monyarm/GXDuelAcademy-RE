.file "_F_080D4A48.S"
.thumb
F_080D4A48:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    ldr	r1, =TextState
    ldrh	r2, [r1, #8]
    lsl	r0, r2, #22
    lsr	r0, r0, #24
    mov	r8, r0
    ldr	r0, [r1, #8]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    str	r0, [sp, #0]
    movs	r3, #0
    mov	r9, r3
    cmp	r9, r0
    bge	.L_skip
.L_loop_3:
    movs	r4, #0
    mov	r6, r9
    add	r6, #1
    str	r6, [sp, #4]
    cmp	r4, r8
    bge	.L_skip_2
.L_loop_2:
    add	r0, r4, #0
    movs	r1, #3
    bl	__modsi3
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    add	r7, r4, #1
    mov	sl, r7
    cmp	r5, #0
    beq	.L_skip_3
    mov	r1, r8
    mov	r0, r9
    mul	r0, r1
    add	r0, r4, r0
    lsl	r0, r0, #6
    ldr	r2, =TextState
    ldr	r1, [r2, #0]
    add	r1, r1, r0
    movs	r3, #1
    mov	ip, r3
    movs	r4, #31
.L_loop:
    mov	r0, ip
    ldr	r6, =TextState + TextState_pixels_4bpp
    ldrb	r6, [r6, #0]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_4
    ldrb	r0, [r1, #0]
    movs	r2, #15
    and	r2, r0
    lsr	r3, r0, #4
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldrb	r2, [r1, #0]
    ldrb	r3, [r1, #1]
.L_skip_5:
    cmp	r2, #1
    bls	.L_skip_6
    add	r0, r2, r5
    lsl	r0, r0, #24
    lsr	r2, r0, #24
.L_skip_6:
    cmp	r3, #1
    bls	.L_skip_7
    add	r0, r3, r5
    lsl	r0, r0, #24
    lsr	r3, r0, #24
.L_skip_7:
    mov	r0, ip
    ldr	r7, =TextState + TextState_pixels_4bpp
    ldrb	r7, [r7, #0]
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_8
    movs	r0, #15
    and	r2, r0
    and	r3, r0
    lsl	r0, r3, #4
    orr	r2, r0
    strb	r2, [r1, #0]
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    strb	r2, [r1, #0]
    add	r1, #1
    strb	r3, [r1, #0]
.L_skip_9:
    add	r1, #1
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop
.L_skip_3:
    mov	r4, sl
    cmp	r4, r8
    blt	.L_loop_2
.L_skip_2:
    ldr	r1, [sp, #4]
    mov	r9, r1
    ldr	r2, [sp, #0]
    cmp	r9, r2
    blt	.L_loop_3
.L_skip:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r8, r1
    ldr	r2, [r2, #0]
    lsl	r0, r2, #21
    lsr	r3, r0, #21
    lsl	r0, r2, #13
    cmp	r0, #0
    bge	.L_skip_10
    lsl	r0, r2, #11
    lsr	r0, r0, #30
    add	r0, #1
    b	.L_skip_11
.L_skip_10:
    movs	r0, #0
.L_skip_11:
    add	r5, r0, #0
    movs	r7, #15
    cmp	r6, #3
    bls	.L_skip_12
    add	r0, r6, #0
    add	r0, #64
    lsl	r0, r0, #16
    lsr	r6, r0, #16
.L_skip_12:
    cmp	r5, #2
    beq	.L_skip_13
    cmp	r5, #2
    bgt	.L_skip_14
    cmp	r5, #1
    beq	.L_skip_15
    b	.L_skip_16
.L_skip_14:
    cmp	r5, #3
    beq	.L_skip_17
    cmp	r5, #4
    beq	.L_skip_18
    b	.L_skip_16
.L_skip_15:
    movs	r7, #2
    b	.L_skip_16
.L_skip_13:
    movs	r7, #9
    b	.L_skip_16
.L_skip_17:
    movs	r7, #10
    b	.L_skip_16
.L_skip_18:
    movs	r7, #6
.L_skip_16:
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_19
    ldr	r1, =SaveData
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_19
    ldr	r0, =card_name_offsets_jp
    lsl	r2, r3, #2
    add	r0, r2, r0
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_19:
    ldr	r0, =card_name_offsets_lookup
    lsl	r2, r3, #2
    add	r0, r2, r0
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_skip_20:
    add	r3, r1, r0
    add	r4, r2, #0
    add	r0, r6, #0
    mov	r1, r8
    ldr	r2, =0x00002001
    bl	DrawText
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_21
    ldr	r1, =SaveData
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_21
    ldr	r0, =card_name_offsets_jp
    add	r0, r4, r0
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_skip_22
    .ltorg
.L_skip_21:
    ldr	r0, =card_name_offsets_lookup
    add	r0, r4, r0
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_skip_22:
    add	r3, r1, r0
    add	r0, r6, #0
    mov	r1, r8
    add	r2, r7, #0
    bl	DrawText
    cmp	r5, #4
    bgt	.L_return
    cmp	r5, #3
    blt	.L_return
    bl	F_080D4A48
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
