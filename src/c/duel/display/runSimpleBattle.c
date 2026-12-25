#include "global.h"
#include "audio_ids.h"
#include "structs/BattleState.h"
#include "structs/DuelFieldState.h"
#include "structs/SaveData.h"
#include "game/gfx.h"

void DrawSimpleBattle(u16 step, u16 shown);

#define VALUES      (BattleState.sides[1])
#define NEXT_STEP() DuelFieldState.show_step++

/* the battle without its picture: shows the values of both monsters and the damage; 1 at the end */
s32 RunSimpleBattle(u16 value, u16 value2, u16 shown) {
    switch (DuelFieldState.show_step) {
        case 0:
            DrawSimpleBattle(DuelFieldState.show_step, shown);
            DuelFieldState.scratch += SAVE_ANIMATION_SPEED + 1;
            if (DuelFieldState.scratch > 24) {
                VALUES.values[0] = value;
                VALUES.values[1] = value2;
                VALUES.shown = shown;
                DuelFieldState.scratch = 0;
                NEXT_STEP();
            }
            return 0;
        case 2:
            if (DuelFieldState.scratch == 0) {
                if (!BATTLE_SHOWS(shown, BATTLE_SHOWS_CARD, 1) || !BATTLE_SHOWS(shown, BATTLE_SHOWS_CARD, 0))
                    PlaySfx(SOUND_IMPACT);
                else PlaySfx(SOUND_CARD_CLASH);
            }
            DrawSimpleBattle(DuelFieldState.show_step, shown);
            DuelFieldState.scratch += SAVE_ANIMATION_SPEED + 1;
            if (DuelFieldState.scratch > 24) {
                DuelFieldState.scratch = 0;
                NEXT_STEP();
            }
            return 0;
        case 3:
            DrawSimpleBattle(DuelFieldState.show_step, shown);
            DuelFieldState.scratch += SAVE_ANIMATION_SPEED + 1;
            if (DuelFieldState.scratch > 24) {
                DuelFieldState.scratch = 0;
                NEXT_STEP();
            }
            return 0;
        case 1:
        case 4:
            DrawSimpleBattle(DuelFieldState.show_step, shown);
            NEXT_STEP();
            return 0;
        case 5:
            ClearScreenFade();
            REG_DISPCNT &= ~DISPCNT_WIN0;
            DuelFieldState.flags &= ~FIELD_COVERED;
            NEXT_STEP();
            return 0;
    }
    DuelFieldState.show_step = 0;
    return 1;
}
