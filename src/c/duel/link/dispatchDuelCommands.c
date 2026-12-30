#include "global.h"
#include "game/duel.h"
#include "game/link_duel.h"
#include "game/gfx.h"
#include "game/player_request.h"
#include "structs/DuelEngine.h"
#include "structs/DuelField.h"
#include "structs/LinkQueue.h"
#include "structs/MonsterRecord.h"
#include "structs/SysState.h"

s32 DequeueDuelCommand(u16 *data);
u32 QueueDuelCommandNoArgs(u16 command);
void SetDuelOptionResult(u16 command);
void SetCardEffectFlags(s32 location, u32 flags);
void SwapMonsterRecordPlayers(void);
void NormalizeDuelActionParams(void);
void SwapEffectPlayers(struct CardEffectArgs *args);
void TriggerCardEffectEvent(u32 player, u16 event, u32 value);
void TriggerCardEffectEventAtLocation(u32 trigger, u32 cards);
void ApplyTargetSelectRequest(u32 player, enum TargetRequest request, const u16 *args, s32 count);
s32 ShowChain(struct CardChain *chain, u16 resolving);
void SendPlayerMonsterZones(s32 player);
void SendPlayerHand(s32 player);
void SendPlayerDeck(s32 player);
void SendPlayerGraveyard(s32 player);
void SendPlayerFusionDeck(s32 player);
void SendPlayerRemovedZone(s32 player);
void SendMainDeck(s32 deck);
void SendSideDeck(s32 deck);
void SendFusionDeck(s32 deck);

#define RECEIVED         DuelEngine.received
#define RECEIVED_WORD(i) (RECEIVED[i] | RECEIVED[(i) + 1] << 16)
#define DONE()                          \
    DuelEngine.command_in_progress = 0; \
    return 1
#define GIVE_UP()                       \
    DUEL_FIELD->select.link_lost = 1;   \
    DuelEngine.command_in_progress = 0; \
    return 0

/* the locations of a pile's cards */
#define RECEIVE_PILE(pile, pile_zone, answer)                                                        \
    player = HIGH_BYTE(RECEIVED[1]);                                                                 \
    count = LOW_BYTE(RECEIVED[1]);                                                                   \
    player = 1 - player;                                                                             \
    for (i = 0; i < count; i++) {                                                                    \
        u16 location = RECEIVED[i + 2];                                                              \
                                                                                                     \
        Duelist[player].pile[i] = location;                                                          \
        LOCATION_CARD(location).zone = PLAYER_ZONE(player & 1, pile_zone);                           \
        LOCATION_CARD(location).zone_index = (PLACE(player & 1, pile_zone, i & 0xFF) & 0xFF00) >> 8; \
    }                                                                                                \
    Duelist[player].pile##_count = count;                                                            \
    QueueDuelCommandNoArgs(answer)

