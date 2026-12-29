#ifndef OPTION_PICKER_H
#define OPTION_PICKER_H

enum OptionPickerFlag
{
    OPTION_PICKER_ON_BG = 1,  /* else made of sprites */
    OPTION_PICKER_CANCEL = 2, /* B picks count */
    /* how it changes to another option: at once (0) or */
    OPTION_PICKER_MOSAIC = 4,
    OPTION_PICKER_CHANGE = 12, /* mask */
};
typedef enum OptionPickerFlag OptionPickerFlag16 __attribute__((mode(HI)));

enum OptionPickerStep
{
    OPTION_PICKER_IDLE,
    OPTION_PICKER_CHANGING,
    OPTION_PICKER_PICKED,
    OPTION_PICKER_CLOSED,
} __attribute__((packed));

/* a line showing one of several options between two arrows, changed with Left and Right (0x08000230..0x08000E04) */
struct OptionPicker
{
    u16 bg:2;
    u16 tile:14;
    u8 palette;
    u8 priority;
    u16 width:6; /* of the text and the icon, in tiles */
    u16 screen_offset:10;
    u8 count;
    u8 option;
    u8 x; /* of its center (sprites) */
    u8 y;
    s16 timer; /* of the change */
    OptionPickerFlag16 flags;
    u8 unused_E[2];
    const char *const *texts;
    const void *const *icons; /* four tiles before each text, or NULL */
    enum OptionPickerStep step:4;
    u16 arrow_frame:6 __attribute__((packed));
    u8 drawn:1; /* the BG's map is written */
    u8 changing:1;
    u8 moved_right:1;
    u8 unused_19_5:3;
    u8 unused_1A[2];
    void *canvas;
};
ASSERT_SIZE(OptionPicker, 0x20);

#endif
