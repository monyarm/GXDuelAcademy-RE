.file "examDuelDisplayCardIcons.S"
.thumb
ExamDuelDisplayCardIcons:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r6, [r0, #0]
    movs	r0, #96
    movs	r1, #1
    bl	F_080A6224
    movs	r7, #0
    movs	r2, #152
    lsl	r2, r2, #2
    add	r0, r6, r2
    ldrh	r0, [r0, #0]
    cmp	r7, r0
    bcs	.L_skip
    ldr	r0, =L_08017D7100 + 0x24
    mov	sl, r0
    ldr	r1, =OBJ_VRAM
    mov	r8, r1
.L_loop_2:
    lsl	r5, r7, #1
    movs	r2, #159
    lsl	r2, r2, #2
    add	r4, r6, r2
    add	r4, r4, r5
    movs	r1, #0
    ldrsh	r0, [r4, r1]
    mov	r2, sl
    add	r1, r5, r2
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #5
    add	r1, r8
    movs	r2, #32
    movs	r3, #1
    bl	F_080A60A0
    movs	r1, #0
    ldrsh	r0, [r4, r1]
    ldr	r2, =L_08017D7100 + 0x2C
    add	r5, r5, r2
    ldrh	r4, [r5, #0]
    lsl	r1, r4, #5
    add	r1, r8
    movs	r2, #96
    movs	r3, #1
    bl	F_080A6260
    lsl	r5, r7, #4
    ldr	r1, =0x00000484
    add	r0, r5, r1
    add	r0, r6, r0
    lsr	r4, r4, #1
    movs	r1, #136
    lsl	r1, r1, #6
    str	r1, [sp, #0]
    ldr	r1, =0x005A0064
    ldr	r2, =0x00050005
    add	r3, r4, #0
    bl	F_080A8194
    add	r4, r0, #0
    movs	r3, #0
    add	r2, r7, #1
    str	r2, [sp, #4]
    cmp	r3, r4
    bcs	.L_skip_2
    ldr	r7, =0x00000484
    add	r0, r6, r7
    add	r2, r5, r0
    movs	r0, #96
    mov	ip, r0
    movs	r5, #2
.L_loop:
    ldr	r1, [r2, #0]
    mov	r0, ip
    ldrh	r7, [r1, #20]
    and	r0, r7
    orr	r0, r5
    strh	r0, [r1, #20]
    ldmia	r2!, {r1}
    movs	r0, #31
    ldrh	r7, [r1, #20]
    and	r0, r7
    strh	r0, [r1, #20]
    add	r3, #1
    cmp	r3, r4
    bcc	.L_loop
.L_skip_2:
    ldr	r7, [sp, #4]
    movs	r1, #152
    lsl	r1, r1, #2
    add	r0, r6, r1
    ldrh	r0, [r0, #0]
    cmp	r7, r0
    bcc	.L_loop_2
.L_skip:
    ldrh	r0, [r6, #34]
    bl	F_080A47AC
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
