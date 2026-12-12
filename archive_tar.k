namespace archive_tar;

import std;

fn safe(name: const u8[:]) -> bool {
    if name.len == 0 || name[0] == '/' || contains(name, 92) || contains(name, 0) || contains(name, 58) { return false; }
    for part in split(name, '/') { if part == ".." || part == "." || part.len == 0 { return false; } }
    return !ends_with(name, "/");
}

struct Entry { name: u8[..100] = "", start: i64 = 0, size: i64 = 0, next: i64 = 0 }
fn octal(s: const u8[:]) -> i64 {
    var x = 0; var found = false; var done = false;
    for c in s { if c == 0 || c == 32 { if found { done = true; } continue; }
        if done || c < '0' || c > '7' { return -1; }
        x = x * 8 + (c as i64) - 48; found = true; }
    return if found { x } else { -1 };
}
fn tar_diagnostic(offset: i64) -> u8[>..] { return str("invalid tar header at ", offset); }
fn read_entry(data: const u8[:], offset: i64, budget: i64, out: Entry&) -> bool {
    if offset < 0 || offset % 512 != 0 || offset > data.len - 512 { return false; }
    let h = data[offset..offset + 512];
    if h[257..262] != "ustar" || h[345] != 0 || (h[156] != '0' && h[156] != 0) { return false; }
    var sum = 0; for i in 512 { sum += if i >= 148 && i < 156 { 32 } else { h[i] as i64 }; }
    if octal(h[148..156]) != sum { return false; }
    let size = octal(h[124..136]); if size < 0 || size > budget { return false; }
    let next = offset + 512 + (size + 511) / 512 * 512;
    if next > data.len { return false; }
    var n = 0; while n < 100 && h[n] != 0 { n += 1; }
    if !safe(h[..n]) { return false; }
    out = Entry { h[..n], offset + 512, size, next }; return true;
}
