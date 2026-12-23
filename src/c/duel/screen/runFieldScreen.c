#include "global.h"
#include "card_ids.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"

extern const u16 card_number_to_id[];

s32 ChangeFieldMat(u16 mat);

/* changes the duel field to the parameter's Field Spell */
void RunFieldScreen(void) {
    u16 card = DuelState.screen_param;
    u32 mat;

    switch (DuelState.screen_step) {
        case 0:
            switch (card_number_to_id[card]) {
                FIELD_MAT_CASES(mat)
                default:
                    mat = 0;
                    break;
            }
            DuelFieldState.mat = mat;
            DuelState.screen_step++;
            break;
        case 1:
            if (ChangeFieldMat(DuelFieldState.mat)) DuelState.screen_running = 0;
            break;
    }
}
