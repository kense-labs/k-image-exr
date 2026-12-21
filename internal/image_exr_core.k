namespace image_exr_core;

import std;

inline fn pixel_type_bytes(ptype: i64) -> i64 {
    if ptype == 1 { return 2; }
    if ptype == 0 || ptype == 2 { return 4; }
    return 0;
}

inline fn valid_compression(comp: i64) -> bool {
    return comp >= 0 && comp <= 8;
}
