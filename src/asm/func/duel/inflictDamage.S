.file "inflictDamage.S"
.thumb
InflictDamage:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #20
    add	r5, r0, #0
    add	r6, r1, #0
    movs	r1, #255
    add	r0, sp, #12
    strb	r1, [r0, #0]
    cmp	r6, #0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =0x000018C4
    movs	r7, #1
    add	r2, r7, #0
    lsl	r2, r5
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #14
    str	r1, [sp, #0]
    str	r7, [sp, #4]
    add	r1, sp, #12
    str	r1, [sp, #8]
    movs	r1, #255
    movs	r3, #1
    bl	FindCardInZones
    mov	r8, r0
    cmp	r0, #0
    beq	.L_skip_3
    add	r0, sp, #12
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    bne	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    movs	r2, #87
    cmp	r5, #0
    beq	.L_skip_5
    ldr	r2, =0x00008057
.L_skip_5:
    add	r0, sp, #12
    ldrb	r1, [r0, #0]
    add	r0, r2, #0
    movs	r2, #1
    bl	QueueActionParams
    b	.L_skip_2
    .ltorg
.L_skip_3:
    movs	r0, #42
    cmp	r5, #0
    beq	.L_skip_6
    ldr	r0, =0x0000802A
.L_skip_6:
    lsl	r4, r6, #16
    lsr	r1, r4, #16
    lsr	r2, r6, #16
    bl	QueueActionParams
    ldr	r2, =Duelist
    mov	r9, r2
    ldr	r0, =DUELIST_SIZE
    add	r2, r5, #0
    mul	r2, r0
    mov	r1, r9
    add	r1, #8
    add	r1, r2, r1
    ldr	r0, [r1, #0]
    add	r0, r0, r6
    str	r0, [r1, #0]
    add	r2, r9
    mov	sl, r2
    ldr	r0, [r2, #0]
    str	r4, [sp, #16]
    cmp	r0, r6
    bls	.L_skip_2
    ldr	r0, =0x0000159B
    sub	r1, r7, r5
    add	r2, r7, #0
    lsl	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #131
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    mov	r1, r8
    str	r1, [sp, #4]
    add	r1, sp, #12
    str	r1, [sp, #8]
    movs	r1, #255
    movs	r3, #32
    bl	FindCardInZones
    add	r4, r0, #0
    cmp	r4, #0
    ble	.L_skip_7
    add	r0, sp, #12
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    beq	.L_skip_7
    movs	r2, #87
    cmp	r5, #1
    beq	.L_skip_8
    ldr	r2, =0x00008057
.L_skip_8:
    add	r0, sp, #12
    ldrb	r1, [r0, #0]
    add	r0, r2, #0
    movs	r2, #1
    bl	QueueActionParams
    movs	r2, #42
    cmp	r5, #0
    beq	.L_skip_9
    ldr	r2, =0x0000802A
.L_skip_9:
    lsl	r0, r4, #2
    add	r0, r0, r4
    lsl	r1, r0, #4
    sub	r1, r1, r0
    lsl	r4, r1, #2
    lsl	r1, r1, #18
    lsr	r1, r1, #16
    add	r0, r2, #0
    movs	r2, #0
    bl	QueueActionParams
    add	r4, r6, r4
    mov	r2, sl
    ldr	r0, [r2, #0]
    cmp	r0, r4
    bhi	.L_skip_7
    ldr	r2, =UnkRam_02019EE0
    ldr	r0, =0xFFFFFE01
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r1, #18
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r2, =0x00005634
    add	r2, r9
    ldr	r0, [r2, #0]
    ldr	r1, =0xFF807FFF
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r1, =0x00005636
    add	r1, r9
    ldr	r0, =0xFFFF807F
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    b	.L_skip_2
    .ltorg
.L_skip_7:
    ldr	r0, [sp, #16]
    lsr	r2, r0, #16
    lsl	r0, r5, #16
    orr	r2, r0
    add	r0, r5, #0
    movs	r1, #21
    bl	TriggerCardEffectEvent
.L_skip_2:
    add	sp, #20
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
