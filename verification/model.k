import std;
import scene_gltf from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let vers: i64[3] = [1, 2, 3];
    let jbs:  i64[2] = [6, 8];
    for vi in 0..3 {
        for ji in 0..2 {
            for bad_c in 0..2 {
                let v = vers[vi];
                let jb = jbs[ji];
                let buf = scene_gltf::build_glb_fixture(true, v, jb, bad_c == 1);
                let res = scene_gltf::load_asset(buf[..]);
                let exp = (v == 2) && (jb % 4 == 0) && (bad_c == 0);
                let post = if exp {
                    res.rc == 0 && res.version == 2 && res.json_chunk_bytes == jb
                } else {
                    res.rc > 0 && res.json_chunk_bytes == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
