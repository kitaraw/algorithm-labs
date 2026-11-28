function [sizes, timings] = benchmark_sorting(sizes)
% BENCHMARK_SORTING Compare the five sorting functions on identical inputs.
if nargin < 1
    sizes = [100 300 600 1000];
end
validateattributes(sizes, {'numeric'}, {'vector', 'integer', 'positive'});
names = {'bubble', 'insertion', 'merge', 'quick', 'shell'};
sorters = {@bubble_sort, @insertion_sort, @merge_sort, @quick_sort, @shell_sort};
timings = zeros(numel(sizes), numel(sorters));
state = rng; %#ok<NASGU>
rng(42, 'twister');
for row = 1:numel(sizes)
    input = randperm(sizes(row));
    for col = 1:numel(sorters)
        tic;
        result = sorters{col}(input);
        timings(row, col) = toc;
        assert(issorted(result), '%s did not sort the input', names{col});
    end
end
end

