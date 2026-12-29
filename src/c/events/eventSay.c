#include "global.h"
#include "characters.h"
#include "counters.h"
#include "flags.h"
#include "structs/LayerManager.h"
#include "structs/RoomState.h"
#include "structs/SysState.h"

u16 GetFlag(enum Flag flag);
void SetFlag(enum Flag flag);
void SetCounter(enum Counter counter, u32 count, u32 daily, u32 keep);
void DialogFormatSetup(u32 text, u32 position, u32 size);
s32 IsDialogueTalking(void);
void SetLayerAnim(u16 layer, u32 anim, u32 keep);
void DialogSetSpeed(u32 id);
s32 DialogUpdateAndCheckBusy(void);

/* a line of dialogue: who says it moves their mouth */
s32 EventSay(const u16 *args) {
    u32 text = args[0];
    enum Character speaker = args[1];
    u32 i;

    if (!RoomState.command_started) {
        if (speaker == CHARACTER_SARTYR && !GetFlag(FLAG_TALKED_TO_SARTYR_TODAY)) {
            SetFlag(FLAG_TALKED_TO_SARTYR_TODAY);
            SetCounter(COUNTER_SARTYR_MISSED, 30, 1, 1);
        }
        DialogFormatSetup(text, 0xB01, 0x81D);
        for (i = 0; i <= 1; i++) {
            if (RoomNpcs.manager.layers[i].character == speaker || speaker == CHARACTER_EVERYONE)
                RoomNpcs.slides[i].speaking = 1;
            else RoomNpcs.slides[i].speaking = 0;
            if (speaker == 0) RoomNpcs.slides[i].speaking = 0;
        }
        RoomState.command_started = 1;
    }
    for (i = 0; i <= 1; i++) {
        if (RoomNpcs.slides[i].speaking) {
            if (IsDialogueTalking()) SetLayerAnim(i, 6, 1);
            else SetLayerAnim(i, 7, 0);
        } else {
            SetLayerAnim(i, 4, 1);
        }
    }
    if (SysState.keys_held & KEY_R) DialogSetSpeed(32);
    else DialogSetSpeed(16);
    if (DialogUpdateAndCheckBusy()) return 1;
    return 0;
}
