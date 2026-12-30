#include "global.h"
#include "card_ids.h"
#include "card_types.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/link_duel.h"
#include "structs/CardEffect.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelCard.h"
#include "structs/DuelEngine.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

s32 FindCardEffect(u32 card);
s32 FindCardInZones(enum CardId card, s32 exclude, u16 players, enum ZoneMask zones,
                    enum CardStateMask states, s32 first_only, u8 *location);
void QueueDuelCommand(u16 command, const void *data, u32 size);
void QueueHighlightCard(u32 player, u32 location);
void InflictDamage(u32 player, u32 amount);
void LoadDataInWordChuncks(void *dst, const void *src, u32 size);

#define STEP       EffectContext.activation_step
#define THE_EFFECT EffectContext.respond_to[0]

/* DUEL_COMMAND_PAY_COST and DUEL_COMMAND_SELECT_TARGETS: the effect whose step runs on the other GBA */
struct EffectPacket
{
    u16 chain_length;
    u16 has_target;
    struct CardEffectArgs effect;
    struct CardEffectArgs target; /* not filled in here */
};

#define ASK_OTHER_DUELIST(command)                                             \
    packet.chain_length = EffectContext.chain.length;                          \
    packet.has_target = 0;                                                     \
    LoadDataInWordChuncks(&packet.effect, &THE_EFFECT, sizeof(packet.effect)); \
    QueueDuelCommand(command, &packet, sizeof(packet))

/* behind the cost: the targets, for an effect that has any */
#define GO_ON_BEHIND_COST()                                              \
    if (!EffectContext.select_target_hook) STEP = ACTIVATION_JOIN_CHAIN; \
    else STEP = ACTIVATION_SELECT_TARGETS

/* 1000 damage to the one who activated the effect for each of these Continuous Traps on the field */
#define INFLICT_DAMAGE_BY(card)                                                                           \
    count = FindCardInZones(card, LOCATION_NONE, PLAYER_MASK_BOTH, ZONE_MASK_SPELL_TRAP, STATE_ACTIVE, 0, \
                            &location);                                                                   \
    if (count > 0 && location != LOCATION_NONE) {                                                         \
        QueueHighlightCard(THE_EFFECT.player, location);                                                  \
        InflictDamage(THE_EFFECT.player, count * 1000);                                                   \
    }

/* pays for the effect in respond_to[0], selects its targets and puts it into the chain; 0 when that is done */
s32 RunEffectActivation(void) {
    s32 effect, count;
    u8 location;

    switch (STEP) {
        case ACTIVATION_START:
            effect = FindCardEffect(LOCATION_CARD(THE_EFFECT.location).card);
            if (effect == -1) {
                EffectContext.cost_hook = NULL;
                EffectContext.select_target_hook = NULL;
            } else {
                EffectContext.cost_hook = card_effect_table[effect].cost;
                EffectContext.select_target_hook = card_effect_table[effect].select_target;
            }
            EffectContext.cost_step = 0;
            EffectContext.select_target_step = 0;
            STEP = ACTIVATION_PAY_COST;
            if (!EffectContext.cost_hook) {
                GO_ON_BEHIND_COST();
            } else STEP = ACTIVATION_PAY_COST;
            return 1;
        case ACTIVATION_PAY_COST:
            if (SysState.duel_linked && THE_EFFECT.player) {
                struct EffectPacket packet;

                ASK_OTHER_DUELIST(DUEL_COMMAND_PAY_COST);
                DuelEngine.cost_done = 0;
                STEP++;
                return 1;
            }
            if (!EffectContext.cost_hook(&THE_EFFECT, NULL)) return 1;
            DuelEngine.cost_done = 1;
            GO_ON_BEHIND_COST();
            return 1;
        case ACTIVATION_WAIT_FOR_COST:
            if (DuelEngine.cost_done) {
                GO_ON_BEHIND_COST();
            }
            return 1;
        case ACTIVATION_SELECT_TARGETS:
            if (SysState.duel_linked && THE_EFFECT.player) {
                struct EffectPacket packet;

                ASK_OTHER_DUELIST(DUEL_COMMAND_SELECT_TARGETS);
                DuelEngine.select_target_done = 0;
                STEP++;
                return 1;
            }
            if (EffectContext.select_target_hook(&THE_EFFECT, NULL)) {
                DuelEngine.select_target_done = 1;
                STEP = ACTIVATION_JOIN_CHAIN;
            }
            return 1;
        case ACTIVATION_WAIT_FOR_TARGETS:
            if (!DuelEngine.select_target_done) return 1;
            STEP = ACTIVATION_JOIN_CHAIN;
            return 1;
        case ACTIVATION_JOIN_CHAIN:
            LoadDataInWordChuncks(&EffectContext.chain.links[EffectContext.chain.length++], &THE_EFFECT,
                                  sizeof(struct CardEffectArgs));
            QueueActionParams(ACTION_SET_CARD_FLAG, THE_EFFECT.location, CARD_FLAG_IN_CHAIN);
            switch (CARD_STATS_RACE(card_stats[LOCATION_CARD(THE_EFFECT.location).card])) {
                case TYPE_SPELL:
                    INFLICT_DAMAGE_BY(CARD_CURSE_OF_DARKNESS)
                    break;
                case TYPE_TRAP:
                    INFLICT_DAMAGE_BY(CARD_CHAIN_BURST)
                    break;
            }
            break;
    }
    STEP = ACTIVATION_NONE;
    return 0;
}
