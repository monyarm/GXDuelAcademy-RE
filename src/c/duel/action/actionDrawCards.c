#include "global.h"
#include "game/action.h"
#include "game/duel.h"
#include "structs/ActionQueue.h"
#include "structs/CardPosition.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

void AddTopDeckCardToHand(u32 player, u32 for_draw_phase);
void DrawZoneContents(s32 player, s32 zone);
void ShowCardMove(u32 card, struct CardPosition *from, struct CardPosition *to);

/* parameters: whether an empty Deck loses the duel, the number of cards */
void ActionDrawCards(void) {
    u32 player = ACTION_PLAYER();
    struct CardPosition from, to;

    switch (ActionQueue.step) {
        case 1:
            if (DuelState.screen_running) break;
            if (player == 0) {
                u8 card = Duelist[0].hand_count - 1;
                SetDuelScreenState(DUEL_SCREEN_SELECT, SCREEN_PARAMS(0, HALFWORD(ZONE_HAND, card)));
                ActionQueue.step++;
                break;
            }
            ActionQueue.step++;
        case 2:
            if (DuelState.screen_running) break;
            if (--ActionQueue.current.params[1] != 0) {
                ActionQueue.step = 0;
            } else {
                switch (player) {
                    case 0:
                        EffectContext.players_who_drew |= MASK_BIT(0);
                        break;
                    case 1:
                        EffectContext.players_who_drew |= MASK_BIT(1);
                        break;
                }
                ActionQueue.running = 0;
            }
            break;
        default:
            if (Duelist[player].deck_count == 0) {
                if (ActionQueue.current.params[0]) Duelist[player].cannot_draw = 1;
                DrawZoneContents(player, ZONE_DECK);
                ActionQueue.running = 0;
            } else if (ActionQueue.current.params[1] == 0) {
                ActionQueue.running = 0;
            } else {
                from.player = player;
                from.zone = ZONE_DECK;
                from.index = 0;
                from.defense_position = 0;
                from.face_up = 0;
                to.player = player;
                to.zone = ZONE_HAND;
                to.index = Duelist[player].hand_count;
                to.defense_position = 0;
                to.face_up = 0;
                ShowCardMove(LOCATION_CARD(Duelist[player].deck[0]).card, &from, &to);
                AddTopDeckCardToHand(player, ActionQueue.current.params[0]);
                ActionQueue.step++;
            }
            break;
    }
}
