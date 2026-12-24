#include "global.h"
#include "gba/gba_bits.h"
#include "structs/LayerManager.h"
#include "structs/RoomState.h"

#define FADE_FRAMES 20

extern const u16 table_17D6F8C[];
void F_08001A08(u16 layer, u32 on);
void F_08002024(u16 layer, u32 position);

/* fades in a character of the room at a place */
s32 EventNpcFadeIn(const u16 *args) {
    u32 character = args[0] & 0xFF;
    s32 place = args[0] >> 8;
    u16 done = 0;
    u32 i;

    if (!RoomState.command_started) {
        s32 found = 0;

        RoomState.wait_frames = 0;
        RoomState.command_started = 1;
        for (i = 0; i <= 1; i++) {
            if (RoomNpcs.manager.layers[i].unk_0 == character) {
                F_08001A08(i, 3);
                found = 1;
            }
        }
        if (!found) return 1;
        REG_BLDALPHA = BLDALPHA_BUILD(16, 0);
        REG_BLDCNT = BLDCNT_BUILD(BLDCNT_BG0 | BLDCNT_BG1 | BLDCNT_BG2 | BLDCNT_BG3, BLDCNT_OBJ, 1);
        RoomState.wait_frames = FADE_FRAMES;
        return 0;
    }
    RoomState.wait_frames--;
    if (RoomState.wait_frames >= 0) {
        i = Div(RoomState.wait_frames * 16, FADE_FRAMES);
        REG_BLDALPHA = (u8)i | (u8)(16 - i) << 8;
    } else {
        REG_BLDALPHA = BLDALPHA_BUILD(0, 16);
    }
    for (i = 0; i <= 1; i++) {
        if (RoomNpcs.manager.layers[i].unk_0 == character) {
            F_08002024(i, table_17D6F8C[place] | 88 << 16);
            RoomNpcs.slides[i].x = table_17D6F8C[place];
            RoomNpcs.slides[i].y = 88;
        }
    }
    if (RoomState.wait_frames == 0) {
        for (i = 0; i <= 1; i++)
            if (RoomNpcs.manager.layers[i].unk_0 == character) F_08001A08(i, 1);
    } else if (RoomState.wait_frames == -1) {
        REG_BLDALPHA = BLDALPHA_BUILD(16, 16);
        REG_BLDCNT = 0x3F3F;
        done = 1;
    }
    return done;
}
