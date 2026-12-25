#include "global.h"
#include "game/duel.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"

u16 GetCursorPlace(void);
u8 GetCardAtPlace(u16 place);
s32 IsHandRevealed(s32 player);
void ClearCursorInfo(void);
void DrawCursorCardInfo(u32 location);
void DrawCursorPileInfo(u32 player, u32 zone);

void DrawCursorInfo(void) {
    u16 place = GetCursorPlace();
    u8 zone = PLACE_ZONE(place);
    u32 player = PLACE_PLAYER(place);
    u8 location = GetCardAtPlace(place);

    if (DuelFieldState.info_kept) DuelFieldState.flags |= FIELD_INFO_LOADED;
    if (DuelFieldState.flags & FIELD_INFO_FIXED) {
        location = DuelFieldState.info_card;
        player = 0;
        zone = 0;
    }
    if (DuelFieldState.flags & (FIELD_INFO_HIDDEN | FIELD_TEXT_SLIDING)) {
        if (DuelFieldState.flags & FIELD_TEXT_SLIDING) ClearCursorInfo();
        return;
    }
    switch (zone) {
        case ZONE_HAND:
            if (location == LOCATION_NONE) ClearCursorInfo();
            else if (player == 0 || player == 1 && IsHandRevealed(1)) DrawCursorCardInfo(location);
            else ClearCursorInfo();
            break;
        case ZONE_FUSION_DECK:
        case ZONE_DECK:
        case ZONE_GRAVEYARD:
        case ZONE_REMOVED:
            DrawCursorPileInfo(player, zone);
            break;
        case ZONE_MONSTER:
        case ZONE_SPELL_TRAP:
        case ZONE_FIELD:
            if (location == LOCATION_NONE) ClearCursorInfo();
            else if (player == 0 || player == 1 && LOCATION_CARD(location).face_up)
                DrawCursorCardInfo(location);
            else ClearCursorInfo();
            break;
    }
}
