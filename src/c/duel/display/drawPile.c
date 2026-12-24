#include "global.h"
#include "game/duel.h"
#include "game/field.h"
#include "structs/Duelist.h"
#include "structs/FieldGridCell.h"

#define PILE_CARD GetPileCard(player, zone, count - 1)

/* its card number, 0 for an empty pile */
static inline u16 GetTopCard(s32 player, s32 zone, s32 count) {
    if (count > 0)
        return Duelist[(u32)((PILE_CARD & LOCATION_PLAYER_BIT) << 24) >> 31]
            .cards[LOCATION_SLOT(PILE_CARD)]
            .card;
    return 0;
}

/* a pile with the frame of its top card; the Fusion Deck and the Deck are face down */
void DrawPile(s32 player, s32 zone, u16 shown) {
    u8 count = CountPileCards(player, zone);
    s32 face_up = 1;
    u16 frame = GetTopCard(player, zone, count) ? GetCardFrame((u8)PILE_CARD) : 0;
    u16 height = count != 1 ? count * 3 / Duelist[player].slots_used : 0;

    if (height > 2) height = 2;
    switch (zone) {
        case ZONE_FUSION_DECK:
        case ZONE_DECK:
            frame = 0;
            face_up = 0;
            break;
    }
    DrawZone(player, zone, shown, frame, height, 0, face_up);
}
