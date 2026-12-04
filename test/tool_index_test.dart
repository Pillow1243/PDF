import 'package:bargon/features/toolkit/tool_index.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('index has all 126 tools', () {
    expect(kToolIndex.length, 126);
  });

  test('numbers are 1..126 in order', () {
    for (var i = 0; i < kToolIndex.length; i++) {
      expect(kToolIndex[i].number, i + 1);
    }
  });

  test('every group A-N is present', () {
    final groups = kToolIndex.map((t) => t.group).toSet();
    expect(groups, {'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N'});
  });

  test('phases are 0..6', () {
    for (final tool in kToolIndex) {
      expect(tool.phase, inInclusiveRange(0, 6), reason: 'tool ${tool.number}');
    }
  });

  test('every entry has verb, description, inputs and outputs', () {
    for (final tool in kToolIndex) {
      expect(tool.verb.trim(), isNotEmpty, reason: 'tool ${tool.number} verb');
      expect(tool.description.trim(), isNotEmpty, reason: 'tool ${tool.number} description');
      expect(tool.inputs.trim(), isNotEmpty, reason: 'tool ${tool.number} inputs');
      expect(tool.outputs.trim(), isNotEmpty, reason: 'tool ${tool.number} outputs');
    }
  });

  test('group metadata covers A-N', () {
    expect(kToolGroups.keys, {'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N'});
  });
}
