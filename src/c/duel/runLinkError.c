#include "global.h"
#include "game/link_duel.h"
#include "structs/SysState.h"
#include "game/screen.h"

s32 QueueDuelCommandNoArgs(u16 command);
u32 FadeOut(s32 speed);
void FadeOutMusic(void);
void BgResetOffsets(void);
void LeaveLinkDuel(void);
s32 LoadLinkErrorStep(void);
s32 FadeInLinkError(void);
s32 WaitOnLinkError(void);
s32 FadeOutLinkError(void);
void StopMusic(void);

#define NEXT_STEP() SysState.duel_substep++

/* 1 at the end */
s32 RunLinkError(void) {
    switch (SysState.duel_substep) {
        case 0:
            QueueDuelCommandNoArgs(DUEL_COMMAND_LINK_LOST);
            if (FadeOut(4)) {
                FadeOutMusic();
                REG_DISPCNT = 0;
                SysState.vblank_callback = NULL;
                REG_IME = 0;
                REG_IE &= ~IE_HBLANK;
                REG_IME = 1;
                REG_IME = 0;
                REG_IE &= ~IE_HBLANK;
                IrqHandlerTable[IRQ_HBLANK] = 0;
                REG_IME = 1;
                BgResetOffsets();
                LeaveLinkDuel();
                NEXT_STEP();
            }
            return 0;
        case 1:
            if (LoadLinkErrorStep()) {
                LeaveLinkDuel();
                NEXT_STEP();
            }
            return 0;
        case 2:
            if (FadeInLinkError()) {
                LeaveLinkDuel();
                NEXT_STEP();
            }
            return 0;
        case 3:
            if (WaitOnLinkError()) {
                LeaveLinkDuel();
                NEXT_STEP();
            }
            return 0;
        case 4:
            if (FadeOutLinkError()) {
                LeaveLinkDuel();
                StopMusic();
                SysState.resume_day_music = 1;
                NEXT_STEP();
            }
            return 0;
    }
    return 1;
}
