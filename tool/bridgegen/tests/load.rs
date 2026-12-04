use bridgegen::load::load;
use camino::Utf8PathBuf;

#[test]
fn load_counts_match_v0_20_0() {
    let lib = std::env::var("MARMOT_LIB").expect("set MARMOT_LIB to the host build of rust/");
    let s = load(&Utf8PathBuf::from(lib)).unwrap();
    assert_eq!(s.objects.len(), 29);
    assert_eq!(s.callback_traits.len(), 2);
    assert_eq!(s.methods.len(), 470);
    assert_eq!(s.methods.iter().filter(|m| m.self_name == "Marmot").count(), 402);
    assert_eq!(s.constructors.len(), 9);
    assert_eq!(s.functions.len(), 5);
    assert_eq!(s.records.len(), 280);
    assert_eq!(s.enums.len(), 157);
}
