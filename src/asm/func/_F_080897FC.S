.file "_F_080897FC.S"
.thumb
F_080897FC:
#define BASE_PTR r2
#define END_PTR r4
#define ROW r5
    push	{r4, r5, lr}
    ldr	BASE_PTR, =VRAM + 0x1002
    movs	r0, #1
    movs	r1, #0
.L_outer_loop:
    add	END_PTR, BASE_PTR, #0
    add	END_PTR, #0x40
    add	ROW, r1, #1
    movs	r3, #26
.L_inner_loop:
    add	r1, r0, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    strh	r1, [BASE_PTR, #0]
    add	BASE_PTR, #2
    sub	r3, #1
    cmp	r3, #0
    bge	.L_inner_loop
    add	BASE_PTR, END_PTR, #0
    add	r1, ROW, #0
    cmp	r1, #26
    ble	.L_outer_loop
    ldr	r0, =VRAM + 0x8020
    movs	r1, #0
    bl	CopyTextToBg
    ldr	r1, =TextState
    add	r1, #0x2c
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0
    .ltorg
