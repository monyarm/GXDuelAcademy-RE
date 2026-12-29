#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 GetNearlyBeatenDuelist(void);
u16 TryActivateResponseCard(struct CardEffectArgs *args, enum CardId card, u32 kind);
extern const u16 ai_group_trap_priority[54 + REGION_JP];

static inline u32 PlayerMonster(s32 i) {
    return DUEL_FIELD->select.field[0][i];
}

static inline u32 IsFaceUp(s32 location) {
    return LOCATION_CARD(location).face_up;
}

/* activates the first Trap Card of the AI's list that answers the event and that it has; whether there was one */
s32 RunAiTrapResponse(struct CardEffectArgs *args, u16 kind) {
    u32 i;
    s32 k;

    for (i = 0; i < ARRAY_SIZE(ai_group_trap_priority); i++) {
        s32 wanted = 1;

        switch (ai_group_trap_priority[i]) {
            case CARD_RING_OF_DESTRUCTION:
                wanted = 0;
                for (k = 0; k < 5; k++) {
                    u8 location = PlayerMonster(k);

                    if (location != LOCATION_NONE && IsFaceUp(location)) wanted = 1;
                }
                break;
            case CARD_TORRENTIAL_TRIBUTE:
                wanted = 0;
                switch (args->event) {
                    case CARD_EFFECT_EVENT_SUMMONED:
                    case CARD_EFFECT_EVENT_FLIP_SUMMONED:
                    case CARD_EFFECT_EVENT_SPECIAL_SUMMONED:
                        if (LOCATION_PLAYER(LOCATION_CARD(args->event_value).zone) == 0) wanted = 1;
                        if (GetNearlyBeatenDuelist() == 1) wanted = 1;
                        break;
                }
                break;
            case CARD_SHADOW_OF_EYES:
                wanted = 0;
                switch (args->event) {
                    case CARD_EFFECT_EVENT_MONSTER_SET:
                        if (LOCATION_PLAYER(LOCATION_CARD(args->event_value).zone) == 0) wanted = 1;
                        break;
                }
                break;
        }
        if (wanted && TryActivateResponseCard(args, ai_group_trap_priority[i], kind)) return 1;
    }
    return 0;
}
