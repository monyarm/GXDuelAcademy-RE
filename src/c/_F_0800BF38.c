#include "global.h"
#include "structs/DuelState.h"
#include "structs/DuelSettings.h"
struct DuelStateOverlay
{
    u8 pad[0x438];
    u8 byte_438;
};
void F_0809BA5C(void);
void F_0800BF38(void) {
    u32 mask;
    FastClearMemory(&DuelSettings, 4);
    mask = 3;
    ((struct DuelStateOverlay *)&DuelState)->byte_438 &= ~mask;
    F_0809BA5C();
}
