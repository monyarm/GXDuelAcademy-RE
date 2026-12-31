#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/BattleState.h"
#include "structs/CardEffect.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

s32 FindCardEffect(u16 card);
u32 GetShownCardFlags(u32 location);
s32 CountCardInZones(enum CardId card, u32 exclude, u16 players, enum ZoneMask zones,
                     enum CardStateMask states, s32 first_only);

/* `players`: whose monsters count */
#define IS_FACE_UP_MONSTER(card, players) CountFaceUpInZones(card, players, ZONE_MASK_MONSTER, 1)
#define OF_OPPONENT                       PLAYER_MASK(1 - args->player)

/* whether the card's effect fits the event and has what it needs, and nothing on the field forbids it */
u16 CanTriggerCardEffect(struct CardEffectArgs *args, struct CardEffectArgs *link) {
    u16 card = LOCATION_CARD(args->location).card;
    s32 effect = FindCardEffect(card);

    if (effect < 0) return 0;
    switch (CARD_STATS_RACE(card_stats[card])) {
        case TYPE_TRAP:
            if (IS_FACE_UP_MONSTER(CARD_JINZO, PLAYER_MASK_BOTH)) return 0;
            switch (args->event) {
                case CARD_EFFECT_EVENT_SUMMONED:
                    switch (card_number_to_id[LOCATION_CARD(args->event_value).card]) {
                        case CARD_EAGLE_EYE:
                        case CARD_TACTICAL_ESPIONAGE_EXPERT:
                        case CARD_INVASION_OF_FLAMES:
                        case CARD_CREEPING_DOOM_MANTA:
                            return 0;
                    }
            }
            switch (DUEL_FIELD->select.phase) {
                case PHASE_BATTLE:
                    if (IS_FACE_UP_MONSTER(CARD_PITCH_BLACK_WARWOLF, OF_OPPONENT)) return 0;
                    if (IS_FACE_UP_MONSTER(CARD_MIRAGE_DRAGON, OF_OPPONENT)) return 0;
                    switch (DUEL_FIELD->select.phase_step) {
                        case BATTLE_PHASE_RESOLVE_DECLARATION:
                        case BATTLE_PHASE_START_BATTLE:
                        case BATTLE_PHASE_RUN_BATTLE:
                            if (args->player == 1 - DUEL_FIELD->select.turn_player)
                                switch (card_number_to_id[LOCATION_CARD(BattleState.attacker).card]) {
                                    case CARD_ANCIENT_GEAR_GOLEM:
                                    case CARD_ANCIENT_GEAR_BEAST:
                                    case CARD_ANCIENT_GEAR_SOLDIER:
                                        return 0;
                                }
                    }
            }
            break;
        case TYPE_SPELL:
            if (IS_FACE_UP_MONSTER(CARD_SPELL_CANCELLER, PLAYER_MASK_BOTH)) return 0;
            if (IS_FACE_UP_MONSTER(CARD_MECHANICAL_HOUND, OF_OPPONENT) &&
                Duelist[1 - args->player].hand_count == 0)
                return 0;
            if (CARD_STATS_SUBTYPE(card_stats[card]) == SUBTYPE_QUICK_PLAY)
                if (IS_FACE_UP_MONSTER(CARD_INVADER_OF_DARKNESS, OF_OPPONENT)) return 0;
            break;
    }
    if (effect >= 0) { /* always: tested above */
        u16 (*can_target)(struct CardEffectArgs *, s32) = card_effect_table[effect].can_target;
        u16 (*condition)(struct CardEffectArgs *, struct CardEffectArgs *) =
            card_effect_table[effect].condition;
        u32 flags = card_effect_table[effect].flags;
        u32 event = MASK_BIT(args->event);
        u32 shown = GetShownCardFlags(args->location);

        if (args->event == 0) event = -1; /* any */
        if (args->player == 0 && SAVE_CONFIRM_ACTIVATION && SysState.duel_kind != DUEL_KIND_POOL &&
            flags == -1)
            flags = shown;
        if (card_effect_table[effect].flags != -1 && args->event == 0) return 0;
        if (!(event & flags)) return 0;
        if (!can_target && !condition) return 1;
        if (condition && !condition(args, link)) return 0;
        if (can_target) {
            s32 player, i;

            for (player = 0; player < 2; player++) {
                for (i = 0; i <= ZONE_FIELD; i++) {
                    s32 location = DUEL_FIELD->select.field[player][i];

                    if (location != LOCATION_NONE && can_target(args, location)) return 1;
                }
                for (i = 0; i < Duelist[player].graveyard_count; i++) {
                    s32 location = Duelist[player].graveyard[i];

                    if (location != LOCATION_NONE && can_target(args, location)) return 1;
                }
                for (i = 0; i < Duelist[player].hand_count; i++) {
                    s32 location = Duelist[player].hand[i];

                    if (location != LOCATION_NONE && can_target(args, location)) return 1;
                }
            }
            return 0;
        }
        return 1;
    }
}
