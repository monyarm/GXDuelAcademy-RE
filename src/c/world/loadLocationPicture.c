#include "global.h"
#include "structs/TextState.h"
#include "structs/MapLocationPicture.h"
#include "structs/SaveData.h"
#include "structs/ScreenWork.h"

struct LocationThumb
{
    u32 size;
    u8 tiles[4]; /* of `size` bytes */
};
extern const struct LocationThumb *const *const location_thumb_root[];
void LoadDataInWordChuncks(void *dst, const void *src, u32 size);

/* loads the picture of a location at this time of day, in colors 128.., and puts it right of the screen */
void LoadLocationPicture(s32 location) {
    struct MapLocationPicture *picture = &MapLocationPicture;
    u16 first_color = 0x8080; /* of two pixels */
    u16 *tiles = (u16 *)&ScreenWork;
    u32 i;

    LoadDataInWordChuncks(tiles, location_thumb_root[SaveData.period][location]->tiles,
                          location_thumb_root[SaveData.period][location]->size);
    for (i = 0; i < 0xC00; i++) *tiles++ += first_color;
    picture->location = location;
    picture->step = 0;
    picture->x = 240;
    picture->sprites[0]->x = picture->x;
    picture->sprites[1]->x = picture->x + 64;
}
