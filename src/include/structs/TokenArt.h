#ifndef TOKEN_ART_H
#define TOKEN_ART_H

/* the art of a Token: 80x80 pixels, 8bpp */
struct TokenArt
{
    u16 palette[64];
    u16 pixels[80 * 80 / 2];
};
ASSERT_SIZE(TokenArt, 0x1980);

extern const struct TokenArt *const token_pointer_table[]; /* by enum Token */

#endif
