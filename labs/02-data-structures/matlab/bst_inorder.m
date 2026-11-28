function keys = bst_inorder(tree)
% BST_INORDER Return keys in nondecreasing order.
keys = inorder(tree, tree.root);
end

function keys = inorder(tree, node)
if node == 0
    keys = zeros(1, 0);
    return;
end
keys = [inorder(tree, tree.left(node)), tree.key(node), ...
        inorder(tree, tree.right(node))];
end

