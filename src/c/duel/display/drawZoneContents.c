#include "global.h"
#include "game/duel.h"
#include "game/field.h"
#include "structs/Duelist.h"
#include "structs/FieldGridCell.h"
#include "structs/DuelField.h"
#include "structs/TargetSelect.h"

void DrawTokenInZone(u32 player, u32 zone, u16 defense, u16 card);
void DrawCardInZone(u32 player, u32 zone, u16 face_up, u16 defense, u8 location);
void DrawClosedZone(s32 player, s32 zone, u16 closed);

#define PILE_CARD GetPileCard(player, zone, count - 1)

/* its card number, 0 for an empty pile */
static inline u16 GetTopCard(s32 player, s32 zone, s32 count) {
    if (count > 0)
        return Duelist[(u32)((PILE_CARD & LOCATION_PLAYER_BIT) << 24) >> 31]
            .cards[LOCATION_SLOT(PILE_CARD)]
            .card;
    return 0;
}

/* draws what is in a zone (0..10, monsters first) or a pile */
void DrawZoneContents(s32 player, s32 zone) {
    if (zone <= 10) {
        u8 location = DUEL_FIELD->select.field[player][zone];

        if (location != LOCATION_NONE) {
            if (IS_TOKEN_SLOT((u8)LOCATION_SLOT(location)))
                DrawTokenInZone(player, zone, LOCATION_CARD(location).defense_position,
                                LOCATION_CARD(location).card);
            else
                DrawCardInZone(player, zone, LOCATION_CARD(location).face_up,
                               LOCATION_CARD(location).defense_position, location);
        } else if (zone <= 4 && HAS_BIT(Duelist[player].blocked_monster_zones, zone))
            DrawClosedZone(player, zone, 1);
        else DrawCardInZone(player, zone, 0, 0, LOCATION_NONE);
    } else {
        s32 count = (u8)CountPileCards(player, zone);
        u16 shown = count > 0 ? 1 : 0;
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
}
