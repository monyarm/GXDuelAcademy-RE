.file "adds4RegistersInStackAndReturns.S"
.thumb
Adds4RegistersInStackAndReturns:
    push	{r0, r1, r2, r3}
    add	sp, #16
