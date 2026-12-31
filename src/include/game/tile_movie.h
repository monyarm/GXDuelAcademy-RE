#ifndef GAME_TILE_MOVIE_H
#define GAME_TILE_MOVIE_H

#include "game/oam_object.h"
#include "structs/TileMovie.h"

/*
 * A movie's file: 16 halfwords nothing here reads, the number of pictures, {u16 size as in OBJ attribute 1, u16}
 * for each, then each picture as {u16 tiles, tiles}, the number of frames, and each frame as its number of pieces
 * and {u16 picture, s16 x, u16 y} for each.
 */
#define MOVIE_PICTURE_COUNT 16

static inline u16 ReadHalfword(const u16 **at) {
    u16 value = **at;

    (*at)++;
    return value;
}

/* the number of tiles of a picture, found by walking over those before it */
static inline u16 PictureTiles(const u16 *file, s32 picture) {
    u16 count, tiles;

    file += MOVIE_PICTURE_COUNT;
    count = ReadHalfword(&file);
    file += count * 2;
    do {
        tiles = ReadHalfword(&file);
        file += tiles * 16;
    } while (--picture != -1);
    return tiles;
}

/* entry i of the OAM shows `picture`; the pictures are taken to have all the same size */
#define SHOW_MOVIE_PICTURE(i, movie, picture)               \
    {                                                       \
        u16 tiles = PictureTiles(movie->file, picture);     \
                                                            \
        OAM_OBJECT(i).tile = movie->tile + picture * tiles; \
        OAM_OBJECT(i).palette = 15;                         \
        OAM_OBJECT(i).priority = 0;                         \
    }

#define SET_MOVIE_PICTURE_SIZE(i, movie, picture) \
    {                                             \
        const vu16 *sizes = movie->file;          \
                                                  \
        sizes += MOVIE_PICTURE_COUNT + 1;         \
        sizes += picture * 2;                     \
        switch (*sizes) {                         \
            case OBJ_ATTR1_SIZE(0):               \
                OAM_OBJECT(i).size = 0;           \
                break;                            \
            case OBJ_ATTR1_SIZE(1):               \
                OAM_OBJECT(i).size = 1;           \
                break;                            \
            case OBJ_ATTR1_SIZE(2):               \
                OAM_OBJECT(i).size = 2;           \
                break;                            \
            case OBJ_ATTR1_SIZE(3):               \
                OAM_OBJECT(i).size = 3;           \
                break;                            \
        }                                         \
    }

#endif
