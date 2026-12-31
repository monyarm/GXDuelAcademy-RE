#include "global.h"
#include "structs/CardEffectArgs.h"
#include "card_ids.h"
#include "card_types.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/link_duel.h"
#include "structs/CardEffect.h"
#include "structs/DuelEngine.h"
#include "structs/DuelField.h"
#include "structs/DuelProgress.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"
#include "structs/TargetSelect.h"

s32 HandleWinCondition(void);
s32 ShowChain(struct CardChain *chain, u16 resolving);
s32 IsChainShown(void);
u16 ResolvesOnOtherGba(struct CardEffectArgs *link);
u16 GoesToGraveyardAfterChain(struct CardEffectArgs *args);
void GainFromSolemnWishes(s32 player);
void CleanupCardActions(void);
void ProcessCardActions(void);
void UpdateNegatedCards(void);
s32 QueueAddSpellCounter(s32 location);
void LoadDataInWordChuncks(void *dst, const void *src, u32 size);
u32 QueueDuelCommand(u16 command, const void *data, s32 size);
u32 QueueDuelCommandOneArg(u16 command, u16 a);
s32 FindCardEffect(u16 card);
void DestroyCard(s32 player, s32 location, u16 by);
void SendCardToGraveyard(u32 location, CardDestination16 destination, u32 by);
s32 InflictDamage(s32 player, s32 damage);

/* the link that takes effect: the last one */
#define LINK EffectContext.chain.links[EffectContext.chain.length - 1]
/* the link before it, which it answers */
#define ANSWERED_LINK    EffectContext.chain.links[EffectContext.chain.length - 2]
#define LINK_CARD        LOCATION_CARD(LINK.location)
#define NUMBER(location) card_number_to_id[LOCATION_CARD(location).card]
#define STATS(at)        card_stats[LOCATION_CARD(at).card]
#define ON_FIELD_CASES    \
    case ZONE_MONSTER:    \
    case ZONE_SPELL_TRAP: \
    case ZONE_FIELD:
/* what the duelist did, for the practical exam and the shop */
#define COUNT_UP(field, limit) \
    if (Duelist[LINK.player].field < limit) Duelist[LINK.player].field++
#define FIELD_CARD(player, zone) DUEL_FIELD->select.field[player][zone]
#define END_IF_WON()            \
    if (HandleWinCondition()) { \
        END_DUEL();             \
        return 1;               \
    }
#define IS_CARD(location) ((location) != LOCATION_NONE && !IS_TOKEN_SLOT(LOCATION_SLOT(location)))

