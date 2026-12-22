.file "_F_08086374.S"
.thumb
F_08086374:
.ifdef REGION_JP
    push	{r4, r5, r6, lr}
.else
    push	{r4, r5, r6, r7, lr}
.endif
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    lsl	r2, r2, #16
.ifdef REGION_JP
    lsr	r6, r2, #16
.else
    lsr	r7, r2, #16
.endif
    lsl	r2, r1, #4
    add	r2, #32
.ifdef REGION_JP
    add	r5, r2, #0
    add	r4, r0, r1
    cmp	r4, #0
    ble	.L_jp
    add	r0, r2, #0
    sub	r0, #8
    lsl	r0, r0, #16
    movs	r1, #112
    orr	r0, r1
.else
    add	r6, r2, #0
    add	r5, r0, r1
    cmp	r5, #0
    ble	.L_skip
    add	r4, r2, #0
    sub	r4, #8
    lsl	r4, r4, #16
    movs	r0, #112
    orr	r0, r4
.endif
    movs	r1, #128
    lsl	r1, r1, #7
    ldr	r2, =0x00001698
    bl	AddOamEntry
.L_jp:
.ifdef REGION_JP
    sub	r0, r6, #1
    cmp	r4, r0
    bge	.L_jp_2
    add	r0, r5, #0
    add	r0, #16
    lsl	r0, r0, #16
    movs	r1, #112
    orr	r0, r1
.else
    movs	r0, #128
    orr	r4, r0
    ldr	r1, =0x00004040
    ldr	r2, =0x0000169A
    add	r0, r4, #0
    bl	AddOamEntry
.L_skip:
    sub	r0, r7, #1
    cmp	r5, r0
    bge	.L_return
    add	r4, r6, #0
    add	r4, #16
    lsl	r4, r4, #16
    movs	r0, #112
    orr	r0, r4
.endif
    movs	r1, #128
    lsl	r1, r1, #7
    ldr	r2, =0x000016B8
    bl	AddOamEntry
.L_jp_2:
.ifdef REGION_JP
    pop	{r4, r5, r6}
.else
    movs	r0, #128
    orr	r4, r0
    ldr	r1, =0x00004040
    ldr	r2, =0x000016BA
    add	r0, r4, #0
    bl	AddOamEntry
.L_return:
    pop	{r4, r5, r6, r7}
.endif
    pop	{r0}
    bx	r0
    .ltorg
