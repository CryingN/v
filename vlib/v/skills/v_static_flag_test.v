import os
import v.cmdexec

// Keep the -static example in v-workflow/references/FLAGS.md accurate.
fn test_v_static_skill_claims() {
	doc_path := os.join_path(@VEXEROOT, 'vlib', 'v', 'skills', 'v-workflow', 'references',
		'FLAGS.md')
	doc := os.read_file(doc_path) or { return }
	assert doc.contains('v -static -prod build.c.v')

	root := os.join_path(os.vtmp_dir(), 'skill_v_static_${os.getpid()}')
	os.mkdir_all(root)!
	defer {
		os.rmdir_all(root) or {}
	}
	source := os.join_path(root, 'main.v')
	os.write_file(source, "fn main() { println('static') }\n")!
	result := cmdexec.run(@VEXE, ['-static', '-check', source])
	assert result.exit_code == 0, result.output
}
