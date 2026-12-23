#include "global.h"
#include "structs/TextState.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

u16 TestCardFlagAt(u32 location, u32 flag);
u16 F_08030834(struct CardEffectArgs *, struct CardEffectArgs *);
void LoadDataInWordChuncks(void *dst, const void *src, u32 size);

struct ChainEntry
{
    struct CardEffectArgs args;
    u8 unk_C[12];
};

u32 F_08031540(struct ChainEntry *link, s32 location) {
    struct ChainEntry own;

    if (link != NULL && link->args.location != location && !TestCardFlagAt(location, 33)) {
        LoadDataInWordChuncks(&own, link, sizeof(own));
        own.args.player = LOCATION_PLAYER(LOCATION_CARD(location).zone);
        own.args.location = location;
        return F_08030834(&own.args, &link->args);
    }
    return 0;
}
