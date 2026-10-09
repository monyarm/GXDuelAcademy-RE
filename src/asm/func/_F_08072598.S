.file "_F_08072598.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    add	r4, r0, #0
    ldr	r0, [r4, #16]
    cmp	r0, #5
    ble	.L_skip
    ldr	r0, =0x000012FE
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #1
    bl	F_0800F9DC
.L_skip:
    ldr	r0, [r4, #16]
    cmp	r0, #7
    ble	.L_skip_2
    ldr	r0, =0x000012FE
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #1
    bl	F_0800F9DC
.L_skip_2:
    ldr	r0, [r4, #20]
    cmp	r0, #3
    ble	.L_skip_3
    ldr	r0, =0x000012FF
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #1
    bl	F_0800F9DC
.L_skip_3:
    ldr	r0, [r4, #20]
    cmp	r0, #5
    ble	.L_skip_4
    ldr	r0, =0x000012FF
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #1
    bl	F_0800F9DC
.L_skip_4:
    ldr	r0, [r4, #20]
    cmp	r0, #7
    ble	.L_skip_5
    ldr	r0, =0x00001296
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #1
    bl	F_0800F9DC
.L_skip_5:
    ldr	r0, [r4, #4]
    cmp	r0, #5
    ble	.L_skip_6
    ldr	r0, =0x0000119B
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #1
    bl	F_0800F9DC
    ldr	r0, =0x000011C3
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #1
    bl	F_0800F9DC
    movs	r0, #144
    lsl	r0, r0, #5
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #1
    bl	F_0800F9DC
    ldr	r0, =0x000012E4
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #1
    bl	F_0800F9DC
.L_skip_6:
    movs	r3, #0
    ldr	r1, =PlayerDuelData
    ldr	r2, =0x00002B23
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    movs	r4, #0
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r5, =0x00001494
    add	r6, r0, #0
    ldr	r7, =card_number_to_id
    add	r2, r1, #0
.L_loop:
    ldr	r1, =0x00002B2C
    add	r0, r2, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r0, r7
    ldrh	r1, [r0, #0]
    cmp	r1, r5
    beq	.L_skip_8
    cmp	r1, r5
    bgt	.L_skip_9
    movs	r0, #160
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_8
    cmp	r1, r0
    bgt	.L_skip_10
    ldr	r0, =0x00001102
    cmp	r1, r0
    beq	.L_skip_8
    ldr	r0, =0x000013F9
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    ldr	r0, =0x00001406
    cmp	r1, r0
    beq	.L_skip_8
    add	r0, #98
.L_skip_11:
    cmp	r1, r0
    beq	.L_skip_8
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldr	r0, =0x000017AF
    cmp	r1, r0
    bgt	.L_skip_13
    sub	r0, #2
    cmp	r1, r0
    bge	.L_skip_8
    ldr	r0, =0x0000149A
    cmp	r1, r0
    bgt	.L_skip_12
    sub	r0, #3
    cmp	r1, r0
    blt	.L_skip_12
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    ldr	r0, =0x000017BF
    cmp	r1, r0
    bne	.L_skip_12
.L_skip_8:
    add	r4, #1
.L_skip_12:
    add	r2, #80
    add	r3, #1
    lsr	r0, r6, #25
    cmp	r3, r0
    blt	.L_loop
.L_skip_7:
    cmp	r4, #0
    ble	.L_skip_14
    cmp	r4, #3
    ble	.L_skip_15
    movs	r4, #3
.L_loop_2:
    ldr	r0, =0x0000132D
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #1
    bl	F_0800F9DC
    sub	r4, #1
.L_skip_15:
    cmp	r4, #0
    bne	.L_loop_2
.L_skip_14:
    ldr	r0, =0x000010F6
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #1
    bl	F_0800F9DC
    ldr	r0, =0x000010F7
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #1
    bl	F_0800F9DC
    ldr	r0, =0x00001246
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #1
    bl	F_0800F9DC
    ldr	r0, =0x000012CC
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #1
    bl	F_0800F9DC
    ldr	r0, =0x000012D5
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #1
    bl	F_0800F9DC
    ldr	r0, =0x000012EA
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #1
    bl	F_0800F9DC
    ldr	r0, =0x000012EC
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #1
    bl	F_0800F9DC
    ldr	r0, =0x000012FC
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #1
    bl	F_0800F9DC
    ldr	r0, =0x00001317
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #1
    bl	F_0800F9DC
    ldr	r0, =0x0000131B
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #1
    bl	F_0800F9DC
    ldr	r0, =0x00001322
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #1
    bl	F_0800F9DC
    ldr	r0, =0x00001366
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #1
    bl	F_0800F9DC
    ldr	r0, =0x0000137D
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #1
    bl	F_0800F9DC
    ldr	r0, =0x000013FA
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #1
    bl	F_0800F9DC
    ldr	r0, =0x00001404
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #1
    bl	F_0800F9DC
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
