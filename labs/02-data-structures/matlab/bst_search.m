function node = bst_search(tree, key)
% BST_SEARCH Return the node index for KEY, or zero if absent.
node = tree.root;
while node ~= 0
    if key == tree.key(node)
        return;
    elseif key < tree.key(node)
        node = tree.left(node);
    else
        node = tree.right(node);
    end
end
end

