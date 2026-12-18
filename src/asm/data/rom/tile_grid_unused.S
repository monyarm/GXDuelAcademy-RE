.thumb
tile_grid_unused:   @ 15 x 16 u16: 0x40 * (row + 1) + 2 * col; nothing references it
    .set tile_grid_row, 1
    .rept 15
    .set tile_grid_col, 0
    .rept 16
    .hword 0x40 * tile_grid_row + 2 * tile_grid_col
    .set tile_grid_col, tile_grid_col + 1
    .endr
    .set tile_grid_row, tile_grid_row + 1
    .endr
