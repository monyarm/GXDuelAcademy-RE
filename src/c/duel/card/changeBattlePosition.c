#include "global.h"
#include "card_ids.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "game/card.h"
#include "game/duel.h"

void QueueActionParams(enum Action action, u32 a, u32 b);
void QueueShowDeckTopCard(u32 player, u32 location);
void TriggerCardEffectEvent(u32 player, u32 event, u32 location);
s32 TryTriggerCardEffect(u32 trigger, u32 value);
s32 CanActivateOutsideChain(u32 player, u32 location);
u16 ApplyCardFaceChange(u32 player, u32 location, u32 was_face_down, u16 activate_flip_effect);

#define TRIGGER EFFECT_TRIGGER(LOCATION_PLAYER(LOCATION_CARD(location).zone), event, ORIGIN_MONSTER, location)

void ChangeBattlePosition(u32 player, u16 location, u16 turns, u16 activate_flip_effect) {
    u32 done = 0;
    u32 event = CARD_EFFECT_EVENT_POSITION_CHANGED;

    if PLACE_ZONE (LOCATION_CARD(location).zone) return;
    QueueActionParams(PLAYER_ACTION(player, ACTION_CHANGE_POSITION), location, turns);
    if (turns) {
        if (!LOCATION_CARD(location).face_up) QueueShowDeckTopCard(player, location);
        else event = CARD_EFFECT_EVENT_MONSTER_SET;
    }
    if (turns) {
        u32 was_face_down = 0;

        if (!LOCATION_CARD(location).face_up) was_face_down = 1;
        done = ApplyCardFaceChange(player, location, was_face_down, activate_flip_effect);
    }
    if (LOCATION_CARD(location).defense_position) {
        switch (card_number_to_id[LOCATION_CARD(location).card]) {
            case CARD_CRASS_CLOWN:
                if (CanActivateOutsideChain(player, location)) {
                    TryTriggerCardEffect(TRIGGER, location);
                    return;
                }
                break;
        }
    } else {
        switch (card_number_to_id[LOCATION_CARD(location).card]) {
            case CARD_DREAM_CLOWN:
            case CARD_TAINTED_WISDOM:
            case CARD_ORD_4503:
            case CARD_BLADE_RABBIT:
                if (LOCATION_CARD(DuelState.command_location).face_up &&
                    CanActivateOutsideChain(player, location)) {
                    TryTriggerCardEffect(TRIGGER, location);
                    done = 1;
                }
                break;
        }
    }
    if (!done) TriggerCardEffectEvent(DUEL_FIELD->select.turn_player, event, location);
}
