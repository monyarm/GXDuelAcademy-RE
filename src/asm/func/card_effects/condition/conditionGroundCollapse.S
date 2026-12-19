.file "conditionGroundCollapse.S"
.thumb
ConditionGroundCollapse:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    movs	r5, #0
    movs	r6, #0
    ldr	r7, =PlayerDuelData
    ldr	r0, =TargetSelect - PlayerDuelData
    add	r0, r0, r7
    mov	r9, r0
    ldr	r1, =0x00002AEA
    mov	r8, r1
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	ip, r0
.L_loop_4:
    movs	r3, #0
    movs	r0, #11
    mul	r0, r6
    mov	r1, r9
    add	r2, r0, r1
    mov	r0, r8
    add	r4, r7, r0
.L_loop_3:
    ldrb	r0, [r2, #0]
    cmp	r0, #255
    bne	.L_skip_5
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #27
    asr	r0, r3
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_5
    add	r5, #1
    cmp	r5, #1
    ble	.L_skip_5
    movs	r0, #1
    b	.L_return_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    add	r2, #1
    add	r3, #1
    cmp	r3, #4
    ble	.L_loop_3
    add	r7, ip
    add	r6, #1
    cmp	r6, #1
    ble	.L_loop_4
    movs	r0, #0
.L_return_3:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
