#ifndef FIELD_POSITION_H
#define FIELD_POSITION_H

/* a point of the duel field on the screen */
struct FieldPosition
{
    u32 x;
    u32 y;
};
/* the places of the zones in the ways to look at the field: by player and zone ([2][15], as field_zone_cells), or by
   row and column of the grid ([4][9]) */
extern const struct FieldPosition field_positions_0[2][15];
extern const struct FieldPosition field_positions_1[2][15];
extern const struct FieldPosition field_positions_2[4][9];
extern const struct FieldPosition field_positions_3[2][15];
extern const struct FieldPosition field_positions_4[2][15];
extern const struct FieldPosition field_positions_5[4][9];
extern const struct FieldPosition field_positions_6[4][9];
extern const struct FieldPosition field_positions_7[2][15];
extern const struct FieldPosition field_positions_8[2][15];
extern const struct FieldPosition field_positions_9[4][9];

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
        return POSITION(x, y);                      \
    }

#endif
