# 05 — Практические задачи

## Задание

Собрать небольшие самостоятельные алгоритмы из дополнительных работ: найти число Фибоначчи, построить магический квадрат и разделить вектор на две группы с близкими суммами. Для каждого решения указать входные ограничения и вернуть результат из функции.

This section contains compact standalone exercises that were mixed into the original reports. They are kept separate from the core data-structure labs so that each example can be reused independently.

## Реализации

- `fibonacci_iterative.m` — линейное время и O(1) дополнительной памяти;
- `magic_square.m` — нечётный порядок, порядок 4k и порядок 4k+2;
- `balanced_partition_difference.m` — жадное разбиение по убыванию, удобное для демонстрации, но не гарантирующее глобальный оптимум для произвольных вещественных весов.

```matlab
cd('labs/05-practice-tasks/matlab');
run_demo
```

![График из работы по сравнению алгоритмов](docs/images/practice-plot.png)

