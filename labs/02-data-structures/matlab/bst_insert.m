function [tree, node] = bst_insert(tree, key)
% BST_INSERT Insert KEY; equal keys are placed in the right subtree.
node = numel(tree.key) + 1;
tree.key(node) = key;
tree.left(node) = 0;
tree.right(node) = 0;
tree.parent(node) = 0;
if tree.root == 0
    tree.root = node;
    return;
end
current = tree.root;
while true
    if key < tree.key(current)
        if tree.left(current) == 0
            tree.left(current) = node;
            tree.parent(node) = current;
            return;
        end
        current = tree.left(current);
    else
        if tree.right(current) == 0
            tree.right(current) = node;
            tree.parent(node) = current;
            return;
        end
        current = tree.right(current);
    end
end
end

