#include "global.h"
#include "game/action.h"
#include "structs/DuelField.h"

u32 GetCardAtPlace(u32);

/* go to the Battle Phase; on the player's turn the cursor moves to the first monster that can attack */
void ActionEnterBattlePhase(void) {
    s32 zone;
    switch (ActionQueue.step) {
        case 0:
            DUEL_FIELD->select.phase = PHASE_BATTLE;
            SetDuelScreenState(DUEL_SCREEN_BATTLE_PHASE, ActionQueue.current.id & ACTION_PLAYER_1
                                                             ? 0x10000 | PHASE_BATTLE
                                                             : PHASE_BATTLE);
            ActionQueue.step++;
            break;
        case 1:
            RefreshAllCardStats();
            if (!DUEL_FIELD->select.turn_player) {
                for (zone = 0; zone <= 4; zone++) {
                    u16 cell = zone << 8;
                    if (TestCardFlagAt(GetCardAtPlace(cell), CARD_FLAG_CAN_ATTACK)) {
                        SetDuelScreenState(DUEL_SCREEN_SELECT, cell << 16);
                        break;
                    }
                }
            }
            ActionQueue.step++;
            break;
        default:
            ActionQueue.running = 0;
            break;
    }
}
