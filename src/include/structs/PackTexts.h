#ifndef PACK_TEXTS_H
#define PACK_TEXTS_H

/* where the texts of a booster pack start in shop_strings */
struct PackTexts
{
    u32 name;
    u32 dorothys_line;
    u32 sadies_line;
};
ASSERT_SIZE(PackTexts, 0xC);

extern const struct PackTexts shop_string_offsets[]; /* by enum Pack */
extern const char shop_strings[];

#endif
