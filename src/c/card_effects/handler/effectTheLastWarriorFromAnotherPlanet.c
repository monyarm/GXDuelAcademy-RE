#include "global.h"
#include "structs/TargetSelect.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectTheLastWarriorFromAnotherPlanet(struct CardEffectArgs *args)
{
    s32 i;
    CleanupCardActions();
    for (i = 0; i <= 4; i++) {
        u32 location = TargetSelect.field[args->player][i];
        if (location != LOCATION_NONE && location != args->location)
            SendCardToGraveyard(location,
                                CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                                args->location);
    }
    ProcessCardActions();
    return EFFECT_HANDLER_STEP_DONE;
}
