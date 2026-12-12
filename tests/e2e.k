import std;
import archive_tar from "..";
import os;

fn main() {
    var b: u8[>..] = []; assert(read_file("tests/fixture.tar", b));

    var entry = archive_tar::Entry { .. }; assert(archive_tar::read_entry(b, 0, 0, entry) && entry.size == 0);
    assert(archive_tar::read_entry(b, entry.next, 11, entry) && entry.name[..] == "dir/data" && b[entry.start..entry.start + entry.size] == "hello world");
    assert(!archive_tar::read_entry(b, entry.next, 3, entry) && entry.size == 11);
    b[512] ^= 1; assert(!archive_tar::read_entry(b, 512, 11, entry));
    print("E2E OK");
}
