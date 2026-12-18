.file "_F_0808A45C.S"
.thumb
F_0808A45C:
    push	{r4, r5, lr}
    movs	r0, #0
    bl	F_08089794
    movs	r0, #2
    bl	F_080899DC
    add	r4, r0, #0
    bl	F_080897FC
    bl	F_08089850
    ldr	r2, =0x00002001
    ldr	r5, =str_practical_exam_grade
    movs	r0, #2
    movs	r1, #9
    add	r3, r5, #0
    bl	F_080E03B8
    movs	r0, #2
    movs	r1, #9
    movs	r2, #7
    add	r3, r5, #0
    bl	F_080E03B8
    ldr	r2, =0x00002007
    movs	r0, #192
    movs	r1, #21
    add	r3, r4, #0
    bl	F_080E089C
    movs	r0, #192
    movs	r1, #21
    movs	r2, #1
    add	r3, r4, #0
    bl	F_080E089C
    bl	F_080898CC
    ldr	r2, =SysState
    lsl	r4, r4, #16
    lsr	r1, r4, #16
    movs	r0, #31
    and	r1, r0
    ldr	r0, =0x0000020F
    add	r3, r2, r0
    lsl	r1, r1, #3
    movs	r0, #7
    ldrb	r5, [r3, #0]
    and	r0, r5
    orr	r0, r1
    strb	r0, [r3, #0]
    lsr	r4, r4, #21
    movs	r0, #15
    movs	r1, #132
    lsl	r1, r1, #2
    add	r2, r2, r1
    and	r4, r0
    sub	r0, #31
    ldrb	r5, [r2, #0]
    and	r0, r5
    orr	r0, r4
    strb	r0, [r2, #0]
    movs	r0, #2
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
