#ifndef FIELD_VIEW_H
#define FIELD_VIEW_H

enum FieldViewPart
{
    FIELD_VIEW_LOWER = 1,
    FIELD_VIEW_MIDDLE = 2,
    FIELD_VIEW_UPPER = 3,
} __attribute__((packed));

/* the part of the third field layout on the screen, which scrolls from one to another (ScrollFieldView) */
struct FieldView
{
    u16 step;
    u16 scroll; /* 0, 48 or 80 */
    u16 frames; /* left */
    enum FieldViewPart view;
    u8 unused_7;
    u16 left; /* to scroll, negative up */
    u8 moving:1;
    u8 far:1; /* from one end to the other */
    u8 unused_A_2:6;
    u8 unused_B;
};

extern struct FieldView FieldView;

#endif
