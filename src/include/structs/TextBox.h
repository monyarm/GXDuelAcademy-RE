#ifndef TEXT_BOX_H
#define TEXT_BOX_H

/* a framed box with a text in it, on a BG or made of sprites (SysState.text_box; 0x08003CFC..0x08004968) */
struct TextBox
{
    u16 priority;
    u16 tile:14; /* its first tile */
    u16 bg:2;    /* the BG it is on (TEXT_BOX_ON_BG) */
    u16 palette;
    u16 screen_offset; /* where it starts in the BG's screen map, in entries */
    u16 style;         /* index into text_box_styles */
    u16 max_width;     /* sizes in tiles */
    u16 max_height;
    u16 width;
    u16 height;
    u8 unk_12[2];
    u32 flags; /* enum TextBoxStep
{
    TEXT_BOX_START,
    TEXT_BOX_SLIDE_IN,
    TEXT_BOX_SHOWN,
    TEXT_BOX_SLIDE_OUT,
    TEXT_BOX_DONE,
};

enum TextBoxFlag */
    void *canvas;
    u16 step; /* enum TextBoxStep */
    u16 timer;
    s16 x; /* of its center */
    s16 y;
    u8 closing:1;
    u8 unk_24_1:7;
    u8 unk_25;
    u16 offset; /* added to y (low byte) and x (high byte), both signed */
}; /* size 0x28 */

enum TextBoxStep
{
    TEXT_BOX_START,
    TEXT_BOX_SLIDE_IN,
    TEXT_BOX_SHOWN,
    TEXT_BOX_SLIDE_OUT,
    TEXT_BOX_DONE,
};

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
