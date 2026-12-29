#include "global.h"
#include "structs/TextState.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

u16 TestCardFlagAt(u32 location, enum CardFlag flag);
u16 CanActivateCardEffect(struct CardEffectArgs *, struct CardEffectArgs *);
void LoadDataInWordChuncks(void *dst, const void *src, u32 size);

u32 CanActivateInResponse(struct CardEffectArgs *link, s32 location) {
    struct CardEffectArgs own;

    if (link != NULL && link->location != location && !TestCardFlagAt(location, CARD_FLAG_IN_CHAIN)) {
        LoadDataInWordChuncks(&own, link, sizeof(own));
        own.player = LOCATION_PLAYER(LOCATION_CARD(location).zone);
        own.location = location;
        return CanActivateCardEffect(&own, link);
    }
    return 0;
}
