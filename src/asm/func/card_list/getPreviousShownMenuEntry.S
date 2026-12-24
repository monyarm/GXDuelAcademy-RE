.file "getPreviousShownMenuEntry.S"
.thumb
GetPreviousShownMenuEntry:
    push	{r4, r5, r6, r7, lr}
    movs	r3, #1
    ldr	r4, =CardListScreen
    movs	r1, #193
    lsl	r1, r1, #5
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsl	r5, r0, #27
    ldr	r0, =CardListScreen_menu_entries
    add	r7, r4, r0
    movs	r6, #1
.L_loop:
    lsr	r0, r5, #27
    sub	r2, r0, r3
    add	r1, r2, #0
    add	r1, #16
    add	r0, r1, #0
    cmp	r1, #0
    bge	.L_skip
    add	r0, r2, #0
    add	r0, #31
.L_skip:
    asr	r0, r0, #4
    lsl	r0, r0, #4
    sub	r0, r1, r0
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    ldr	r0, [r7, #0]
    lsr	r0, r1
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r1, #0
    b	.L_return
    .ltorg
.L_skip_2:
    add	r3, #1
    cmp	r3, #15
    ble	.L_loop
    movs	r1, #193
    lsl	r1, r1, #5
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
