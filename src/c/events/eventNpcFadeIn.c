#include "global.h"
#include "gba/gba_bits.h"
#include "structs/LayerManager.h"
#include "structs/RoomState.h"

#define FADE_FRAMES 20

extern const u16 table_17D6F8C[];
void SetLayerPriority(u16 layer, u32 on);
void SetLayerPosition(u16 layer, u32 position);

/* at a place */
s32 EventNpcFadeIn(const u16 *args) {
    u32 character = LOW_BYTE(args[0]);
    s32 place = HIGH_BYTE(args[0]);
    u16 done = 0;
    u32 i;

    if (!RoomState.command_started) {
        s32 found = 0;

        RoomState.wait_frames = 0;
        RoomState.command_started = 1;
        for (i = 0; i <= 1; i++) {
            if (RoomNpcs.manager.layers[i].character == character) {
                SetLayerPriority(i, 3);
                found = 1;
            }
        }
        if (!found) return 1;
        REG_BLDALPHA = BLDALPHA_BUILD(BLEND_FULL, 0);
        REG_BLDCNT = BLDCNT_BUILD(BLDCNT_BG0 | BLDCNT_BG1 | BLDCNT_BG2 | BLDCNT_BG3, BLDCNT_OBJ, 1);
        RoomState.wait_frames = FADE_FRAMES;
        return 0;
    }
    RoomState.wait_frames--;
    if (RoomState.wait_frames >= 0) {
        i = Div(RoomState.wait_frames * 16, FADE_FRAMES);
        REG_BLDALPHA = BLEND_WEIGHTS(i, BLEND_FULL - i);
    } else {
        REG_BLDALPHA = BLDALPHA_BUILD(0, BLEND_FULL);
    }
    for (i = 0; i <= 1; i++) {
        if (RoomNpcs.manager.layers[i].character == character) {
            SetLayerPosition(i, POSITION(table_17D6F8C[place], 88));
            RoomNpcs.slides[i].x = table_17D6F8C[place];
            RoomNpcs.slides[i].y = 88;
        }
    }
    if (RoomState.wait_frames == 0) {
        for (i = 0; i <= 1; i++)
            if (RoomNpcs.manager.layers[i].character == character) SetLayerPriority(i, 1);
    } else if (RoomState.wait_frames == -1) {
        REG_BLDALPHA = BLDALPHA_BUILD(BLEND_FULL, BLEND_FULL);
        REG_BLDCNT = BLDCNT_TOP(BLDCNT_ALL | BLDCNT_BACKDROP) | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
        done = 1;
    }
    return done;
}
