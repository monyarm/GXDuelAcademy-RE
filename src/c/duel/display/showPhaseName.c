#include "global.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/DuelField.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"

u16 PlaceToCursor(u16 place);
void StartPhaseNameAnimation(u16 phase);

/* DUEL_SCREEN_PHASE: the name of the phase flies over the field; 1 at the end */
s32 ShowPhaseName(u16 phase) {
    switch (DuelState.screen_step) {
        case 0:
            REG_BLDCNT = BLDCNT_BLACK | BLDCNT_TOP(BLDCNT_BG1 | BLDCNT_BG2 | BLDCNT_BG3);
            if (phase == PHASE_DRAW) {
                u16 cursor = PlaceToCursor(PLACE(DUEL_FIELD->select.turn_player, ZONE_DECK, 0));

                DuelFieldState.cursor_column = CURSOR_COLUMN(cursor);
                DuelFieldState.cursor_row = CURSOR_ROW(cursor);
                DuelFieldState.flags &= ~FIELD_INFO_LOADED;
            }
            StartPhaseNameAnimation(phase);
            DuelState.screen_step++;
            break;
        case 1: {
            s32 frame = DuelFieldState.objects[1].frame;

            switch (frame) {
                case 0 ... 3:
                    REG_BLDY = (frame + 1) * 2;
                    break;
                case 7 ... 10:
                    REG_BLDY = 8 - (frame - 6) * 2;
                    break;
            }
            ObjAnimeDraw(&DuelFieldState.objects[1], SCREEN_POSITION(40, 52), 0, 0);
            if (ObjAnimeUpdate(&DuelFieldState.objects[1]) == 0) DuelState.screen_step++;
            break;
        }
        case 2:
            REG_BLDCNT = 0;
            REG_BLDY = 0;
            DuelState.screen_step++;
            break;
        default:
            goto end;
    }
    return 0;
end:
    return 1;
}
