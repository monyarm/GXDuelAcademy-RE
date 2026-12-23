.file "_F_08005E0C.S"
.thumb
F_08005E0C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r4, =Duelist
    ldr	r0, [r4, #4]
    mov	r9, r0
    ldr	r1, =DUELIST_SIZE + Duelist_unk_4
    add	r1, r1, r4
    mov	sl, r1
    ldr	r2, [r1, #0]
    mov	r8, r2
    ldr	r3, =TargetSelect + TargetSelect_unk_20_0 + 0x1
    ldrb	r3, [r3, #0]
    lsl	r0, r3, #25
    lsr	r7, r0, #28
    ldr	r5, =SysState
    movs	r6, #138
    lsl	r6, r6, #2
    add	r2, r5, r6
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFC03FF
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r0, =0x0000022A
    add	r2, r5, r0
    ldr	r0, =0xFFFFFC03
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r1, #4
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r2, =0x00005634
    add	r1, r4, r2
    ldr	r0, [r1, #0]
    ldr	r3, =0xFF807FFF
    and	r0, r3
    str	r0, [r1, #0]
    ldr	r6, =0x00005636
    add	r1, r4, r6
    ldr	r2, =0xFFFF807F
    add	r0, r2, #0
    ldrh	r6, [r1, #0]
    and	r0, r6
    strh	r0, [r1, #0]
    ldr	r0, =0x00005637
    add	r1, r4, r0
    movs	r0, #127
    ldrb	r6, [r1, #0]
    and	r0, r6
    strb	r0, [r1, #0]
    ldr	r0, =0x00005638
    add	r1, r4, r0
    movs	r0, #128
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    strb	r0, [r1, #0]
    add	r0, r2, #0
    ldrh	r6, [r1, #0]
    and	r0, r6
    strh	r0, [r1, #0]
    ldr	r0, [r1, #0]
    and	r0, r3
    str	r0, [r1, #0]
    ldr	r1, =0x0000563A
    add	r0, r4, r1
    ldrh	r3, [r0, #0]
    and	r2, r3
    strh	r2, [r0, #0]
    bl	F_08022B6C
    ldr	r6, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r1, r4, r6
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, =SysState_duel
    add	r0, r5, r3
    ldrh	r0, [r0, #0]
    bl	F_0807A0AC
    mov	r6, r9
    str	r6, [r4, #4]
    mov	r0, r8
    mov	r1, sl
    str	r0, [r1, #0]
    ldr	r2, =0x00000226
    add	r5, r5, r2
    movs	r0, #128
    ldrb	r5, [r5, #0]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip
    add	r7, #1
    cmp	r7, #10
    ble	.L_skip_2
    movs	r7, #10
.L_skip_2:
    movs	r0, #15
    and	r7, r0
    lsl	r1, r7, #3
    movs	r0, #121
    neg	r0, r0
    ldr	r3, =TargetSelect + TargetSelect_unk_20_0 + 0x1
    ldrb	r3, [r3, #0]
    and	r0, r3
    orr	r0, r1
    ldr	r6, =TargetSelect + TargetSelect_unk_20_0 + 0x1
    strb	r0, [r6, #0]
.L_skip:
    bl	F_080061E8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
