module sqlite

import os

// A V-managed -static build must not use a system libsqlite3: it falls through
// to the bundled amalgamation instead. Raw -cflags -static keeps the old path.
fn test_static_build_selects_bundled_amalgamation() {
	source_path := os.join_path(@VEXEROOT, 'vlib', 'db', 'sqlite', 'sqlite.c.v')
	source := os.read_file(source_path) or { return }
	assert source.contains("$pkgconfig('sqlite3') && !static_link ?")
	assert source.contains('darwin && !static_link ?')
}
