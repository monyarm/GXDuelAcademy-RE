#include "global.h"
#include "game/irq.h"
#include "game/name_entry.h"
#include "structs/SaveData.h"

s32 CopyEnteredName(u8 *name);
void UpdateHeadChecksum(void);

s32 CloseNameEntry(void) {
    if (!NAME_ENTRY_SCREEN->may_cancel) {
        CopyEnteredName((u8 *)SaveData.player.name);
        UpdateHeadChecksum();
    }
    REG_IME = 0;
    REG_IE &= ~IE_HBLANK;
    IrqHandlerTable[IRQ_HBLANK] = 0;
    REG_IME = 1;
    REG_DISPCNT = 0;
    return 1;
}
