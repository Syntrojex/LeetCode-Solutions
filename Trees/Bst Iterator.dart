class TreeNode {
  int val;
  TreeNode? left;
  TreeNode? right;
  TreeNode([this.val = 0, this.left, this.right]);
}

class BSTIterator {
  final List<TreeNode> _stack = [];
  final List<int> _visited = [];
  int _pointer = -1;
  TreeNode? _curr;

  BSTIterator(TreeNode? root) {
    _curr = root;
  }

  bool hasNext() {
    // Ya to hum peechay aaye hain (visited mein aage elements hain) ya tree mein nodes baqi hain
    return _pointer + 1 < _visited.length || _curr != null || _stack.isNotEmpty;
  }

  int next() {
    _pointer++;

    // Agar yeh node pehle kabhi visit nahi hua to stack se agla in-order element nikalein
    if (_pointer == _visited.length) {
      while (_curr != null) {
        _stack.add(_curr!);
        _curr = _curr!.left;
      }

      TreeNode node = _stack.removeLast();
      _visited.add(node.val);
      _curr = node.right;
    }

    return _visited[_pointer];
  }

  bool hasPrev() {
    return _pointer > 0;
  }

  int prev() {
    _pointer--;
    return _visited[_pointer];
  }
}

void main() {
  // Example Tree: [7, 3, 15, null, null, 9, 20]
  TreeNode root = TreeNode(
    7,
    TreeNode(3),
    TreeNode(15, TreeNode(9), TreeNode(20)),
  );

  BSTIterator iterator = BSTIterator(root);
  print(iterator.next());    // 3
  print(iterator.next());    // 7
  print(iterator.prev());    // 3
  print(iterator.next());    // 7
  print(iterator.hasNext()); // true
  print(iterator.next());    // 9
  print(iterator.next());    // 15
  print(iterator.next());    // 20
  print(iterator.hasNext()); // false
  print(iterator.hasPrev()); // true
  print(iterator.prev());    // 15
}
