class Solution {
public:
    unordered_map<Node*, Node*> oldToNew;

    Node* cloneGraph(Node* node) {
        if (!node) return nullptr;

        if (oldToNew.find(node) != oldToNew.end()) {
            return oldToNew[node];
        }

        Node* copy = new Node(node->val);
        oldToNew[node] = copy;

        for (Node* neighbor : node->neighbors) {
            copy->neighbors.push_back(cloneGraph(neighbor));
        }

        return copy;
    }
};
