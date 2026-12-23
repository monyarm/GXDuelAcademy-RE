#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"

s32 FadeOutToWhite(u32);
void F_08084328(u32);
s32 F_080843F0(void);
s32 F_08084430(void);
s32 F_08009E7C(void);
s32 F_08009E90(void);
void F_08084440(void);
s32 F_08084460(u32 letter);
s32 F_080843B8(void);
void F_0808231C(void);
s32 F_0808233C(u32 turn);

void F_0800B398(void) {
    u16 param = DuelState.screen_param;

    switch (DuelState.screen_state) {
        case DUEL_SCREEN_UNK_36:
            switch (DuelState.screen_step) {
                case 0:
                    if (FadeOutToWhite(1)) {
                        DuelFieldState.flags |= 0x8040;
                        F_08084328(0);
                        DuelState.screen_step++;
                    }
                    break;
                case 1:
                    DuelState.screen_step++;
                    break;
                case 2:
                    if (F_080843F0()) DuelState.screen_step++;
                    break;
                case 3:
                    if (F_08084430()) {
                        DuelFieldState.flags &= 0x7FBF;
                        DuelState.screen_step++;
                    }
                    break;
                case 4:
                    if (F_08009E7C()) {
                        DuelFieldState.flags &= 0x7FBF;
                        DuelState.screen_step++;
                    }
                    break;
                case 5:
                    if (F_08009E90()) DuelState.screen_running = 0;
                    break;
            }
            break;
        case DUEL_SCREEN_DESTINY_BOARD:
            switch (DuelState.screen_step) {
                case 0:
                    F_08084440();
                    DuelFieldState.flags |= 0x40;
                    DuelState.screen_step++;
                    break;
                case 1:
                    if (F_08084460(param)) {
                        DuelState.screen_step++;
                        if (param == 5) DuelState.screen_step++;
                    }
                    break;
                case 2:
                    DuelFieldState.flags &= ~0x40;
                    DuelState.screen_running = 0;
                    break;
                case 3:
                    DuelFieldState.flags |= 0x8000;
                    F_08084328(1);
                    DuelState.screen_step++;
                    break;
                case 4:
                    if (F_080843B8()) DuelState.screen_step++;
                    break;
                case 5:
                    if (F_080843F0()) DuelState.screen_step++;
                    break;
                case 6:
                    if (F_08084430()) {
                        DuelFieldState.flags &= 0x7FBF;
                        DuelState.screen_step++;
                    }
                    break;
                case 7:
                    if (F_08009E7C()) {
                        DuelFieldState.flags &= 0x7FBF;
                        DuelState.screen_step++;
                    }
                    break;
                case 8:
                    if (F_08009E90()) DuelState.screen_running = 0;
                    break;
            }
            break;
        case DUEL_SCREEN_FINAL_COUNTDOWN:
            switch (DuelState.screen_step) {
                case 0:
                    F_0808231C();
                    DuelFieldState.flags |= 0x40;
                    DuelState.screen_step++;
                    break;
                case 1:
                    if (F_0808233C(param)) {
                        DuelState.screen_step++;
                        if (param == 20) DuelState.screen_step++;
                    }
                    break;
                case 2:
                    DuelFieldState.flags &= ~0x40;
                    DuelState.screen_running = 0;
                    break;
                case 3:
                    DuelFieldState.flags |= 0x8000;
                    F_08084328(2);
                    DuelState.screen_step++;
                    break;
                case 4:
                    if (F_080843B8()) DuelState.screen_step++;
                    break;
                case 5:
                    if (F_080843F0()) DuelState.screen_step++;
                    break;
                case 6:
                    if (F_08084430()) DuelState.screen_step++;
                    break;
                case 7:
                    if (F_08009E7C()) {
                        DuelFieldState.flags &= 0x7FBF;
                        DuelState.screen_step++;
                    }
                    break;
                case 8:
                    if (F_08009E90()) DuelState.screen_running = 0;
                    break;
            }
            break;
        default:
            DuelState.screen_running = 0;
            break;
    }
}
