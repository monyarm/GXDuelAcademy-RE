#include "global.h"
#include "game/action.h"
#include "card_ids.h"
#include "game/card.h"
#include "structs/Duelist.h"

/* a monster attacks another one; the attack of a Blue-Eyes White Dragon or Red-Eyes B. Dragon rules out Burst Stream of Destruction
   or Inferno Fire Blast this turn */
void ActionAttackMonster(void) {
    switch (ActionQueue.step) {
        case 0:
            SetDuelScreenState(DUEL_SCREEN_ATTACK, 0);
            ActionQueue.step++;
            break;
        default:
            LOCATION_CARD(ActionQueue.current.params[0]).battled_with = ActionQueue.current.params[1];
            LOCATION_CARD(ActionQueue.current.params[1]).battled_with = ActionQueue.current.params[0];
            if (!IS_TOKEN_SLOT(LOCATION_SLOT(ActionQueue.current.params[0]))) {
                switch (card_number_to_id[LOCATION_CARD(ActionQueue.current.params[0]).card]) {
                    case CARD_BLUE_EYES_WHITE_DRAGON:
                        Duelist[LOCATION_PLAYER(LOCATION_CARD(ActionQueue.current.params[0]).zone)]
                            .unk_2AF0_2 = 1;
                        break;
                    case CARD_RED_EYES_B_DRAGON:
                        Duelist[LOCATION_PLAYER(LOCATION_CARD(ActionQueue.current.params[0]).zone)]
                            .unk_2AF0_4 = 1;
                        break;
                }
            }
            ActionQueue.running = 0;
            break;
    }
}
