#ifndef LAYER_MANAGER_H
#define LAYER_MANAGER_H

#include "characters.h"

#include "structs/ObjAnime.h"

/* the animations of a layer's eyes and mouth */
enum LayerAnim
{
    ANIM_EYES_OPEN = 1,
    ANIM_EYES_BLINK = 2,
    ANIM_MOUTH_TALKING = 6,
    ANIM_MOUTH_CLOSED = 7,
};
typedef enum LayerAnim LayerAnim16 __attribute__((mode(HI)));

struct Layer
{
    Character16 character;
    enum Expression expression;
    u16 set; /* 1: the alternate body and faces */
    u16 x;
    u16 y;
    u16 blink_timer; /* frames until the next blink */
    LayerAnim16 blink_anim;
    LayerAnim16 anim;
    struct ObjAnime body;
    struct ObjAnime eyes;
    struct ObjAnime mouth;
    u8 unused_4C[0x58];
    u16 first_tile; /* of its OBJ tiles and colors */
    u16 first_color;
    u16 priority; /* of its OBJs */
    u8 in_use:1;
    u8 visible:1;
    u8 blinking:1;
    u8 unused_AA_3:5;
    u8 unused_AB[1];
};

/* where a character stands in the room, and its way there */
struct NpcSlide
{
    s16 x;
    s16 y;
    s16 from_x;
    s16 from_y;
    s16 to_x;
    s16 to_y;
    s16 frames_left;
    s16 frames;
    u32 speaking:1; /* moves the mouth */
    u32 moving:1;
    u32 was_visible:1; /* before another screen (LeaveRoomForScreen) */
    u32 unused_10_3:29;
};

/* tiles and a palette that a layer waits to have copied into VRAM; NULL for none */
struct LayerUpload
{
    u16 size; /* of the tiles */
    u8 unused_2[2];
    const void *tiles;
    const void *palette;
    void *tiles_dst;
    void *palette_dst;
};

/* LayerManager.flags */
enum LayersFlag
{
    LAYERS_NOT_DRAWN = 1,
    LAYERS_TALK_ONCE = 2, /* ANIM_MOUTH_TALKING does not start again when it ends */
};
typedef enum LayersFlag LayersFlag16 __attribute__((mode(HI)));

/* what SysState.layers points at (InitLayers sets it up) */
struct LayerManager
{
    u8 unused_0[4];
    u16 count; /* 1 or 2 */
    LayersFlag16 flags;
    u16 load_step; /* of LoadLayer: body, face, animations */
    u16 anim_speed; /* sixteenths of an animation step a frame; the upper byte holds those left over (UpdateLayers) */
    struct Layer layers[2];
    struct LayerUpload uploads[4];
    u8 unused_1B4[4];
};
ASSERT_SIZE(LayerManager, 0x1B8);

struct RoomNpcs
{
    struct LayerManager manager;
    struct NpcSlide slides[2];
};
ASSERT_SIZE(RoomNpcs, 0x1E0);

extern struct RoomNpcs RoomNpcs;

#endif
