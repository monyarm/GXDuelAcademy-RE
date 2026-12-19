.file "_F_080D1B98.S"
.thumb
F_080D1B98:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    add	r6, r3, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r8, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r5, r2, #0
    lsl	r0, r5, #23
    movs	r2, #128
    lsl	r2, r2, #17
    add	r2, r2, r0
    mov	r9, r2
    ldr	r4, =UnkRam_0203B630
    lsl	r0, r5, #2
    add	r0, r0, r5
    lsl	r2, r0, #2
    add	r0, r2, r4
    ldr	r7, =0x000017C2
    add	r0, r0, r7
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    blt	.L_skip
    ldr	r0, =UnkRam_0203CDE0 - UnkRam_0203B630
    add	r4, r4, r0
    add	r4, r2, r4
    lsl	r1, r1, #16
    orr	r1, r3
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
.L_skip:
    add	r0, r6, #4
    mov	r1, r8
    add	r1, #12
    lsl	r1, r1, #16
    orr	r0, r1
    mov	r1, r9
    lsr	r2, r1, #17
    movs	r3, #128
    lsl	r3, r3, #4
    add	r1, r3, #0
    orr	r2, r1
    movs	r1, #128
    bl	F_080E30D8
    lsl	r2, r5, #1
    add	r2, r2, r5
    add	r2, #1
    lsl	r2, r2, #16
    mov	r7, r8
    lsl	r0, r7, #16
    orr	r6, r0
    lsr	r2, r2, #4
    ldr	r1, =0x00000802
    add	r0, r1, #0
    orr	r2, r0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r6, #0
    movs	r1, #192
    bl	AddOamEntry
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
