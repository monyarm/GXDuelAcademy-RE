#include "global.h"
#include "game/link_duel.h"
#include "structs/CardEffectArgs.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "structs/EffectContext.h"

void QueueActionParam(Action16 action, u16 param);
s32 QueueDuelCommandOneArg(u16 command, u16 a);
u16 TestCardFlagAt(u32 location, enum CardFlag flag);
void TriggerCardEffectEventAtLocation(u32 trigger, u32 values);
void RunCardCommand(void);

/* activates the card the player chose to answer with */
void RunResponseCommand(void) {
    enum EffectOrigin origin = 0;

    switch (DuelState.command) {
        case COMMAND_ACTIVATE:
            switch (DuelState.command_zone) {
                case ZONE_SPELL_TRAP:
                case ZONE_FIELD:
                    if (!LOCATION_CARD(DuelState.command_location).face_up) {
                        QueueActionParam(ACTION_FLIP_CARD, DuelState.command_location);
                        return;
                    }
                    origin = TestCardFlagAt(DuelState.command_location, CARD_FLAG_ACTIVATED) ? ORIGIN_FACE_UP
                                                                                             : ORIGIN_SET;
                    break;
                case ZONE_MONSTER:
                    origin = ORIGIN_MONSTER;
                    break;
                case ZONE_HAND:
                    origin = ORIGIN_HAND;
                    break;
            }
            if (origin) {
                if (EffectContext.prompt_in_chain)
                    QueueDuelCommandOneArg(DUEL_COMMAND_RESPONSE_CARD, DuelState.command_location);
                else
                    TriggerCardEffectEventAtLocation(EFFECT_TRIGGER(0, EffectContext.respond_to[0].event,
                                                                    origin, DuelState.command_location),
                                                     EffectContext.respond_to[0].event_value |
                                                         EffectContext.respond_to[0].event_value_2 << 16);
                DUEL_FIELD->select.command_running = 0;
                DUEL_FIELD->select.command_step = 0;
                return;
            }
            break;
    }
    RunCardCommand();
}
