#include "global.h"
#include "structs/PointingHand.h"
#include "game/duel.h"
#include "game/pointing_hand.h"

u16 PlaceToCursor(u32 place);
u32 GetPlacePoint(u16 cursor);

/* a picture of the hand, whose frames follow each other */
#define LOAD_FRAME(obj_shape, offset, width, height) \
    LOAD_POINTING_HAND(obj_shape, offset + frame * (width * 32), width, height)

/* draws the hand that points at a place of the duel field, open or closed (`kind`); farther rows have smaller ones */
void DrawPointingHandLayout0(u8 kind, u8 player, u8 zone, u8 index, u16 frame) {
    u32 position;
    u16 x, y;

    switch (player) {
        case 0:
            switch (zone) {
                case ZONE_HAND:
                    switch (kind) {
                        case 0:
                            LOAD_FRAME(OBJ_32x32, 0x2400, 4, 4);
                            break;
                        case 1:
                            LOAD_FRAME(OBJ_16x32, 0x4000, 2, 4);
                            break;
                    }
                    break;
                case ZONE_SPELL_TRAP:
                case ZONE_FUSION_DECK:
                case ZONE_DECK:
                    switch (kind) {
                        case 0:
                            LOAD_FRAME(OBJ_32x16, 0x2000, 4, 2);
                            break;
                        case 1:
                            LOAD_FRAME(OBJ_16x32, 0x4000, 2, 4);
                            break;
                    }
                    break;
                case ZONE_MONSTER:
                case ZONE_FIELD:
                case ZONE_GRAVEYARD:
                case ZONE_REMOVED:
                    switch (kind) {
                        case 0:
                            LOAD_FRAME(OBJ_32x16, 0x1C00, 4, 2);
                            break;
                        case 1:
                            LOAD_FRAME(OBJ_16x32, 0x3800, 2, 4);
                            break;
                    }
                    break;
            }
            break;
        case 1:
            switch (zone) {
                case ZONE_HAND:
                    switch (kind) {
                        case 0:
                            LOAD_FRAME(OBJ_16x16, 0x1000, 2, 2);
                            break;
                        case 1:
                            LOAD_FRAME(OBJ_16x16, 0x2C00, 2, 2);
                            break;
                    }
                    break;
                case ZONE_SPELL_TRAP:
                case ZONE_FUSION_DECK:
                case ZONE_DECK:
                    switch (kind) {
                        case 0:
                            LOAD_FRAME(OBJ_32x16, 0x1400, 4, 2);
                            break;
                        case 1:
                            LOAD_FRAME(OBJ_16x16, 0x2C00, 2, 2);
                            break;
                    }
                    break;
                case ZONE_MONSTER:
                case ZONE_FIELD:
                case ZONE_GRAVEYARD:
                case ZONE_REMOVED:
                    switch (kind) {
                        case 0:
                            LOAD_FRAME(OBJ_32x16, 0x1800, 4, 2);
                            break;
                        case 1:
                            LOAD_FRAME(OBJ_16x32, 0x3000, 2, 4);
                            break;
                    }
                    break;
            }
            break;
    }
    position = GetPlacePoint(PlaceToCursor(PLACE(player & 1, PLACE_ZONE(zone), index)));
    x = position;
    y = SCREEN_Y(position);
    if (kind != 0) {
        if (zone == ZONE_HAND) {
            switch (player) {
                case 0:
                    x -= 8;
                    break;
                case 1:
                    x -= 8;
                    y -= 8;
                    break;
            }
        } else {
            switch (player) {
                case 0:
                    y -= 16;
                    break;
                case 1:
                    y -= 8;
                    break;
            }
        }
    }
    AddOamEntry(POSITION(x, y), PointingHandLayout0.shape, POINTING_HAND_TILE());
}
