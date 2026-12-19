.file "_F_080ECD6C.S"
.thumb
F_080ECD6C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r5, =UnkRam_03002E70
    ldrh	r0, [r5, #18]
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_5
    cmp	r0, #3
    beq	.L_skip_6
    b	.L_skip_4
.L_skip_3:
    movs	r1, #240
    strh	r1, [r5, #8]
    ldr	r0, [r5, #0]
    strh	r1, [r0, #0]
    ldr	r1, [r5, #4]
    ldrh	r0, [r5, #8]
    add	r0, #64
    strh	r0, [r1, #0]
    b	.L_skip_7
.L_skip:
    ldr	r4, =ScreenWork
    ldr	r0, =OBJ_VRAM + 0x4200
    mov	r8, r0
    ldr	r7, =OBJ_VRAM + 0x6300
    movs	r6, #0
    movs	r1, #128
    lsl	r1, r1, #2
    mov	sl, r1
    movs	r3, #128
    lsl	r3, r3, #3
    mov	r9, r3
.L_loop:
    mov	r0, r8
    add	r1, r4, #0
    mov	r2, sl
    bl	F_080E1CBC
    mov	r0, sl
    add	r1, r4, r0
    add	r0, r7, #0
    movs	r2, #128
    lsl	r2, r2, #1
    bl	F_080E1CBC
    movs	r1, #192
    lsl	r1, r1, #2
    add	r4, r4, r1
    add	r8, r9
    add	r7, r9
    add	r6, #1
    cmp	r6, #7
    bls	.L_loop
    ldr	r0, =OBJ_PLTT + 0x100
    ldr	r2, =location_thumb_root + 0xC
    ldr	r1, =BaseMemoryAddr
    ldr	r3, =UnkRam_0200384D - BaseMemoryAddr
    add	r1, r1, r3
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #26
    lsr	r1, r1, #30
    lsl	r1, r1, #2
    add	r1, r1, r2
    ldr	r2, [r1, #0]
    ldrh	r3, [r5, #16]
    lsl	r1, r3, #2
    add	r1, r1, r2
    ldr	r1, [r1, #0]
    movs	r2, #128
    bl	F_080E1CBC
    movs	r0, #10
    strh	r0, [r5, #12]
    b	.L_skip_7
    .ltorg
.L_skip_5:
    ldrh	r0, [r5, #12]
    sub	r0, #1
    strh	r0, [r5, #12]
    movs	r0, #12
    ldrsh	r1, [r5, r0]
    movs	r0, #104
    mul	r0, r1
    movs	r1, #10
    bl	Div
    add	r0, #136
    strh	r0, [r5, #8]
    movs	r1, #12
    ldrsh	r0, [r5, r1]
    cmp	r0, #0
    bne	.L_skip_4
.L_skip_7:
    ldrh	r0, [r5, #18]
    add	r0, #1
    strh	r0, [r5, #18]
    b	.L_skip_4
.L_skip_6:
    movs	r0, #0
    strh	r0, [r5, #18]
    movs	r0, #1
    b	.L_return
.L_skip_4:
    ldr	r1, [r5, #0]
    ldrh	r0, [r5, #8]
    strh	r0, [r1, #0]
    ldr	r1, [r5, #4]
    ldrh	r0, [r5, #8]
    add	r0, #64
    strh	r0, [r1, #0]
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
