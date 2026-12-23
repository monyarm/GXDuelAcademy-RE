#ifndef FIELD_POSITION_H
#define FIELD_POSITION_H

/* a point of the duel field on the screen (src/data/field_positions.json) */
struct FieldPosition
{
    u32 x;
    u32 y;
};
extern const struct FieldPosition field_positions_1[2][15];
extern const struct FieldPosition field_positions_4[2][15];

/* where a player's card at (zone, index) is drawn, as SCREEN_POSITION; a hand card's place comes from `hand` */
#define DEFINE_ZONE_POSITION(name, positions, hand) \
    u32 name(s32 player, s32 zone, s32 index) {     \
        u16 x, y;                                   \
                                                    \
        if (zone == 15) {                           \
            u32 position = hand(player, index);     \
            x = position;                           \
            y = position >> 16;                     \
        } else {                                    \
            if (zone > 10) index = 0;               \
            x = positions[player][zone + index].x;  \
            y = positions[player][zone + index].y;  \
        }                                           \
        return x | y << 16;                         \
    }

#endif
