#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
void QueueActionParams(enum Action action, u32 a, u32 b);
void TriggerCardEffectEvent(s32 player, s32 event, s32 location);
void QueueShowDeckTopCard(s32 player, s32 location);
void ApplyCardFaceChange(s32 player, s32 location, s32 was_face_down, u16 activate_flip_effect);

void FlipFieldCard(s32 player, s32 location, u16 activate_flip_effect) {
    s32 was_face_down;

    QueueActionParams(PLAYER_ACTION(player, ACTION_FLIP_CARD), (u16)location, 0);
    if (!LOCATION_CARD(location).face_up) QueueShowDeckTopCard(player, location);
    else TriggerCardEffectEvent(DUEL_FIELD->select.turn_player, CARD_EFFECT_EVENT_MONSTER_SET, location);
    was_face_down = 0;
    if (!LOCATION_CARD(location).face_up) was_face_down = 1;
    ApplyCardFaceChange(player, location, was_face_down, activate_flip_effect);
}
