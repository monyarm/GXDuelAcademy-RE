#ifndef GAME_IRQ_H
#define GAME_IRQ_H

/* the places of the handlers in IrqHandlerTable, in the order IrqHandler tests the interrupts */
enum Irq
{
    IRQ_SERIAL,
    IRQ_HBLANK,
    IRQ_VBLANK,
    IRQ_VCOUNT,
    IRQ_TIMER0,
    IRQ_TIMER1,
    IRQ_TIMER2,
    IRQ_TIMER3,
    IRQ_DMA0,
    IRQ_DMA1,
    IRQ_DMA2,
    IRQ_DMA3,
    IRQ_KEYPAD,
    IRQ_GAMEPAK,
};

extern u32 IrqHandlerTable[];

#endif
