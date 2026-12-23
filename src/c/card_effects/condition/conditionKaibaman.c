#include "global.h"
#include "structs/MapMenu.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

u16 CanTributeCard(u32 location, u32 kind, u32 except);
extern const u16 card_number_to_id[];

/* this card can be Tributed and the hand has a Blue-Eyes White Dragon */
s32 ConditionKaibaman(struct CardEffectArgs *args, u32 a1) {
    s32 i;

    if (CanTributeCard(args->location, 3, args->location) && ConditionCanActivate(args, a1))
        for (i = 0; i < Duelist[args->player].hand_count; i++) {
            u8 location = Duelist[args->player].hand[i];

            switch (card_number_to_id[LOCATION_U8_CARD(location).card]) {
                case CARD_BLUE_EYES_WHITE_DRAGON:
                    return 1;
            }
        }
    return 0;
}
