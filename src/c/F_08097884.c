#include "global.h"
#include "game/duel.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"

u16 F_08008CF4(void);
u8 GetCardAtPlace(u16 place);
s32 IsHandRevealed(s32 player);
void F_08096E18(void);
void F_08097100(u32 location);
void F_08097558(u32 player, u32 zone);

/* draws the box of the card or pile under the cursor */
void F_08097884(void) {
    u16 place = F_08008CF4();
    u8 zone = place & 127;
    u32 player = (u8)(place & 128) >> 7;
    u8 location = GetCardAtPlace(place);

    if (DuelFieldState.unk_18_0) DuelFieldState.flags |= 2;
    if (DuelFieldState.flags & 16) {
        location = DuelFieldState.unk_14;
        player = 0;
        zone = 0;
    }
    if (DuelFieldState.flags & 0x8400) {
        if (DuelFieldState.flags & 0x400) F_08096E18();
        return;
    }
    switch (zone) {
        case ZONE_HAND:
            if (location == LOCATION_NONE) F_08096E18();
            else if (player == 0 || player == 1 && IsHandRevealed(1)) F_08097100(location);
            else F_08096E18();
            break;
        case ZONE_FUSION_DECK:
        case ZONE_DECK:
        case ZONE_GRAVEYARD:
        case ZONE_REMOVED:
            F_08097558(player, zone);
            break;
        case ZONE_MONSTER:
        case ZONE_SPELL_TRAP:
        case ZONE_FIELD:
            if (location == LOCATION_NONE) F_08096E18();
            else if (player == 0 || player == 1 && LOCATION_CARD(location).face_up) F_08097100(location);
            else F_08096E18();
            break;
    }
}