/* runs the effects of the chain, from the last link to the first; 0 when it is over */
s32 RunChainResolution(void) {
    s32 i; /* also a player */

    switch (EffectContext.resolve_step) {
        case RESOLVE_START:
            if (EffectContext.chain.initial_length <= 1) {
                EffectContext.resolve_step += RESOLVE_LINK - RESOLVE_START;
                UpdateNegatedCards();
                return 1;
            }
            if (SysState.duel_linked) {
                QueueDuelCommandOneArg(DUEL_COMMAND_CHAIN_LENGTH, EffectContext.chain.length);
                for (i = 0; i < EffectContext.chain.length; i++) {
                    u16 data[128];
                    u16 *at = data;
                    *at++ = i;
                    LoadDataInWordChuncks(at, &EffectContext.chain.links[i], sizeof(struct CardEffectArgs));
                    QueueDuelCommand(DUEL_COMMAND_CHAIN_LINK, data, 2 + sizeof(struct CardEffectArgs));
                }
                QueueDuelCommandOneArg(DUEL_COMMAND_SHOW_RESOLVING_CHAIN, EffectContext.chain.length);
                DuelEngine.chain_shown = 0;
            }
            EffectContext.resolve_step++;
            return 1;
        case RESOLVE_SHOW_CHAIN:
            ShowChain(&EffectContext.chain, 1);
            EffectContext.resolve_step++;
            return 1;
        case RESOLVE_WAIT_FOR_CHAIN:
            if (!IsChainShown()) EffectContext.resolve_step++;
            return 1;
        case RESOLVE_WAIT_FOR_OTHER:
            if (SysState.duel_linked && !DuelEngine.chain_shown) {
                UpdateNegatedCards();
                return 1;
            }
            EffectContext.resolve_step++;
            return 1;
        case RESOLVE_LINK:
            END_IF_WON()
            EffectContext.effect_index = FindCardEffect(LINK_CARD.card);
            if (EffectContext.effect_index < 0) {
                EffectContext.resolve_step = RESOLVE_NEXT_LINK;
                return 1;
            }
            EffectContext.handler = card_effect_table[EffectContext.effect_index].handler;
            if (!EffectContext.handler) {
                EffectContext.resolve_step = RESOLVE_NEXT_LINK;
                return 1;
            }
            if (CARD_STATS_RACE(STATS(LINK.location)) > (u32)TYPE_REPTILE) {
                s32 negated = 0;
                if (LINK.origin != ORIGIN_GRAVEYARD && TestCardFlagAt(LINK.location, CARD_FLAG_NEGATED))
                    negated = 1;
                if (CARD_STATS_SUBTYPE(STATS(LINK.location)) == SUBTYPE_CONTINUOUS &&
                    PLACE_ZONE(LINK_CARD.zone) != ZONE_SPELL_TRAP) {
                    switch (NUMBER(LINK.location)) {
                        case CARD_CATHEDRAL_OF_NOBLES:
                            if (LINK.origin != ORIGIN_FACE_UP) negated = 1;
                            break;
                        default:
                            negated = 1;
                    }
                }
                switch (NUMBER(LINK.location)) {
                    case CARD_ORD_5246: /* cannot be negated */
                        negated = 0;
                        LINK.negated = 0;
                        break;
                }
                if (negated) LINK.negated = 1;
            } else if (LINK.negated) {
                EffectContext.resolve_step = RESOLVE_NEXT_LINK;
                return 1;
            }
            EffectContext.listing_location = LINK.location;
            EffectContext.players_who_drew = 0;
            if (LINK.goes_to_graveyard && LINK.negated) {
                switch (PLACE_ZONE(LOCATION_CARD(EffectContext.listing_location).zone)) {
                    ON_FIELD_CASES
                    DestroyCard(LINK.player, EffectContext.listing_location, LOCATION_NONE);
                }
                EffectContext.resolve_step = RESOLVE_NEXT_LINK;
                return 0;
            }
            EffectContext.handler_step = EFFECT_HANDLER_STEP_START;
            EffectContext.handler_counter = 0;
            EffectContext.resolve_step++;
            switch (PLACE_ZONE(LINK_CARD.zone)) {
                ON_FIELD_CASES
                QueueActionParam(ACTION_REFRESH_SELECTED_CARD, LINK.location);
            }
            return 1;
        case RESOLVE_RUN_HANDLER:
            END_IF_WON()
            if (ResolvesOnOtherGba(&LINK)) {
                /* as DispatchDuelCommands reads it */ struct
                {
                    u16 length;
                    u16 has_target;
                    struct CardEffectArgs effect, target;
                } data;
                data.length = EffectContext.chain.length;
                if (EffectContext.chain.length > 1) {
                    struct CardEffectArgs *effect = &data.effect, *target = &data.target;
                    data.has_target = 1;
                    LoadDataInWordChuncks(effect, &LINK, sizeof(struct CardEffectArgs));
                    LoadDataInWordChuncks(target, &ANSWERED_LINK, sizeof(struct CardEffectArgs));
                } else {
                    struct CardEffectArgs *effect = &data.effect;
                    data.has_target = 0;
                    LoadDataInWordChuncks(effect, &LINK, sizeof(struct CardEffectArgs));
                }
                QueueDuelCommand(DUEL_COMMAND_RESOLVE_EFFECT, &data, sizeof(data));
                DuelEngine.handler_done = 0;
                EffectContext.resolve_step++;
                return 1;
            }
            if (EffectContext.chain.length > 1)
                EffectContext.handler_step = EffectContext.handler(&LINK, &ANSWERED_LINK);
            else EffectContext.handler_step = EffectContext.handler(&LINK, NULL);
            if (EffectContext.handler_step == EFFECT_HANDLER_STEP_DONE) {
                DuelEngine.handler_done = 1;
                EffectContext.resolve_step = RESOLVE_LINK_DONE;
            }
            return 1;
        case RESOLVE_WAIT_FOR_HANDLER:
            END_IF_WON()
            if (DuelEngine.handler_done) EffectContext.resolve_step = RESOLVE_LINK_DONE;
            return 1;
        case RESOLVE_LINK_DONE:
            if (TestCardFlagAt(EffectContext.listing_location, CARD_FLAG_IN_CHAIN))
                QueueActionParams(ACTION_CLEAR_CARD_FLAG, LINK.location, CARD_FLAG_IN_CHAIN);
            if (!TestCardFlagAt(EffectContext.listing_location, CARD_FLAG_ACTIVATED))
                QueueActionParams(ACTION_SET_CARD_FLAG, EffectContext.listing_location, CARD_FLAG_ACTIVATED);
            END_IF_WON()
            if (!LINK.negated) switch (LINK.origin) {
                    case ORIGIN_HAND:
                    case ORIGIN_SET:
                    case ORIGIN_MONSTER:
                        switch (CARD_STATS_RACE(STATS(EffectContext.listing_location))) {
                            case TYPE_SPELL: {
                                s32 zone;
                                for (i = 0; i < 2; i++)
                                    for (zone = 0; zone < 10; zone++) {
                                        s32 location = FIELD_CARD(i, zone);
                                        if (IS_CARD(location) && LOCATION_CARD(location).face_up)
                                            switch (NUMBER(location)) {
                                                case CARD_SKILLED_WHITE_MAGICIAN:
                                                case CARD_SKILLED_DARK_MAGICIAN:
                                                case CARD_MAGICAL_MARIONETTE:
                                                case CARD_ROYAL_MAGICAL_LIBRARY:
                                                case CARD_LEGENDARY_FLAME_LORD:
                                                case CARD_BLAST_MAGICIAN:
                                                    QueueAddSpellCounter(location);
                                                    break;
                                                case CARD_TOWER_OF_BABEL:
                                                    /* destroyed by its fourth counter */
                                                    if (!TestCardFlagAt(location, CARD_FLAG_IN_CHAIN) &&
                                                        QueueAddSpellCounter(location) == 4) {
                                                        QueueShowSummonFromHand(i, location);
                                                        DestroyCard(
                                                            LOCATION_PLAYER(LOCATION_CARD(location).zone),
                                                            location, location);
                                                        InflictDamage(EffectContext.respond_to[0].player,
                                                                      3000);
                                                    }
                                                    break;
                                            }
                                    }
                                COUNT_UP(spells_used, 127u);
                                switch (CARD_STATS_SUBTYPE(STATS(EffectContext.listing_location))) {
                                    case SUBTYPE_EQUIP:
                                        Duelist[LINK.player].used_equip_spell = 1;
                                        break;
                                    case SUBTYPE_RITUAL:
                                        Duelist[LINK.player].used_ritual_spell = 1;
                                        break;
                                    case SUBTYPE_CONTINUOUS:
                                        Duelist[LINK.player].used_continuous_spell = 1;
                                        break;
                                    case SUBTYPE_QUICK_PLAY:
                                        Duelist[LINK.player].used_quick_play_spell = 1;
                                        break;
                                    case SUBTYPE_FIELD:
                                        Duelist[LINK.player].used_field_spell = 1;
                                        break;
                                    default:
                                        COUNT_UP(normal_spells_used, 7u);
                                        break;
                                }
                                switch (NUMBER(EffectContext.listing_location)) {
                                    case CARD_POLYMERIZATION:
                                    case CARD_ORD_4867:
                                    case CARD_POWER_BOND:
                                    case CARD_MIRACLE_FUSION:
                                    case CARD_DRAGONS_MIRROR:
                                        Duelist[LINK.player].used_fusion_spell = 1;
                                        break;
                                    case CARD_FUSION_GATE:
                                        /* never true: only the origins above get here */
                                        if (LINK.origin == ORIGIN_FACE_UP)
                                            Duelist[LINK.player].used_fusion_spell = 1;
                                        break;
                                }
                                break;
                            }
                            case TYPE_TRAP:
                                COUNT_UP(traps_used, 127u);
                                switch (CARD_STATS_SUBTYPE(STATS(EffectContext.listing_location))) {
                                    case SUBTYPE_CONTINUOUS:
                                        Duelist[LINK.player].used_continuous_trap = 1;
                                        break;
                                    case SUBTYPE_COUNTER:
                                        Duelist[LINK.player].used_counter_trap = 1;
                                        break;
                                    default:
                                        COUNT_UP(normal_traps_used, 7u);
                                        break;
                                }
                                break;
                            default:
                                COUNT_UP(monster_effects_used, 127u);
                                break;
                        }
                }
            if (EffectContext.players_who_drew & PLAYER_MASK(0)) GainFromSolemnWishes(0);
            if (EffectContext.players_who_drew & PLAYER_MASK(1)) GainFromSolemnWishes(1);
            EffectContext.resolve_step = RESOLVE_NEXT_LINK;
            return 1;
        case RESOLVE_NEXT_LINK:
            QueueAction(ACTION_REFRESH_ALL_CARD_STATS);
            EffectContext.chain.length--;
            if (EffectContext.chain.length) {
                EffectContext.resolve_step = RESOLVE_START;
                return 1;
            }
            break;
    }
    EffectContext.resolve_step = RESOLVE_NONE;
    CleanupCardActions();
    for (i = 0; i < EffectContext.chain.initial_length; i++) {
        struct CardEffectArgs *link = &EffectContext.chain.links[i];
        if (GoesToGraveyardAfterChain(link)) {
            s32 destination = CARD_MOVE_RESOLVED | CARD_DESTINATION_GRAVEYARD;
            if (link->goes_to_graveyard) destination |= CARD_MOVE_DESTROYED;
            switch (PLACE_ZONE(LOCATION_CARD(link->location).zone)) {
                ON_FIELD_CASES
                SendCardToGraveyard(link->location, destination | CARD_MOVE_BY(link->player), LOCATION_NONE);
            }
        }
    }
    ProcessCardActions();
    return 0;
}
