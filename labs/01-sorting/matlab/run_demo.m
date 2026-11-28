function run_demo()
% RUN_DEMO Run correctness checks and draw a small timing chart.
sample = [7 2 9 2 -1 4];
assert(isequal(bubble_sort(sample), sort(sample)));
assert(isequal(insertion_sort(sample), sort(sample)));
assert(isequal(merge_sort(sample), sort(sample)));
assert(isequal(quick_sort(sample), sort(sample)));
assert(isequal(shell_sort(sample), sort(sample)));
[sizes, timings] = benchmark_sorting();
plot(sizes, timings, 'LineWidth', 1.2);
grid on;
xlabel('Размер массива, n'); ylabel('Время, с');
legend({'Пузырьком','Вставками','Слиянием','Быстрая','Шелла'}, 'Location', 'northwest');
title('Сравнение алгоритмов сортировки');
end

