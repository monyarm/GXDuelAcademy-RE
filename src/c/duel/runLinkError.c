#include "global.h"
#include "structs/SysState.h"
#include "game/screen.h"

s32 QueueDuelCommandNoArgs(u16 command);
u32 FadeOut(s32 speed);
void FadeOutMusic(void);
void BgResetOffsets(void);
void F_08029430(void);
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
            QueueDuelCommandNoArgs(0xE700);
            if (FadeOut(4)) {
                FadeOutMusic();
                REG_DISPCNT = 0;
                SysState.vblank_callback = NULL;
                REG_IME = 0;
                REG_IE &= ~IE_HBLANK;
                REG_IME = 1;
                REG_IME = 0;
                REG_IE &= ~IE_HBLANK;
                IrqHandlerTable[1] = 0;
                REG_IME = 1;
                BgResetOffsets();
                F_08029430();
                NEXT_STEP();
            }
            return 0;
        case 1:
            if (LoadLinkErrorStep()) {
                F_08029430();
                NEXT_STEP();
            }
            return 0;
        case 2:
            if (FadeInLinkError()) {
                F_08029430();
                NEXT_STEP();
            }
            return 0;
        case 3:
            if (WaitOnLinkError()) {
                F_08029430();
                NEXT_STEP();
            }
            return 0;
        case 4:
            if (FadeOutLinkError()) {
                F_08029430();
                StopMusic();
                SysState.resume_day_music = 1;
                NEXT_STEP();
            }
            return 0;
    }
    return 1;
}
