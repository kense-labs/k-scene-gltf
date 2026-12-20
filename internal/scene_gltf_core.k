namespace scene_gltf_core;

import std;

fn u32_le(b: const u8[:], off: i64) -> i64 {
    return (b[off] as i64) + (b[off + 1] as i64) * 256 + (b[off + 2] as i64) * 65536 + (b[off + 3] as i64) * 16777216;
}

fn push_u32_le(out: u8[>..]&, v: i64) {
    out.push((v % 256) as u8);
    out.push(((v / 256) % 256) as u8);
    out.push(((v / 65536) % 256) as u8);
    out.push(((v / 16777216) % 256) as u8);
}

fn build_glb(magic_ok: bool, version: i64, json_bytes: i64, bad_chunk_type: bool) -> u8[>..] {
    var out: u8[>..] = [];
    if magic_ok { out.append("glTF"); } else { out.append("XXXX"); }
    push_u32_le(out, version);
    push_u32_le(out, 20 + json_bytes);
    push_u32_le(out, json_bytes);
    if bad_chunk_type { out.append("BIN "); } else { out.append("JSON"); }
    for _ in 0..json_bytes {
        out.push(32);
    }
    return out;
}
