#include "global.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

u16 F_0809E280(u32 opcode, const u16 *args);
void F_0809E334(void);
void F_0809E2D8(void);
void FadeOutMusic(void);

/* the end of a room's visit: what comes next is a duel, the weekend's screen or the map */
s32 F_0809E95C(void) {
    u16 args[2];

    args[0] = RoomState.unk_146;
    args[1] = 0;
    if (F_0809E280(5, args) == 1) {
        F_0809E334();
        if (RoomState.unk_14A) {
            SysState.unk_222_6 = 1;
            SysState.unk_222_7 = *(u16 *)RoomState.unk_14C;
            SysState.unk_224_7 = RoomState.unk_14E;
            SysState.unk_224_15 = RoomState.unk_14F;
            SysState.step_1 = 4;
        } else if (SaveData.week_day % 7 == 5) {
            FadeOutMusic();
            SysState.step_1 = 12;
        } else {
            SysState.step_1 = 5;
        }
        return 1;
    }
    F_0809E2D8();
    return 0;
}
