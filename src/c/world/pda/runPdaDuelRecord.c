#include "global.h"
#include "audio_ids.h"
#include "structs/SysState.h"
struct SysStateOverlay
{
    u8 pad[0x148];
    u16 value_148;
};
void DrawPdaDuelRecord(void);
s32 RunPdaDuelRecord(void) {
    DrawPdaDuelRecord();
    if ((((struct SysStateOverlay *)&SysState)->value_148 & 3) != 0) {
        PlaySfx(SOUND_CANCEL);
        return 1;
    }
    return 0;
}
