#include "global.h"
#include "gba/gba_bits.h"
#include "structs/LayerManager.h"
#include "characters.h"
#include "structs/RoomState.h"

#define FADE_FRAMES 20

extern const u16 table_17D6F8C[];
void SetLayerPriority(u16 layer, u32 on);
void SetLayerPosition(u16 layer, u32 position);

/* fades out a character of the room, or everyone; they end up beside the screen */
s32 EventNpcFadeOut(const u16 *args) {
    enum Character character = args[0];
    u16 done = 0;
    u32 i;

    if (!RoomState.command_started) {
        s32 found = 0;

        RoomState.wait_frames = 0;
        RoomState.command_started = 1;
        for (i = 0; i <= 1; i++) {
            if (RoomNpcs.manager.layers[i].character == character || character == CHARACTER_EVERYONE) {
                SetLayerPriority(i, 3);
                found = 1;
            }
        }
        if (!found) return 1;
        REG_BLDALPHA = BLDALPHA_BUILD(0, BLEND_FULL);
        REG_BLDCNT = BLDCNT_BUILD(BLDCNT_BG0 | BLDCNT_BG1 | BLDCNT_BG2 | BLDCNT_BG3, BLDCNT_OBJ, 1);
        RoomState.wait_frames = FADE_FRAMES;
        return 0;
    }
    if (RoomState.wait_frames > 0) {
        RoomState.wait_frames--;
        i = Div(RoomState.wait_frames * 16, FADE_FRAMES);
        REG_BLDALPHA = BLEND_WEIGHTS(BLEND_FULL - i, i);
    } else {
        switch (RoomState.wait_frames) {
            case 0:
                for (i = 0; i <= 1; i++) {
                    if (RoomNpcs.manager.layers[i].character == character ||
                        character == CHARACTER_EVERYONE) {
                        RoomNpcs.slides[i].x = table_17D6F8C[1];
                        RoomNpcs.slides[i].y = 88;
                        SetLayerPosition(i, POSITION(table_17D6F8C[1], 88));
                    }
                }
                RoomState.wait_frames--;
                break;
            case -1:
                for (i = 0; i <= 1; i++)
                    if (RoomNpcs.manager.layers[i].character == character || character == CHARACTER_EVERYONE)
                        SetLayerPriority(i, 1);
                REG_BLDALPHA = BLDALPHA_BUILD(BLEND_FULL, BLEND_FULL);
                REG_BLDCNT =
                    BLDCNT_TOP(BLDCNT_ALL | BLDCNT_BACKDROP) | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
                done = 1;
                break;
        }
    }
    return done;
}
