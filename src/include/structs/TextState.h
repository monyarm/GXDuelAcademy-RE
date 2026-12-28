#ifndef TEXT_STATE_H
#define TEXT_STATE_H

/* the canvas text is drawn on, one byte per pixel, before it is copied to VRAM as tiles; widths and
   heights are in pixels unless noted. */
struct TextState
{
    u8 *pixels;
    const u8 *glyphs; /* of the font in use: font_desc_glyphs[ascii][large] */
    u16 ascii:1;      /* the font with half-width letters; set for the English and European ROMs */
    u16 large:1;      /* characters 6 (full width: 12) pixels wide, not 5 (10) */
    u16 width:8;
    u16 height:8 __attribute__((packed));
    u16 wrap_width:10 __attribute__((packed));
    u16 wrap_height:10 __attribute__((packed));
    u16 right:10 __attribute__((packed)); /* how far the last text reached */
    u16 bottom:10;
    u8 line_gap:5;
    u8 tiles_8bpp:1; /* copied to VRAM as 256-color tiles */
    u8 wrap:1;       /* break lines at wrap_width */
    u8 clip:1;       /* stop at wrap_height */
    u8 copying:1;    /* the canvas is being copied to tiles, a row of tiles at a time */
    u8 unused_10_3:5;
    u8 unused_11[3];
    u16 *copy_row_out; /* where the row of tiles in work starts */
    u16 *copy_out;
    u8 *copy_in;
    u16 copy_background;
    u16 copy_stride; /* tiles from a row to the next at the target */
    u16 copy_row;
    u16 copy_column;
    u16 copy_halfword; /* 0..15, in the tile */
    u16 copy_tile;
    u8 pixels_4bpp:1; /* the canvas holds 4-bit tiles, in the first half of each 64 bytes */
    u8 unused_2C_1:7;
    u8 unused_2D[2];
    u8 unused_2F;
    u8 unk_30;
    u8 unk_31_0:1;
    u8 unk_31_1:7;
    u8 unk_32[4];
    u8 unk_36;
    u8 unk_37[1];
    u8 unk_38;
    u8 unk_39[3];
    u8 unk_3C;
    u8 unk_3D[0xEC3];
    u32 unk_F00;
    u8 unk_F04[5];
    u8 unk_F09_0:4;
    u8 unk_F09_4:2;
    u8 unk_F09_6:2;
    u8 unk_F0A[0x3126];
    u16 unk_4030;
    u8 unused_4032[2];
};
ASSERT_SIZE(TextState, 0x4034);

extern struct TextState TextState;

/* the glyph sheets of the fonts, [ascii][large] (font.S) */
extern const u8 *const font_desc_glyphs[2][2];

/* after a change of `ascii` or `large` */
#define SELECT_FONT_GLYPHS() (TextState.glyphs = font_desc_glyphs[TextState.ascii][TextState.large])

#endif
