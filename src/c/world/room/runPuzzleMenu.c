#include "global.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"
#include "game/save.h"

s32 FadeOut(u32 speed);
u16 GetPlayingSong(void);
void RoomCleanupForMenu(u32 a);
u16 InitPuzzleScreen(void);
u16 RunPuzzleScreen(void);
void PlayMusic(u32 music);

/* the puzzle duels' menu, opened from a room */
s32 RunPuzzleMenu(void) {
    switch (SysState.step_2) {
        case 0:
            if (FadeOut(SAVE_ANIMATION_SPEED + 1) == 1) {
                REG_DISPCNT = 0;
                RoomState.unk_144 = GetPlayingSong();
                RoomCleanupForMenu(0);
                SysState.step_2++;
            }
            break;
        case 1:
            if (InitPuzzleScreen() == 1) SysState.step_2++;
            break;
        case 2:
            if (RunPuzzleScreen() == 1) SysState.step_2++;
            break;
        case 3:
            SysState.step_1 = 0;
            SysState.step_2 = 0;
            SysState.step_3 = 0;
            SysState.step_4 = 0;
            PlayMusic(RoomState.unk_144);
            break;
    }
    return 0;
}
