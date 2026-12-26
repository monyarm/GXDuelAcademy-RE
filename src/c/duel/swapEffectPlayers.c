#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

u16 SwapLocationPlayers(u16 locations);

/* turns the players of an effect round, for the other side of a link duel */
void SwapEffectPlayers(struct CardEffectArgs *args) {
    s32 i;

    args->player = 1 - args->player;
    args->location = LOCATION_WITH_PLAYER(args->location, (1 - LOCATION_PLAYER(args->location)) & 1);
    switch (args->event) {
        case CARD_EFFECT_EVENT_SUMMONED:
        case CARD_EFFECT_EVENT_FLIP_SUMMONED:
        case CARD_EFFECT_EVENT_SPECIAL_SUMMONED:
        case CARD_EFFECT_EVENT_MONSTER_SET:
        case CARD_EFFECT_EVENT_SPELL_TRAP_SET:
        case CARD_EFFECT_EVENT_POSITION_CHANGED:
        case CARD_EFFECT_EVENT_EQUIPPED:
        case CARD_EFFECT_EVENT_ATTACK_DECLARED:
        case CARD_EFFECT_EVENT_BEFORE_DAMAGE_CALCULATION:
        case 18:
        case CARD_EFFECT_EVENT_DAMAGE_STEP:
            args->event_value =
                LOCATION_WITH_PLAYER(args->event_value, LOCATION_PLAYER(args->event_value) ^ 1);
            args->event_value_2 =
                LOCATION_WITH_PLAYER(args->event_value_2, LOCATION_PLAYER(args->event_value_2) ^ 1);
            break;
        case CARD_EFFECT_EVENT_DESTROYED:
        case CARD_EFFECT_EVENT_DESTROYED_IN_BATTLE:
        case CARD_EFFECT_EVENT_SENT_TO_GRAVEYARD:
            args->event_value = SwapLocationPlayers(args->event_value);
            args->event_value_2 = SwapLocationPlayers(args->event_value_2);
            break;
        case CARD_EFFECT_EVENT_DAMAGE:
            args->event_value_2 = 1 - (args->event_value_2 & 1);
            break;
        case CARD_EFFECT_EVENT_BATTLE_DAMAGE: {
            u8 first = args->event_value_2;
            u8 second = HIGH_BYTE(args->event_value_2);

            first = LOCATION_WITH_PLAYER(first, LOCATION_PLAYER(first) ^ 1);
            second = LOCATION_WITH_PLAYER(second, LOCATION_PLAYER(second) ^ 1);
            args->event_value_2 = HALFWORD(first, second);
            break;
        }
    }
    for (i = 0; i < args->target_count; i++)
        args->targets[i] =
            LOCATION_WITH_PLAYER(args->targets[i], (1 - LOCATION_PLAYER(args->targets[i])) & 1);
}
