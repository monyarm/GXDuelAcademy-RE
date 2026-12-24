#include "global.h"

struct Point
{
    s16 x, y;
};

/* moves a group of points so that the first is at a position (y << 16 | x) */
void MoveSprites(struct Point **points, u32 count, u32 position) {
    s32 x = points[0]->x, y = points[0]->y;
    u32 i;

    for (i = 0; i < count; i++) {
        struct Point *point = *points;

        point->x = position + (point->x - x);
        point->y = (position >> 16) + ((*points++)->y - y);
    }
}
