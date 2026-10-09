.file "showMorningThought.S"
.thumb
ShowMorningThought:
    push	{r4, lr}
    sub	sp, #4
    ldr	r1, =0x03001820
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =0x00003844
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #7
    bl	FastModulo
    cmp	r0, #6
    beq	.L_skip_2
    cmp	r0, #0
    bne	.L_skip_3
.L_skip_2:
    movs	r0, #0
    bl	F_080E6DAC
    b	.L_skip_4
    .ltorg
.L_skip_3:
    movs	r0, #1
    bl	F_080E6DAC
.L_skip_4:
    bl	F_0809E2D8
    ldr	r1, =0x03001820
    movs	r2, #170
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip:
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =0x00003844
    add	r0, r0, r1
    ldr	r4, [r0, #0]
    add	r0, r4, #0
    movs	r1, #7
    bl	FastModulo
    cmp	r0, #0
    beq	.L_skip_5
    cmp	r0, #6
    bne	.L_skip_6
.L_skip_5:
    mov	r1, sp
    movs	r0, #53
    b	.L_skip_7
    .ltorg
.L_skip_6:
    cmp	r4, #1
    bls	.L_skip_8
    mov	r1, sp
    movs	r0, #54
    b	.L_skip_7
.L_skip_8:
    mov	r1, sp
    movs	r0, #59
.L_skip_7:
    strh	r0, [r1, #0]
    mov	r1, sp
    movs	r0, #0
    strh	r0, [r1, #2]
    mov	r0, sp
    bl	DialogShowWithDuelistPortrait
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_9
    movs	r0, #0
    b	.L_skip_10
.L_skip_9:
    bl	F_0809E334
    movs	r0, #1
.L_skip_10:
    add	sp, #4
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, lr}
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r0, #0
    strh	r0, [r1, #0]
    movs	r4, #0
.L_loop:
    add	r0, r4, #0
    bl	F_080BD6C8
    add	r4, #1
    cmp	r4, #2
    bls	.L_loop
    bl	F_0809C030
    bl	F_080A1814
    bl	F_080A80C0
    ldr	r4, =0x03000040
    movs	r0, #242
    lsl	r0, r0, #1
    add	r1, r4, r0
    movs	r0, #0
    str	r0, [r1, #0]
    ldr	r5, =BaseMemoryAddr
    ldr	r1, =0x00003844
    add	r0, r5, r1
    ldr	r0, [r0, #0]
    movs	r1, #7
    bl	FastModulo
    cmp	r0, #1
    bne	.L_skip_11
    bl	F_080BDA90
    bl	F_080E67A4
    ldr	r2, =0x0000021E
    add	r1, r4, r2
    strh	r0, [r1, #0]
.L_skip_11:
    movs	r0, #2
    bl	F_080E6A78
    movs	r0, #79
    bl	F_080E6A78
    movs	r0, #21
    bl	F_080E6A78
    movs	r4, #0
    movs	r2, #3
    neg	r2, r2
    add	r3, r5, #0
    ldr	r5, =0x00004E9C
    add	r1, r3, r5
.L_loop_2:
    add	r0, r2, #0
    ldrb	r5, [r1, #0]
    and	r0, r5
    strb	r0, [r1, #0]
    add	r1, #4
    add	r4, #1
    cmp	r4, #25
    bls	.L_loop_2
    ldr	r1, =0x03000040
    ldr	r0, =0x00000222
    add	r1, r1, r0
    movs	r0, #7
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r5, =0x0000384C
    add	r1, r3, r5
    ldr	r0, =0xFFFFF000
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    ldr	r0, =F_080CCEAC+1
    bl	F_080E17E0
    movs	r0, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
    push	{lr}
    bl	F_080D7DD0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{lr}
    bl	F_080D843C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{lr}
    bl	F_080E67A4
    ldr	r1, =0x03000040
    ldr	r2, =0x0000021E
    add	r1, r1, r2
    strh	r0, [r1, #0]
    ldr	r1, =BaseMemoryAddr
    ldr	r0, =0x0000384C
    add	r1, r1, r0
    ldr	r0, =0xFFFFF000
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    ldr	r0, =F_080CCEAC+1
    bl	F_080E17E0
    movs	r0, #0
    pop	{r1}
    bx	r1
    .ltorg
