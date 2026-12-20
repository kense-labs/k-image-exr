import std;
import image_exr from "..";

fn main() {
    var hdr = image_exr::ExrHeader { magic_ok: true, version: 2, x_min: 0, y_min: 0, x_max: 0, y_max: 0, compression: 3, channel_count: 4, pixel_type: 1 };
    let r = image_exr::read_channels(hdr);
    assert(r.ok && r.rc == 0 && r.width == 1 && r.height == 1 && r.bytes_per_pixel == 8 && r.scanline_bytes == 8);

    var bad = image_exr::ExrHeader { magic_ok: true, version: 2, x_min: 10, y_min: 0, x_max: 5, y_max: 10, compression: 0, channel_count: 3, pixel_type: 2 };
    let e = image_exr::read_channels(bad);
    assert(!e.ok && e.rc == 2);
    assert(image_exr::exr_diagnostic(e.rc) == "invalid_data_window");

    var flt = image_exr::ExrHeader { magic_ok: true, version: 2, x_min: 0, y_min: 0, x_max: 15, y_max: 7, compression: 2, channel_count: 3, pixel_type: 2 };
    let r2 = image_exr::read_channels(flt);
    assert(r2.ok && r2.width == 16 && r2.height == 8 && r2.scanline_bytes == 192);
    assert(image_exr::exr_diagnostic(0) == "ok");
    assert(image_exr::exr_diagnostic(1) == "invalid_exr_magic_or_version");
    assert(image_exr::exr_diagnostic(2) == "invalid_data_window");
    assert(image_exr::exr_diagnostic(3) == "unsupported_compression_or_channels");
    assert(image_exr::exr_diagnostic(99) == "unknown_error");
    var cov_s_1 = image_exr::ExrHeader { magic_ok: false, version: 2, x_min: 0, y_min: 0, x_max: 0, y_max: 0, compression: 3, channel_count: 4, pixel_type: 1 };
    let cov_r_1 = image_exr::read_channels(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_s_2 = image_exr::ExrHeader { magic_ok: true, version: 2, x_min: 0, y_min: 0, x_max: 0, y_max: 0, compression: 3, channel_count: 0, pixel_type: 1 };
    let cov_r_2 = image_exr::read_channels(cov_s_2);
    assert(!cov_r_2.ok && cov_r_2.rc == 3);
    var cov_big = image_exr::ExrHeader { magic_ok: true, version: 2, x_min: 0, y_min: 0, x_max: 20000, y_max: 1, compression: 0, channel_count: 3, pixel_type: 1 };
    let cov_e2 = image_exr::read_channels(cov_big);
    assert(!cov_e2.ok && cov_e2.rc == 2);
    var cov_pt = image_exr::ExrHeader { magic_ok: true, version: 2, x_min: 0, y_min: 0, x_max: 1, y_max: 1, compression: 0, channel_count: 3, pixel_type: 9 };
    let cov_e3 = image_exr::read_channels(cov_pt);
    assert(!cov_e3.ok && cov_e3.rc == 3);
    print("E2E OK");
}