/* carries out the next packet of the other side of a link duel; whether there was one */
s32 DispatchDuelCommands(void) {
    s32 size, i;
    u32 mask;
    s32 player;
    u8 count;
    u32 option;
    struct CardEffectArgs event, effect;

    REG_SIOCNT;
#if !REGION_JP
    mask = SIOCNT_MULTI_ID_MASK;
    mask &= REG_SIOCNT;
    if (mask > 1 << 4) {
        GIVE_UP();
    }
#endif
    if (!SysState.duel_linked) return 0;
    if (DuelEngine.command_in_progress) return 0;
    DuelEngine.command_in_progress = 1;
    RECEIVED[0] = DUEL_COMMAND_NONE;
    size = DequeueDuelCommand(RECEIVED);
    if (SysState.link_queue->connection_lost) {
        QueueDuelCommandNoArgs(DUEL_COMMAND_LINK_LOST);
        GIVE_UP();
    }
    if (size == 0) {
        DuelEngine.idle_frames++;
        if ((u16)(DuelEngine.idle_frames % 5u) * 60 == 0) QueueDuelCommandNoArgs(DUEL_COMMAND_NONE);
        if (DuelEngine.idle_frames > 900u) {
            QueueDuelCommandNoArgs(DUEL_COMMAND_LINK_LOST);
            DUEL_FIELD->select.link_lost = 1;
        }
        DuelEngine.command_in_progress = 0;
        return 0;
    }
    DuelEngine.idle_frames = 0;
    if (HIGH_BYTE(RECEIVED[0]) == HIGH_BYTE(DUEL_OPTION_COMMAND)) {
        option = RECEIVED[0] - DUEL_OPTION_COMMAND;
        SetDuelOptionResult(RECEIVED[0]);
        DuelEngine.option_results[option] = RECEIVED[1];
        DONE();
    }
    switch (RECEIVED[0]) {
        case DUEL_COMMAND_NONE:
            DONE();
        case DUEL_COMMAND_TURN_FINISHED:
            DuelEngine.opponent_turn_finished = 1;
            DONE();
        case DUEL_COMMAND_DUEL_RESULT:
            DuelEngine.duel_result_received = 1;
            switch (RECEIVED[1]) {
                case DUEL_WON:
                    DUEL_FIELD->select.duel_result = DUEL_LOST;
                    break;
                case DUEL_LOST:
                    DUEL_FIELD->select.duel_result = DUEL_WON;
                    break;
                case DUEL_DRAWN:
                    DUEL_FIELD->select.duel_result = DUEL_DRAWN;
                    break;
            }
            DONE();
        case DUEL_COMMAND_SIDE_DECK_OPENED:
            DuelEngine.side_deck_opened = 1;
            DONE();
        case DUEL_COMMAND_SIDE_DECK_DONE:
            DuelEngine.side_deck_opened = 1;
            DuelEngine.side_deck_done = 1;
            DONE();
        case DUEL_COMMAND_READY:
            DuelEngine.other_side_ready = 1;
            DONE();
        case DUEL_COMMAND_TIMER:
            Duelist[1 - RECEIVED[1]].timer = RECEIVED[2];
            DONE();
        case DUEL_COMMAND_UNUSED_F005:
            DuelEngine.unused_34F_7 = 1;
            DONE();
        case DUEL_COMMAND_STATS_REFRESHED:
            DuelEngine.stats_refresh_acknowledged = 1;
            DONE();
        case DUEL_COMMAND_CARD_FLAGS:
            SetCardEffectFlags(REQUEST_SWAP_PLAYER(RECEIVED[1]), RECEIVED_WORD(2));
            DONE();
        case DUEL_COMMAND_PAUSE_PHASE:
            DUEL_FIELD->select.link_phase_paused = 1;
            DONE();
        case DUEL_COMMAND_RESUME_PHASE:
            DUEL_FIELD->select.link_phase_paused = 0;
            DuelEngine.unused_34F_7 = 0;
            DONE();
        case DUEL_COMMAND_MONSTER_RECORD_PENDING:
            DuelEngine.monster_record_pending = 1;
            DONE();
        case DUEL_COMMAND_RESPONSE_DONE:
            DuelEngine.response_done = 1;
            DONE();
        case DUEL_COMMAND_GOT_MONSTERS:
            DuelEngine.monsters_delivered = 1;
            DONE();
        case DUEL_COMMAND_GOT_HAND:
            DuelEngine.hand_delivered = 1;
            DONE();
        case DUEL_COMMAND_GOT_DECK:
            DuelEngine.deck_delivered = 1;
            DONE();
        case DUEL_COMMAND_GOT_GRAVEYARD:
            DuelEngine.graveyard_delivered = 1;
            DONE();
        case DUEL_COMMAND_GOT_FUSION_DECK:
            DuelEngine.fusion_deck_delivered = 1;
            DONE();
        case DUEL_COMMAND_GOT_REMOVED:
            DuelEngine.removed_delivered = 1;
            DONE();
        case DUEL_COMMAND_ACTION_RUNNING:
            DuelEngine.wait_frames = 0;
            DONE();
        case DUEL_COMMAND_ACTION_DONE:
            DuelEngine.action_done = 1;
            DONE();
        case DUEL_COMMAND_QUESTION:
            DuelEngine.question_asked = 1;
            DuelEngine.question_step = 0;
            DuelEngine.question_card = RECEIVED[1];
            DuelEngine.question_extra_1 = RECEIVED[2];
            DuelEngine.question_extra_2 = RECEIVED[3];
            DONE();
        case DUEL_COMMAND_ANSWER:
            DuelEngine.question_answered = 1;
            DuelEngine.question_answer = RECEIVED[1];
            DONE();
        case DUEL_COMMAND_EFFECT_RESOLVED:
            DuelEngine.handler_done = 1;
            DONE();
        case DUEL_COMMAND_CHAIN_LENGTH:
            DuelEngine.chain.length = RECEIVED[1];
            DONE();
        case DUEL_COMMAND_CHAIN_SHOWN:
            DuelEngine.chain_shown = 1;
            DONE();
        case DUEL_COMMAND_LINK_LOST:
            GIVE_UP();
        case DUEL_COMMAND_UNUSED_678:
        case DUEL_COMMAND_UNUSED_375:
            DuelEngine.command_in_progress = 0;
            return 0;
        case DUEL_COMMAND_REFRESH_STATS:
            if (!DuelEngine.stats_refresh_requested) DuelEngine.stats_refresh_requested = 1;
            DONE();
        case DUEL_COMMAND_MONSTER_RECORD:
            LoadDataInWordChuncks(&MonsterRecord, RECEIVED + 1, sizeof(MonsterRecord));
            SwapMonsterRecordPlayers();
            DONE();
        case DUEL_COMMAND_ACTION:
            NormalizeDuelActionParams();
            DuelEngine.received_action_pending = 1;
            DuelEngine.action_step = 0;
            DONE();
        case DUEL_COMMAND_ASK_RESPONSE:
            LoadDataInWordChuncks(&EffectContext.respond_to[0], RECEIVED + 1,
                                  sizeof(EffectContext.respond_to[0]));
            SwapEffectPlayers(&EffectContext.respond_to[0]);
            EffectContext.prompt_step = 0;
            EffectContext.prompt_in_chain = 0;
            DuelEngine.chain_response_asked = 1;
            DONE();
        case DUEL_COMMAND_RESPONSE:
            TriggerCardEffectEventAtLocation(RECEIVED_WORD(1), RECEIVED_WORD(3));
            DuelEngine.response_done = 1;
            DONE();
        case DUEL_COMMAND_EFFECT_EVENT:
            event.player = RECEIVED[1];
            event.event = RECEIVED[2];
            event.location = LOCATION_NONE;
            event.origin = 0;
            event.event_value = RECEIVED[3];
            event.event_value_2 = RECEIVED[4];
            SwapEffectPlayers(&event);
            TriggerCardEffectEvent(event.player, event.event, HALVES(event.event_value, event.event_value_2));
            DONE();
        case DUEL_COMMAND_ASK_CHAIN_RESPONSE:
            LoadDataInWordChuncks(&EffectContext.respond_to[1], RECEIVED + 1,
                                  sizeof(EffectContext.respond_to[1]));
            SwapEffectPlayers(&EffectContext.respond_to[1]);
            LoadDataInWordChuncks(&EffectContext.respond_to[0], &EffectContext.respond_to[1],
                                  sizeof(EffectContext.respond_to[0]));
            EffectContext.prompt_step = 0;
            EffectContext.prompt_in_chain = 1;
            DuelEngine.chain_response_asked = 1;
            DONE();
        case DUEL_COMMAND_RESPONSE_CARD:
            TriggerCardEffectEventAtLocation(
                EFFECT_TRIGGER(1, EffectContext.respond_to[0].event, EffectContext.respond_to[0].origin,
                               REQUEST_SWAP_PLAYER(RECEIVED[1])),
                HALVES(EffectContext.respond_to[0].event_value, EffectContext.respond_to[0].event_value_2));
            LoadDataInWordChuncks(&EffectContext.respond_to[1], &EffectContext.respond_to[0],
                                  sizeof(EffectContext.respond_to[1]));
            DuelEngine.response_done = 1;
            DONE();
        case DUEL_COMMAND_TRIGGER:
            TriggerCardEffectEventAtLocation(RECEIVED_WORD(1), RECEIVED_WORD(1));
            DONE();
        case DUEL_COMMAND_TARGET_REQUEST:
            ApplyTargetSelectRequest(0, RECEIVED[1], RECEIVED + 2, 8);
            DUEL_FIELD->select.linked = 1;
            DONE();
        case DUEL_COMMAND_TARGET_ANSWERS:
            LoadDataInWordChuncks(TargetSelect.answers, RECEIVED + 1, sizeof(TargetSelect.answers));
            DuelEngine.target_request_answered = 1;
            DuelEngine.unused_34F_7 = 0;
            DONE();
        case DUEL_COMMAND_PAY_COST:
            LoadDataInWordChuncks(&DuelEngine.effect, RECEIVED + 3, sizeof(DuelEngine.effect) * 2);
            SwapEffectPlayers(&DuelEngine.effect);
            SwapEffectPlayers(&DuelEngine.effect_target);
            DuelEngine.chain_length = RECEIVED[1];
            DuelEngine.has_effect_target = RECEIVED[2];
            DuelEngine.cost_step = 0;
            DuelEngine.cost_asked = 1;
            DONE();
        case DUEL_COMMAND_COST_PAID:
            DuelEngine.cost_done = 1;
            DuelEngine.unused_34F_7 = 0;
            LoadDataInWordChuncks(&EffectContext.respond_to[0], RECEIVED + 1,
                                  sizeof(EffectContext.respond_to[0]));
            SwapEffectPlayers(&EffectContext.respond_to[0]);
            EffectContext.respond_to[0].player = 1 - EffectContext.respond_to[0].player;
            DONE();
        case DUEL_COMMAND_SELECT_TARGETS:
            LoadDataInWordChuncks(&DuelEngine.effect, RECEIVED + 3, sizeof(DuelEngine.effect) * 2);
            SwapEffectPlayers(&DuelEngine.effect);
            SwapEffectPlayers(&DuelEngine.effect_target);
            DuelEngine.chain_length = RECEIVED[1];
            DuelEngine.has_effect_target = RECEIVED[2];
            DuelEngine.select_target_step = 0;
            DuelEngine.select_target_asked = 1;
            DONE();
        case DUEL_COMMAND_TARGETS_SELECTED:
            DuelEngine.select_target_done = 1;
            DuelEngine.unused_34F_7 = 0;
            LoadDataInWordChuncks(&EffectContext.respond_to[0], RECEIVED + 1,
                                  sizeof(EffectContext.respond_to[0]));
            SwapEffectPlayers(&EffectContext.respond_to[0]);
            DONE();
        case DUEL_COMMAND_RESOLVE_EFFECT:
            LoadDataInWordChuncks(&DuelEngine.effect, RECEIVED + 3, sizeof(DuelEngine.effect) * 2);
            SwapEffectPlayers(&DuelEngine.effect);
            DuelEngine.chain_length = RECEIVED[1];
            DuelEngine.has_effect_target = RECEIVED[2];
            DuelEngine.handler_step = EFFECT_HANDLER_STEP_DONE;
            DuelEngine.handler_asked = 1;
            DONE();
        case DUEL_COMMAND_EFFECT_EVENT_AT_LOCATION: {
            u32 trigger = RECEIVED_WORD(1);
            u32 values = RECEIVED_WORD(3);

            effect.location = TRIGGER_LOCATION(trigger);
            effect.player = TRIGGER_PLAYER(trigger);
            effect.origin = TRIGGER_ORIGIN(trigger);
            effect.negated = 0;
            effect.goes_to_graveyard = 0;
            effect.event = TRIGGER_EVENT(trigger);
            effect.event_value = LOW_HALF(values);
            effect.event_value_2 = HIGH_HALF(values);
            SwapEffectPlayers(&effect);
            TriggerCardEffectEvent(effect.player, effect.event,
                                   HALVES(effect.event_value, effect.event_value_2));
            TriggerCardEffectEventAtLocation(
                EFFECT_TRIGGER(effect.player, effect.event, effect.origin, effect.location),
                HALVES(effect.event_value, effect.event_value_2));
            DONE();
        }
        case DUEL_COMMAND_CHAIN_LINK:
            LoadDataInWordChuncks(&DuelEngine.chain.links[RECEIVED[1]], RECEIVED + 2,
                                  sizeof(struct CardEffectArgs));
            SwapEffectPlayers(&DuelEngine.chain.links[RECEIVED[1]]);
            DONE();
        case DUEL_COMMAND_SHOW_CHAIN:
            ShowChain(&DuelEngine.chain, 0);
            DuelEngine.chain_hide_pending = 1;
            DONE();
        case DUEL_COMMAND_SHOW_RESOLVING_CHAIN:
            ShowChain(&DuelEngine.chain, 1);
            DuelEngine.chain_hide_pending = 1;
            DONE();
        case DUEL_COMMAND_ASK_MONSTERS:
            SendPlayerMonsterZones(0);
            DONE();
        case DUEL_COMMAND_ASK_HAND:
            SendPlayerHand(0);
            DONE();
        case DUEL_COMMAND_ASK_DECK:
            SendPlayerDeck(0);
            DONE();
        case DUEL_COMMAND_ASK_GRAVEYARD:
            SendPlayerGraveyard(0);
            DONE();
        case DUEL_COMMAND_ASK_FUSION_DECK:
            SendPlayerFusionDeck(0);
            DONE();
        case DUEL_COMMAND_ASK_REMOVED:
            SendPlayerRemovedZone(0);
            DONE();
        case DUEL_COMMAND_MONSTERS:
            player = HIGH_BYTE(RECEIVED[1]);
            count = LOW_BYTE(RECEIVED[1]);
            player = 1 - player;
            for (i = 0; i < count; i++) {
                /* right only for player 1, the only one that is sent */
                struct DuelPacket *packet = (struct DuelPacket *)&RECEIVED[player];

                Duelist[player].cards[i].card = packet->data[i - 1] & 0x7FFF;
            }
            Duelist[player].slots_used = count;
            QueueDuelCommandNoArgs(DUEL_COMMAND_GOT_MONSTERS);
            DuelEngine.received_monster_zones = 1;
            DONE();
        case DUEL_COMMAND_HAND:
            RECEIVE_PILE(hand, ZONE_HAND, DUEL_COMMAND_GOT_HAND);
            DuelEngine.received_hand = 1;
            DONE();
        case DUEL_COMMAND_DECK:
            RECEIVE_PILE(deck, ZONE_DECK, DUEL_COMMAND_GOT_DECK);
            DuelEngine.received_deck = 1;
            DONE();
        case DUEL_COMMAND_GRAVEYARD:
            RECEIVE_PILE(graveyard, ZONE_GRAVEYARD, DUEL_COMMAND_GOT_GRAVEYARD);
            DuelEngine.received_graveyard = 1;
            DONE();
        case DUEL_COMMAND_FUSION_DECK:
            RECEIVE_PILE(fusion_deck, ZONE_FUSION_DECK, DUEL_COMMAND_GOT_FUSION_DECK);
            DuelEngine.received_fusion_or_removed = 1;
            DONE();
        case DUEL_COMMAND_REMOVED:
            RECEIVE_PILE(removed, ZONE_REMOVED, DUEL_COMMAND_GOT_REMOVED);
            DuelEngine.received_fusion_or_removed = 1;
            DONE();
        case DUEL_COMMAND_SAVED_MAIN_DECK:
            DuelEngine.saved_deck_received = 1;
            DONE();
        case DUEL_COMMAND_SAVED_SIDE_DECK:
            DuelEngine.saved_deck_received = 1;
            DONE();
        case DUEL_COMMAND_SAVED_FUSION_DECK:
            DuelEngine.saved_deck_received = 1;
            DONE();
        case DUEL_COMMAND_ASK_SAVED_MAIN_DECK:
            SendMainDeck(RECEIVED[1]);
            DONE();
        case DUEL_COMMAND_ASK_SAVED_SIDE_DECK:
            SendSideDeck(RECEIVED[1]);
            DONE();
        case DUEL_COMMAND_ASK_SAVED_FUSION_DECK:
            SendFusionDeck(RECEIVED[1]);
            DONE();
    }
    DuelEngine.command_in_progress = 0;
    return 0;
}
