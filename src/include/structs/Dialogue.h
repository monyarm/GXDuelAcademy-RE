#ifndef DIALOGUE_H
#define DIALOGUE_H

/* Dialogue.flags */
enum DialogueFlag
{
    DIALOGUE_IN_USE = 1,
    DIALOGUE_WINDOW = 3 << 1, /* enum DialogueWindow */
    DIALOGUE_SLOW = 8,        /* the window takes 10 frames to open and to close */
};

enum DialogueWindow
{
    DIALOGUE_WINDOW_NONE = 0,
    DIALOGUE_WINDOW_AT_ONCE = 1,
    DIALOGUE_WINDOW_GROWS = 2, /* from the middle */
};
#define WINDOW_FLAG(window) ((window) << 1)

/* what DrawDialogueBoxRect draws, in tiles */
#define DIALOGUE_RECT(x, y, width, height) (((x) | (y) << 8) | ((width) | (height) << 8) << 16)

/* in dialogue_steps. A step that goes on with another one than the next sets the one before that. */
enum DialogueStep
{
    DIALOGUE_STEP_SIGNED = -1, /* never set: makes the field signed */
    DIALOGUE_STEP_OPEN = 0,
    DIALOGUE_STEP_FORMAT = 1,
    DIALOGUE_STEP_SHOW_LETTERS = 2,
    DIALOGUE_STEP_FORMAT_CODES = 3,
    DIALOGUE_STEP_NEW_LINE = 4,
    DIALOGUE_STEP_WAIT_FOR_KEY = 5,
    DIALOGUE_STEP_NEW_PAGE = 6,
    DIALOGUE_STEP_RUN_FUNCTION = 7,
    DIALOGUE_STEP_CLOSE = 8,
    DIALOGUE_STEP_FINISH = 9,
};
typedef enum DialogueStep DialogueStep16 __attribute__((mode(HI)));
/* for Dialogue.step: goes on with `step` when the running step is done */
#define DIALOGUE_STEP_BEFORE(step) ((step) - 1)

enum DialogueBoxPart
{
    DIALOGUE_BOX_CLEAR = 0,   /* takes the window away */
    DIALOGUE_BOX_NOTHING = 1, /* nothing passes it */
    DIALOGUE_BOX_FRAME = 2,
};

/* a text box and the text it shows (SysState.dialogue) */
struct Dialogue
{
    enum DialogueFlag flags;
    s32 result; /* DialogUpdateAndCheckBusy returns it at the end */
    u8 bg;
    u8 palette;
    u16 first_tile;  /* of the letters */
    u16 window_tile; /* of the box and the arrow in its corner */
    u16 text_id;
    u16 position; /* in tiles: x in the low byte, y in the high one */
    u16 size;
    DialogueStep16 step; /* goes on to the next one when the step is done */
    u16 substep;
    s16 countdown; /* the step's own: frames or 1/256 tiles to go, the arrow's frame */
    u8 unused_1A[2];
    u32 format_stack[8]; /* where the text goes on after a name inserted in it */
    u16 format_stack_depth;
    u8 unused_3E[2];
    const void *text;
    char formatted_text[0x100]; /* the text FormatTextProcessor draws, after its format codes */
    u16 text_color;             /* 1 to 4 (#C) */
    u16 line_length;            /* of the line being shown, in letters */
    u16 line;                   /* its place in the ring of lines drawn */
    u16 row;                    /* where it goes in the box */
    u16 column;                 /* of the next letter */
    u8 unused_14E[2];
    u32 speed; /* TEXT_SPEED */
    s32 (*functions[10])(u16);
    u16 function_args[10];
    u16 function; /* the entry of functions to run, from 1; 0 for none */
    u16 function_arg;
    void *canvas; /* the letters are drawn on */
    u8 step_started:1;
    u8 new_page:1;  /* after the key: the shown lines scroll away */
    u8 text_over:1; /* the box closes next */
    u8 talking:1;
    u8 ends_at_once:1; /* without waiting for a key at the end */
    u8 resets_color:1; /* to 1 where the inserted name ends */
    u8 unused_198_6:2;
    u8 unused_199[3];
};
ASSERT_SIZE(Dialogue, 0x19C);

/* Dialogue.speed: the pixels a frame shows, and those already due from the frames before */
#define TEXT_SPEED(pixels, due)  ((pixels) | (due) << 16)
#define TEXT_SPEED_PIXELS(speed) ((u16)(speed))
#define TEXT_SPEED_DUE(speed)    ((speed) >> 16)

/* Dialogue.countdown while the box scrolls: rows to go, and the pixels scrolled of the next one */
#define SCROLL_LEFT(rows, pixels)   HALFWORD(pixels, rows)
#define SCROLL_ROWS_LEFT(countdown) ((u16)(countdown) >> 8)
#define SCROLL_PIXELS(countdown)    LOW_BYTE(countdown)

/* bg and palette are read as one halfword */
#define DIALOGUE_PALETTE(dialogue) (*(u16 *)&(dialogue)->bg >> 8)

/* the picture of the window, for InitDialogue */
extern const u32 *const dialogue_window_tiles; /* after their size in bytes */
extern const u16 *const dialogue_window_palette;

void DrawDialogueBoxRect(u32 rect, u32 part, u16 filled);
void InitDialogue(struct Dialogue *dialogue, void *canvas, u32 bg, u32 first_tile, u32 window_tile,
                  u32 palette);

#endif
