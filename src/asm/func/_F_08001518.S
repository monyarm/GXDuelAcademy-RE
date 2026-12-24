.file "_F_08001518.S"
.thumb
F_08001518:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    str	r0, [sp, #4]
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    mov	ip, r6
    lsl	r2, r2, #16
    lsr	r4, r2, #16
    mov	sl, r4
    lsl	r3, r3, #16
    lsr	r2, r3, #16
    add	r3, r2, #0
    ldr	r0, =SysState
    movs	r1, #230
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r5, [r0, #0]
    movs	r0, #0
    str	r0, [sp, #8]
    cmp	r5, #0
    beq	.L_skip
    ldrh	r1, [r5, #4]
    cmp	r8, r1
    bcc	.L_skip_2
.L_skip:
    movs	r0, #1
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #172
    mov	r1, r8
    mul	r1, r0
    add	r0, r1, #0
    add	r0, #12
    add	r7, r5, r0
    ldr	r1, =dialog_sprite_layouts_table
    lsl	r0, r6, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    lsl	r0, r4, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	r9, r0
    strh	r6, [r7, #0]
    strh	r4, [r7, #2]
    strh	r2, [r7, #4]
    ldrh	r0, [r5, #8]
    cmp	r0, #1
    beq	.L_skip_4
    cmp	r0, #1
    bgt	.L_skip_5
    cmp	r0, #0
    beq	.L_skip_6
    b	.L_skip_7
    .ltorg
.L_skip_5:
    cmp	r0, #2
    beq	.L_skip_8
    b	.L_skip_7
.L_skip_6:
    mov	r0, r8
    add	r1, r6, #0
    ldr	r3, [sp, #48]
    bl	LoadLayerBody
    b	.L_skip_9
.L_skip_4:
    ldr	r2, [sp, #48]
    str	r2, [sp, #0]
    ldr	r0, [sp, #4]
    mov	r1, ip
    mov	r2, sl
    bl	LoadLayerFace
    b	.L_skip_9
.L_skip_8:
    add	r6, r7, #0
    add	r6, #16
    movs	r4, #164
    add	r4, r4, r7
    mov	r8, r4
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #16
    add	r0, r6, #0
    mov	r1, r9
    movs	r3, #1
    bl	ObjAnimeInit
    add	r1, r7, #0
    add	r1, #34
    movs	r2, #128
    mov	sl, r2
    mov	r0, sl
    ldrb	r4, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
    add	r1, #1
    movs	r4, #1
    ldrb	r0, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
    add	r0, r6, #0
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    add	r6, #40
    mov	r0, r8
    ldrh	r0, [r0, #0]
    lsl	r2, r0, #16
    add	r0, r6, #0
    mov	r1, r9
    movs	r3, #1
    bl	ObjAnimeInit
    add	r1, r7, #0
    add	r1, #74
    mov	r0, sl
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    add	r1, #1
    ldrb	r0, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
    add	r0, r6, #0
    movs	r1, #7
    movs	r2, #0
    bl	ObjAnimeSetAnim
    movs	r0, #7
    strh	r0, [r7, #14]
    sub	r6, #20
    mov	r0, r8
    ldrh	r0, [r0, #0]
    lsl	r2, r0, #16
    add	r0, r6, #0
    mov	r1, r9
    movs	r3, #1
    bl	ObjAnimeInit
    add	r0, r7, #0
    add	r0, #54
    mov	r1, sl
    ldrb	r2, [r0, #0]
    orr	r1, r2
    strb	r1, [r0, #0]
    add	r1, r7, #0
    add	r1, #55
    ldrb	r0, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
    add	r0, r6, #0
    movs	r1, #1
    movs	r2, #0
    bl	ObjAnimeSetAnim
    movs	r0, #1
    strh	r0, [r7, #12]
    bl	GetRandomBlinkTime
    strh	r0, [r7, #10]
    add	r1, r7, #0
    add	r1, #170
    ldrb	r2, [r1, #0]
    orr	r4, r2
    movs	r0, #2
    orr	r4, r0
    strb	r4, [r1, #0]
.L_skip_9:
    ldrh	r0, [r5, #8]
    add	r0, #1
    strh	r0, [r5, #8]
    b	.L_skip_10
.L_skip_7:
    movs	r0, #0
    strh	r0, [r5, #8]
    movs	r4, #1
    str	r4, [sp, #8]
.L_skip_10:
    ldr	r0, [sp, #8]
.L_skip_3:
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
