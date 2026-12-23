#include "global.h"
#include "structs/MapMenu.h"
#include "game/fade.h"
#include "game/gfx.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"

s32 GetPlayerRoom(void);
void RoomCleanupForMenu(u32);
void F_0809BF5C(void);
void F_0809BF84(void);
void UpdateHeadChecksum(void);
s32 RoomMenuTransitionUpdate(u32, u32);
void FadeScreenToBlack(void);
s32 FadeIn(s32 speed);
s32 FadeOut(s32 speed);
extern struct RoomBackdrop
{
    u8 unk_0[4];
    u16 room;
} RoomBackdrop;

/* takes the player to a room, 0 for the one they are in */
s32 EventGotoRoom(const u16 *args) {
    s32 done = 0;
    s32 room = args[0];

    if (room == 0) room = GetPlayerRoom();
    if (!RoomState.command_started) {
        RoomState.unk_10 = 0;
        RoomState.command_started = 1;
    }
    switch (RoomState.unk_10) {
        case 0:
            if (FadeOut(SAVE_ANIMATION_SPEED + 1) == 1) {
                RoomCleanupForMenu(0);
                RoomState.unk_10++;
            }
            break;
        case 1:
            F_0809BF5C();
            F_0809BF84();
            SaveData.room = room;
            RoomBackdrop.room = room;
            UpdateHeadChecksum();
            RoomState.unk_10++;
            break;
        case 2:
            if (RoomMenuTransitionUpdate(0, 0) == 1) {
                FadeScreenToBlack();
                RoomState.unk_10++;
            }
            break;
        case 3:
            if (FadeIn(SAVE_ANIMATION_SPEED + 1) == 1) RoomState.unk_10++;
            break;
        default:
            done = 1;
            break;
    }
    return done;
}
