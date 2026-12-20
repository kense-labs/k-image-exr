import std;
import image_exr from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let xmaxs:  i64[3] = [-1, 0, 7];
    let comps:  i64[2] = [0, 9];
    let ptypes: i64[2] = [1, 3];
    for mi in 0..2 {
        for xi in 0..3 {
            for ci in 0..2 {
                for pi in 0..2 {
                    let xm = xmaxs[xi];
                    let comp = comps[ci];
                    let pt = ptypes[pi];
                    var hdr = image_exr::ExrHeader {
                        magic_ok:      mi == 1,
                        version:       2,
                        x_min:         0,
                        y_min:         0,
                        x_max:         xm,
                        y_max:         3,
                        compression:   comp,
                        channel_count: 4,
                        pixel_type:    pt,
                    };
                    let res = image_exr::read_channels(hdr);
                    let exp = (mi == 1) && (xm >= 0) && (comp <= 8) && (pt == 1);
                    let post = if exp {
                        res.rc == 0 && res.width == xm + 1 && res.height == 4 && res.scanline_bytes == (xm + 1) * 8
                    } else {
                        res.rc > 0 && res.scanline_bytes == 0
                    };
                    law(idx, exp, res.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
