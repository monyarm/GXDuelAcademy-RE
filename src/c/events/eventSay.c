#include "global.h"
#include "counters.h"
#include "flags.h"
#include "structs/LayerManager.h"
#include "structs/RoomState.h"
#include "structs/SysState.h"

u16 GetFlag(u32 flag);
void SetFlag(u32 flag);
void SetCounter(u32 counter, u32 count, u32 daily, u32 keep);
void DialogFormatSetup(u32 text, u32 position, u32 size);
s32 F_080BD608(void);
void SetLayerAnim(u16 layer, u32 anim, u32 keep);
void DialogSetPortraitId(u32 id);
s32 DialogUpdateAndCheckBusy(void);

/* a line of dialogue: who says it moves their mouth */
s32 EventSay(const u16 *args) {
    u32 text = args[0];
    u32 speaker = args[1];
    u32 i;

    if (!RoomState.command_started) {
        if (speaker == 11 && !GetFlag(FLAG_TALKED_TO_SARTYR_TODAY)) {
            SetFlag(FLAG_TALKED_TO_SARTYR_TODAY);
            SetCounter(COUNTER_SARTYR_MISSED, 30, 1, 1);
        }
        DialogFormatSetup(text, 0xB01, 0x81D);
        for (i = 0; i <= 1; i++) {
            if (RoomNpcs.manager.layers[i].character == speaker || speaker == 36)
                RoomNpcs.slides[i].speaking = 1;
            else RoomNpcs.slides[i].speaking = 0;
            if (speaker == 0) RoomNpcs.slides[i].speaking = 0;
        }
        RoomState.command_started = 1;
    }
    for (i = 0; i <= 1; i++) {
        if (RoomNpcs.slides[i].speaking) {
            if (F_080BD608()) SetLayerAnim(i, 6, 1);
            else SetLayerAnim(i, 7, 0);
        } else {
            SetLayerAnim(i, 4, 1);
        }
    }
    if (SysState.keys_held & KEY_R) DialogSetPortraitId(32);
    else DialogSetPortraitId(16);
    if (DialogUpdateAndCheckBusy()) return 1;
    return 0;
}
