import std;
import scene_gltf from "..";

fn main() {
    let glb = scene_gltf::build_glb_fixture(true, 2, 8, false);
    let r = scene_gltf::load_asset(glb[..]);
    assert(r.ok && r.version == 2 && r.json_chunk_bytes == 8 && r.total_bytes == 28);

    let bad = scene_gltf::build_glb_fixture(true, 1, 8, false);
    let e = scene_gltf::load_asset(bad[..]);
    assert(!e.ok && e.rc == 2);
    assert(scene_gltf::gltf_diagnostic(e.rc) == "unsupported_gltf_version");
    print("E2E OK");
}
