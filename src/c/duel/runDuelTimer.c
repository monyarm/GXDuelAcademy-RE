#include "global.h"
#include "structs/Duelist.h"
#include "structs/DuelField.h"
#include "structs/SysState.h"
#include "structs/Unk19EE0.h"

u16 IsOtherDuelistsTimeRunning(void);
u16 CheckDuelPhaseValid(void);
void QueueDuelCommandTwoArgs(u16 command, u32 a, u32 b);

/* a link duel's timer: takes the seconds passed from the duelist who is thinking; while effects run,
   they are given back */
void RunDuelTimer(void) {
    if (SysState.vblank_timer > 59) {
        s32 player = DUEL_FIELD->select.turn_player;
        u16 seconds = SysState.vblank_timer / 60u;
        s32 end = 0;

        if (IsOtherDuelistsTimeRunning()) player = 1 - player;
        SysState.vblank_timer = 0;
        switch (UnkRam_02019EE0.phase_step) {
            case 8:
                if (!SysState.unk_208_3) end = 1;
            default:
                if (!end) break;
            case 3:
            case 4:
            case 5:
            case 6:
            case 7:
                if (CheckDuelPhaseValid()) {
                    if ((u32)Duelist[player].timer > seconds) {
                        Duelist[player].timer -= seconds;
                        break;
                    }
                    Duelist[player].timer = 0;
                } else {
                    if ((u32)Duelist[player].timer + seconds <= 35999) Duelist[player].timer += seconds;
                    else Duelist[player].timer = 35999;
                }
                break;
        }
        if (SysState.unk_208_3 && !DUEL_FIELD->select.turn_player)
            QueueDuelCommandTwoArgs(0xF004, player, Duelist[player].timer);
    }
}
