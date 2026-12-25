#include "global.h"
#include "game/screen.h"
#include "strings/debug_strings.h"
#include "structs/SysState.h"
#include "structs/TextState.h"

void JustReturns_080E83F4(void);
void JustReturnsToo(void);
void DebugPrintf(const char *format, ...);
void VBlankIntr(void);
void SerialIntr(void) asm("VBlankIntr+0xAC");
void IrqHandler(void);
extern u8 IrqHandlerEnd[] asm("IrqHandler+0x124");
void CleanWRAMC1b2To1a3(void);
void InitSoundWithTwoEchoUnits(void *, void *, void *);
s32 RunBoot(void);
extern u8 UnkRam_03000024[];

/* sets the console up: clears the memory, copies the interrupt handler to RAM and starts with the boot screens */
void InitSystem(void) {
    DmaFill32(3, 0, 0x02000000, 0x40000);
    DmaFill32(3, 0, 0x03000000, 0x7600);
    FastClearMemory(&SysState, 0x22C);
    JustReturns_080E83F4();
    DebugPrintf(str_start_initialize_n);
    JustReturnsToo();
    IrqHandlerTable[IRQ_SERIAL] = 0;
    IrqHandlerTable[IRQ_HBLANK] = 0;
    IrqHandlerTable[IRQ_VBLANK] = (u32)VBlankIntr;
    IrqHandlerTable[IRQ_VCOUNT] = 0;
    IrqHandlerTable[IRQ_TIMER0] = 0;
    IrqHandlerTable[IRQ_TIMER1] = 0;
    IrqHandlerTable[IRQ_TIMER2] = 0;
    IrqHandlerTable[IRQ_TIMER3] = 0;
    IrqHandlerTable[IRQ_DMA0] = 0;
    IrqHandlerTable[IRQ_DMA1] = 0;
    IrqHandlerTable[IRQ_DMA2] = 0;
    IrqHandlerTable[IRQ_DMA3] = 0;
    IrqHandlerTable[IRQ_KEYPAD] = 0;
    IrqHandlerTable[13] = (u32)SerialIntr;
    IrqHandlerTable[14] = 0;
    IrqHandlerTable[15] = 0;
    DmaCopy16(3, IrqHandler, SysState.unk_4, IrqHandlerEnd - (u8 *)IrqHandler + 16);
    DmaWait(3);
    INTR_VECTOR = (u32)SysState.unk_4;
    REG_IME = 0;
    REG_IE = IE_GAMEPAK | IE_DMA2 | IE_DMA1 | IE_VBLANK;
    REG_DISPSTAT = DISPSTAT_VBL_IRQ | DISPSTAT_HBL_IRQ;
    REG_IME = 1;
    REG_WAITCNT = WAITCNT_PREFETCH | WAITCNT_ROM0_S1 | WAITCNT_ROM0_N3;
    SysState.screen = RunBoot;
    CleanWRAMC1b2To1a3();
    SysState.repeat_mask = 0xF0;
    SysState.repeat_delay = 20;
    SysState.on_ds = IsRunningOnDs();
    InitSoundWithTwoEchoUnits(UnkRam_03000024, UnkRam_03000024 + 4, &TextState.unk_30);
    SysState.unk_174 = 1;
}
