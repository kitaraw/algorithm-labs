function tree = bst_create()
% BST_CREATE Create an empty binary search tree represented by node indexes.
tree.key = zeros(1, 0);
tree.left = zeros(1, 0);
tree.right = zeros(1, 0);
tree.parent = zeros(1, 0);
tree.root = 0;
end

