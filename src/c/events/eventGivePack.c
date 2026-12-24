#include "global.h"
#include "strings/system_string.h"
#include "game/event.h"
#include "game/save.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"

extern char MessageText[];
void ClearScreenFade(void);
const char *GetPackName(u32 pack);
void ReplaceStringInTemplate2(char *dst, const char *template, const char *text);
void StartMessage(const char *text, u32 size);
u32 RunMessage(void);
s32 FadeOut(s32 speed);
s32 FadeIn(s32 speed);
void RoomCleanupForMenu(u32);
void F_080D9098(u32, u32, u32 pack, u32);
u16 OpenBasketPacks(void);
u16 RunPackOpening(void);
void F_0809BF5C(void);
void F_0809BF84(void);
s32 RoomMenuTransitionUpdate(u32, u32);
void FadeScreenToBlack(void);

/* gives the player a booster pack, which is opened */
s32 EventGivePack(const u16 *args) {
    s32 done = 0;
    u32 pack = args[0];
    u32 i;

    if (!RoomState.command_started) {
        char *text = MessageText;

        for (i = 0; i < 8; i++) RoomState.counters[i] = 0;
        RoomState.wait_frames = 0;
        ClearScreenFade();
        ReplaceStringInTemplate2(text, str_acquired_5_s_7, GetPackName(pack));
        StartMessage(text, 12);
        RoomState.step = 0;
        RoomState.command_started = 1;
    }
    switch (RoomState.step) {
        case 0:
            if (RunMessage() != 5) break;
            RoomState.step++;
            break;
        case 1:
            if (FadeOut(SAVE_ANIMATION_SPEED + 1) != 1) break;
            RoomCleanupForMenu(0);
            RoomState.step++;
            F_080D9098(1, 1, pack, 1);
            break;
        case 2:
            if (OpenBasketPacks() != 1) break;
            RoomState.step++;
            break;
        case 3:
            if (RunPackOpening() != 1) break;
            F_0809BF5C();
            F_0809BF84();
            RoomState.step++;
            break;
        case 4:
            if (RoomMenuTransitionUpdate(0, 0) != 1) break;
            FadeScreenToBlack();
            RoomState.step++;
            break;
        case 5:
            if (FadeIn(SAVE_ANIMATION_SPEED + 1) != 1) break;
            done = 0;
            RoomState.step++;
            break;
        case 6:
            done = 1;
            break;
    }
    return done;
}
