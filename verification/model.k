import std;
import archive_tar from "..";
import os;

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    var data: u8[1024] = [0; 1024];
    data[0] = 100;
    data[1] = 105;
    data[2] = 114;
    data[3] = 47;
    data[4] = 100;
    data[5] = 97;
    data[6] = 116;
    data[7] = 97;
    data[100] = 48;
    data[101] = 48;
    data[102] = 48;
    data[103] = 48;
    data[104] = 54;
    data[105] = 52;
    data[106] = 52;
    data[108] = 48;
    data[109] = 48;
    data[110] = 48;
    data[111] = 48;
    data[112] = 48;
    data[113] = 48;
    data[114] = 48;
    data[116] = 48;
    data[117] = 48;
    data[118] = 48;
    data[119] = 48;
    data[120] = 48;
    data[121] = 48;
    data[122] = 48;
    data[124] = 48;
    data[125] = 48;
    data[126] = 48;
    data[127] = 48;
    data[128] = 48;
    data[129] = 48;
    data[130] = 48;
    data[131] = 48;
    data[132] = 48;
    data[133] = 49;
    data[134] = 51;
    data[136] = 48;
    data[137] = 48;
    data[138] = 48;
    data[139] = 48;
    data[140] = 48;
    data[141] = 48;
    data[142] = 48;
    data[143] = 48;
    data[144] = 48;
    data[145] = 48;
    data[146] = 48;
    data[148] = 48;
    data[149] = 48;
    data[150] = 55;
    data[151] = 51;
    data[152] = 53;
    data[153] = 49;
    data[155] = 32;
    data[156] = 48;
    data[257] = 117;
    data[258] = 115;
    data[259] = 116;
    data[260] = 97;
    data[261] = 114;
    data[263] = 48;
    data[264] = 48;
    data[512] = 104;
    data[513] = 101;
    data[514] = 108;
    data[515] = 108;
    data[516] = 111;
    data[517] = 32;
    data[518] = 119;
    data[519] = 111;
    data[520] = 114;
    data[521] = 108;
    data[522] = 100;
    for i in 48 { var entry = archive_tar::Entry { .. }; let n = if i < 24 { 1024 } else { 1023 };
        let ok = archive_tar::read_entry(data[..n], 0, i % 24, entry);
        law(i, i >= 11 && i < 24, ok, if ok { entry.size == 11 && entry.start == 512 && entry.next == 1024 } else { entry.next == 0 }); }
    var index = 48;
    var zeros: u8[1024] = [0; 1024];
    for mode in 6 { for budget in [10, 11, 21, 22] { for count in 3 {
        var bytes = str(""); bytes.append(data);
        if mode == 1 { bytes.append(data); }
        if mode == 2 { bytes[0] ^= 1; }
        bytes.append(zeros);
        if mode == 3 { bytes.pop(); }
        if mode == 4 { bytes[bytes.len - 1] = 1; }
        if mode == 5 { for i in 512 { bytes.pop(); } }
        var members: archive_tar::Member[>..] = [];
        members.push(archive_tar::Member { name: "keep", .. });
        let rc = archive_tar::catalog(bytes, budget, count, members);
        let want = mode == 0 && budget >= 11 && count >= 1;
        let post = if want { members.len == 1 && archive_tar::lookup(members, "dir/data") == 0 && members[0].size == 11 && members[0].start == 512 } else { members.len == 1 && members[0].name[..] == "keep" };
        law(index, want, rc, post); index += 1;
    } } }
}
