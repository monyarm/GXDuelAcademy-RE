#include "global.h"
#include "card_ids.h"
#include "characters.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/ActionQueue.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/DuelEngine.h"
#include "structs/DuelField.h"
#include "structs/DuelProgress.h"
#include "structs/DuelQuote.h"
#include "structs/Duelist.h"
#include "structs/SysState.h"

void QueueAction(u16 action);
void QueueActionParam(u16 action, u16 param);
void QueueActionParams(u16 action, u16 a, u16 b);
void AskQuestion(const char *text);
void ResetDuelQuotes(void);
s32 GetCardLocationAtSlot(u32 player, enum Zone zone, u32 index);
void QueueHighlightCard(u32 player, u32 location);
void CleanupCardActions(void);
void ProcessCardActions(void);
void SendCardToGraveyard(u32 location, CardDestination16 destination, u16 by);
s32 HandleWinCondition(void);
const char *GetCardNameFromOrdId(u16 card);
void DrawCards(u32 player, u32 count);
void GainFromSolemnWishes(u32 player);
u16 TestCardFlagAt(u32 location, enum CardFlag flag);
void QueueShowSummonFromHand(u32 player, u32 location);
void TriggerCardEffectEvent(u32 player, u16 event, u32 cards);
void TriggerCardEffectEventAtLocation(u32 trigger, u32 cards);

/* what an effect gets of the card on top of the deck */
#define DRAWN_CARD (u16) HALFWORD(drawn, LOCATION_NONE)
#define IS_NORMAL_MONSTER(stats) \
    (CARD_STATS_IS_MONSTER(stats) && CARD_STATS_CATEGORY(stats) == CATEGORY_NORMAL)
#define STATE DUEL_FIELD->select.phase_state

/* one frame of the Draw Phase; 1 when it is over */
s32 RunDrawPhase(void) {
    u16 player = DUEL_FIELD->select.turn_player;
    s32 triggered;
    s32 has_underdog = 0;
    s32 drawn;
    s32 i;
    s32 slot;

    switch (STATE) {
        case 100:
            AskQuestion(str_skip_the_draw_phase);
            STATE++;
            return 0;
        case 0:
            switch (SysState.duel_kind) {
                case DUEL_KIND_POOL:
                    return 1;
            }
            ResetDuelQuotes();
            if (Duelist[player].draw_skips) {
                QueueActionParam(PLAYER_ACTION(player, ACTION_SKIP_DRAW), 0);
                if (Duelist[player].hino_kagu_tsuchi_active)
                    QueueActionParams(PLAYER_ACTION(player, ACTION_CARD_EFFECT), CARD_HINO_KAGU_TSUCHI, 0);
                STATE = 100;
                return 0;
            }
            if (Duelist[player].hino_kagu_tsuchi_active) {
                for (i = 0; i < Duelist[player].hand_count; i++) {
                    s32 location = GetCardLocationAtSlot(player, ZONE_HAND, i);

                    if (location != LOCATION_NONE &&
                        card_number_to_id[LOCATION_CARD(location).card] == CARD_HINO_KAGU_TSUCHI) {
                        QueueHighlightCard(player, location);
                        break;
                    }
                }
                QueueActionParams(PLAYER_ACTION(player, ACTION_CARD_EFFECT), CARD_HINO_KAGU_TSUCHI, 0);
                CleanupCardActions();
                for (i = 0; i < Duelist[player].hand_count; i++)
                    SendCardToGraveyard(Duelist[player].hand[i], CARD_DESTINATION_GRAVEYARD, LOCATION_NONE);
                ProcessCardActions();
            }
            Duelist[player].drop_off_active = 0;
            QueueAction(PLAYER_ACTION(player, ACTION_ENTER_DRAW_PHASE));
            STATE++;
            return 0;
        case 1:
            if (Duelist[player].deck_count == 0) {
                Duelist[player].cannot_draw = 1;
                HandleWinCondition();
                ActionQueue.count = 0;
                DUEL_FIELD->select.action_queue_step = 0;
                DUEL_FIELD->select.unused_18_1 = 0;
                DUEL_FIELD->select.stats_refresh_pending = 0;
                DuelEngine.stats_refresh_requested = 0;
                DuelProgress.phase_step = DUEL_STEP_FINISH_DUEL;
                STATE = 0;
                DUEL_FIELD->select.phase_frames = 0;
                return 0;
            }
            if (player) {
                switch (DUEL_FIELD->select.turn) {
                    case 0:
                    case 1:
                        switch (SysState.duel_opponent) {
                            case CHARACTER_CRONY_A:
                                SayDuelQuote(SysState.duel_opponent, QUOTE_DRAW,
                                             GetCardNameFromOrdId(CardIdToNumber(CARD_INJECTION_FAIRY_LILY)),
                                             NULL);
                                break;
                            default:
                                SayDuelQuote(SysState.duel_opponent, QUOTE_DRAW, NULL, NULL);
                                break;
                        }
                }
            }
            DrawCards(player, 1);
            GainFromSolemnWishes(player);
            drawn = LOCATION_NONE;
            triggered = 0;
            has_underdog = 0;
            /* Heart of the Underdog looks at the card as it is drawn */
            for (slot = 5; slot <= 9; slot++) {
                s32 location = DUEL_FIELD->select.field[player][slot];

                if (location == LOCATION_NONE || IS_TOKEN_SLOT_U32(LOCATION_SLOT(location))) continue;
                if (!LOCATION_CARD(location).face_up || TestCardFlagAt(location, CARD_FLAG_NEGATED)) continue;
                switch (card_number_to_id[LOCATION_CARD(location).card]) {
                    case CARD_HEART_OF_THE_UNDERDOG:
                        if (Duelist[player].deck_count == 0) break;
                        has_underdog = 1;
                        drawn = Duelist[player].deck[0];
                        if (IS_NORMAL_MONSTER(card_stats[LOCATION_CARD(drawn).card])) {
                            TriggerCardEffectEventAtLocation(
                                EFFECT_TRIGGER(player, DRAW_PHASE, ORIGIN_FACE_UP, location), DRAWN_CARD);
                            triggered = 1;
                        } else {
                            QueueShowSummonFromHand(player, location);
                        }
                        break;
                }
            }
            if (!triggered) {
                if (DUEL_FIELD->select.turn_player == 0 && has_underdog) {
                    STATE = 10;
                    return 0;
                }
                TriggerCardEffectEvent(DUEL_FIELD->select.turn_player, DRAW_PHASE, DRAWN_CARD);
            }
            STATE++;
            return 0;
        case 2:
            STATE++;
            return 0;
        case 10:
            AskQuestion(str_you_were_unable_to_draw_a_normal_monster);
            STATE++;
            return 0;
        case 11:
            TriggerCardEffectEvent(DUEL_FIELD->select.turn_player, DRAW_PHASE, DRAWN_CARD);
            STATE = 2;
            return 0;
        case 101:
            return 1;
    }
    return 1;
}
