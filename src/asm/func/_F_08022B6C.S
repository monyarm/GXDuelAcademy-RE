.file "_F_08022B6C.S"
.thumb
F_08022B6C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r0, =UnkRam_02019EE0
    movs	r1, #16
    bl	FastClearMemory
    ldr	r4, =PlayerDuelData
    ldr	r1, =0x00005674
    add	r0, r4, #0
    bl	FastClearMemory
    ldr	r0, =PromptState
    ldr	r1, =0x0000081C
    bl	FastClearMemory
    ldr	r0, =UnkRam_020214E0
    movs	r1, #215
    lsl	r1, r1, #4
    bl	FastClearMemory
    ldr	r0, =MonsterRecord
    movs	r1, #104
    bl	FastClearMemory
    ldr	r0, =EffectContext
    ldr	r1, =0x0000092C
    bl	FastClearMemory
    ldr	r0, =UnkRam_02020C20
    movs	r1, #100
    bl	FastClearMemory
    ldr	r0, =UnkRam_02020630
    ldr	r1, =0x000005E4
    bl	FastClearMemory
    ldr	r0, =0x0000562F
    add	r2, r4, r0
    movs	r0, #31
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #96
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r5, #0
    mov	r8, r4
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    movs	r2, #255
    mov	r9, r2
    movs	r3, #36
    add	r3, r8
    mov	sl, r3
.L_loop_3:
    add	r0, r5, #0
    mul	r0, r7
    add	r0, r8
    add	r1, r7, #0
    bl	FastClearMemory
    add	r6, r5, #1
    movs	r0, #11
    add	r1, r5, #0
    mul	r1, r0
    ldr	r0, =TargetSelect - PlayerDuelData
    add	r0, r8
    add	r1, r1, r0
    movs	r2, #10
.L_loop:
    mov	r0, r9
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    add	r1, #1
    sub	r2, #1
    cmp	r2, #0
    bge	.L_loop
    ldr	r4, =0xFFFF8000
    add	r0, r5, #0
    mul	r0, r7
    add	r0, sl
    movs	r5, #250
    lsl	r5, r5, #5
    add	r1, r0, r5
    movs	r3, #255
    lsl	r3, r3, #12
    movs	r2, #26
.L_loop_2:
    ldr	r0, [r1, #12]
    orr	r0, r3
    str	r0, [r1, #12]
    add	r0, r4, #0
    ldrh	r5, [r1, #0]
    and	r0, r5
    strh	r0, [r1, #0]
    add	r1, #80
    sub	r2, #1
    cmp	r2, #0
    bge	.L_loop_2
    add	r5, r6, #0
    cmp	r5, #1
    ble	.L_loop_3
    ldr	r1, =UnkRam_02019EE0
    movs	r0, #250
    lsl	r0, r0, #5
    str	r0, [r1, #4]
    str	r0, [r1, #8]
    movs	r0, #1
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
