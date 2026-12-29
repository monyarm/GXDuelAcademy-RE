#include "global.h"
#include "audio_ids.h"
#include "game/room.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"
#include "game/save.h"

s32 FadeOut(u32 speed);
u16 GetPlayingSong(void);
void LeaveRoomForScreen(u32 a);
u16 InitPuzzleScreen(void);
u16 RunPuzzleScreen(void);
void PlayMusic(enum Music music);

/* the puzzle duels' menu, opened from a room */
s32 RunPuzzleMenu(void) {
    switch (SysState.step_2) {
        case 0:
            if (FadeOut(SAVE_ANIMATION_SPEED + 1) == 1) {
                REG_DISPCNT = 0;
                RoomState.previous_song = GetPlayingSong();
                LeaveRoomForScreen(0);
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
            NEXT_NIGHT_ROOM_STEP(NIGHT_ROOM_LOAD_SCREEN);
            SysState.step_2 = 0;
            SysState.step_3 = 0;
            SysState.step_4 = 0;
            PlayMusic(RoomState.previous_song);
            break;
    }
    return 0;
}
