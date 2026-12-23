.file "selectTargetDesertapir.S"
.thumb
SelectTargetDesertapir:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    mov	r8, r0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r4, r0, r1
    ldr	r2, [r4, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #16
    neg	r0, r0
    mov	r2, r8
    ldrb	r2, [r2, #8]
    and	r0, r2
    mov	r1, r8
    strb	r0, [r1, #8]
    movs	r0, #1
    ldrb	r2, [r1, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_2
    movs	r7, #0
    ldr	r0, =Duelist
    mov	r9, r0
.L_loop_2:
    movs	r6, #0
    movs	r0, #11
    add	r1, r7, #0
    mul	r1, r0
    ldr	r0, =TargetSelect - Duelist
    add	r0, r9
    add	r4, r1, r0
.L_loop:
    ldrb	r5, [r4, #0]
    mov	r0, r8
    add	r1, r5, #0
    bl	CanTargetDesertapir
    cmp	r0, #0
    bne	.L_skip_3
    add	r4, #1
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop
    add	r7, #1
    cmp	r7, #1
    ble	.L_loop_2
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_2:
    ldr	r0, =str_select_monster_to_switch_to_face_down_de
    bl	AskQuestion
    ldr	r2, [r4, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r1, [pc, #24]
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r0, =0xFFFC03FF
    and	r2, r0
    str	r2, [r4, #0]
    b	.L_skip_4
    .hword 0x0000
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    .ltorg
.L_skip_5:
    ldr	r0, [pc, #44]
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r0, =Duelist
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    mov	r0, r8
    add	r1, r4, #0
    bl	CallCanTarget
    cmp	r0, #0
    beq	.L_skip_6
    mov	r0, r8
    add	r1, r4, #0
    bl	SelectEffectTarget
    cmp	r0, #0
    beq	.L_skip_6
    movs	r0, #1
    b	.L_return
    .hword 0x0000
    lsl	r0, r4, #3
    lsl	r0, r4, #3
    .ltorg
.L_skip_3:
    mov	r0, r8
    add	r1, r5, #0
    bl	SelectEffectTarget
    movs	r0, #1
    b	.L_return
.L_skip_6:
    movs	r0, #3
    bl	PlaySfx
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
