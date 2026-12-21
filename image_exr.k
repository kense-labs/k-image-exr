namespace image_exr;

import std;
import .internal.image_exr_core;

struct ExrHeader {
    magic_ok:      bool = true,
    version:       i64  = 2,
    x_min:         i64  = 0,
    y_min:         i64  = 0,
    x_max:         i64  = 15,
    y_max:         i64  = 15,
    compression:   i64  = 0,
    channel_count: i64  = 4,
    pixel_type:    i64  = 1,
}

struct ExrChannels {
    ok:              bool = false,
    rc:              i64  = 0,
    width:           i64  = 0,
    height:          i64  = 0,
    bytes_per_pixel: i64  = 0,
    scanline_bytes:  i64  = 0,
}

inline fn exr_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_exr_magic_or_version"; }
    if rc == 2 { return "invalid_data_window"; }
    if rc == 3 { return "unsupported_compression_or_channels"; }
    return "unknown_error";
}

inline fn read_channels(req: ExrHeader&) -> ExrChannels {
    if !req.magic_ok || req.version != 2 {
        return ExrChannels { ok: false, rc: 1, .. };
    }
    if req.x_max < req.x_min || req.y_max < req.y_min {
        return ExrChannels { ok: false, rc: 2, .. };
    }
    let w = req.x_max - req.x_min + 1;
    let h = req.y_max - req.y_min + 1;
    if w > 16384 || h > 16384 {
        return ExrChannels { ok: false, rc: 2, .. };
    }
    let bpc = image_exr_core::pixel_type_bytes(req.pixel_type);
    if !image_exr_core::valid_compression(req.compression) || bpc == 0 || req.channel_count <= 0 || req.channel_count > 16 {
        return ExrChannels { ok: false, rc: 3, .. };
    }
    let bpp = req.channel_count * bpc;
    return ExrChannels {
        ok:              true,
        rc:              0,
        width:           w,
        height:          h,
        bytes_per_pixel: bpp,
        scanline_bytes:  w * bpp,
    };
}
