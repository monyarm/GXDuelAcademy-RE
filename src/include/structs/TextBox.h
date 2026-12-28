#ifndef TEXT_BOX_H
#define TEXT_BOX_H

enum TextBoxStep
{
    TEXT_BOX_START,
    TEXT_BOX_SLIDE_IN,
    TEXT_BOX_SHOWN,
    TEXT_BOX_SLIDE_OUT,
    TEXT_BOX_DONE,
    TEXT_BOX_STEP_TWO_BYTES = 0xFFF, /* no value: gives the packed enum its size */
} __attribute__((packed));

/* a framed box with a text in it, on a BG or made of sprites (SysState.text_box; 0x08003CFC..0x08004968) */
struct TextBox
{
    u16 priority;
    u16 tile:14;
    u16 bg:2;
    u16 palette;
    u16 screen_offset; /* where it starts in the BG's screen map, in entries */
    u16 style;
    u16 max_width; /* sizes in tiles */
    u16 max_height;
    u16 width;
    u16 height;
    u8 unused_12[2];
    u32 flags; /* enum TextBoxFlag */
    void *canvas;
    enum TextBoxStep step;
    u16 timer;
    s16 x; /* of its center */
    s16 y;
    u8 closing:1;
    u8 unused_24_1:7;
    u8 unused_25;
    u16 offset; /* added to y (low byte) and x (high byte), both signed */
};
ASSERT_SIZE(TextBox, 0x28);

enum TextBoxFlag
{
    TEXT_BOX_ON_BG = 1,
    TEXT_BOX_LARGE_FONT = 2,
    TEXT_BOX_WAIT = 4, /* stays until told to close, not until A is pressed or R held */
};

/* the frame's tiles and palette; one entry */
struct TextBoxStyle
{
    const void *tiles;
    const void *palette;
};

#endif
