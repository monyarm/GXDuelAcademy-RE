#ifndef ISLAND_AREA_H
#define ISLAND_AREA_H

/* One of the 8 island-map areas (ROM table_17D7A7C; tools/export_island_areas.py, island_areas.json) */
struct IslandArea
{
    u16 pin_x;
    u16 pin_y;
    u32 entrance;    /* location code (locations.jsonc) */
    const u16 *menu; /* location codes in menu order */
    u16 menu_count;
    u16 unk_E;
};
ASSERT_SIZE(IslandArea, 0x10);

extern const struct IslandArea table_17D7A7C[];

#endif
