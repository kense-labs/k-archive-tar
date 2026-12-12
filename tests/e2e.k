import std;
import archive_tar from "..";
import os;

fn main() {
    var b: u8[>..] = []; assert(read_file("tests/fixture.tar", b));

    var entry = archive_tar::Entry { .. }; assert(archive_tar::read_entry(b, 0, 0, entry) && entry.size == 0);
    assert(archive_tar::read_entry(b, entry.next, 11, entry) && entry.name[..] == "dir/data" && b[entry.start..entry.start + entry.size] == "hello world");
    assert(!archive_tar::read_entry(b, entry.next, 3, entry) && entry.size == 11);
    var members: archive_tar::Member[>..] = [];
    assert(!archive_tar::catalog(b, 14, 3, members) && members.len == 0);
    var clean = str(""); clean.append(b[..1536]); clean.append(b[2560..]);
    assert(archive_tar::catalog(clean, 11, 2, members) && members.len == 2);
    let id = archive_tar::lookup(members, "dir/data"); assert(id >= 0 && members[id].start == 1024);
    assert(!archive_tar::catalog(clean, 10, 2, members) && members.len == 2);
    b[512] ^= 1; assert(!archive_tar::read_entry(b, 512, 11, entry));
    print("E2E OK");
}
