# Лабораторные работы по алгоритмам

Учебные лабораторные работы по структурам данных, сортировкам и алгоритмам на графах. В каждом разделе есть постановка задачи, краткое объяснение метода, исходный код и пример запуска.

The repository contains laboratory assignments on data structures, sorting and graph algorithms. Each section includes the task, a short explanation, source code and a usage example.

## Содержание / Contents

| Раздел | Что внутри |
| --- | --- |
| [01 — Сортировки](labs/01-sorting/README.md) | Пузырьковая, вставками, слиянием, быстрая и Шелла; единый бенчмарк |
| [02 — Структуры данных](labs/02-data-structures/README.md) | Стек, кольцевая очередь, связный список, Иосиф Флавий, бинарное дерево поиска |
| [03 — Обходы графа](labs/03-graph-traversal/README.md) | BFS, DFS, компоненты связности; MATLAB и C++17 |
| [04 — Взвешенные графы](labs/04-weighted-graphs/README.md) | Беллман–Форд (в отчётах — Беллман–Мур), Прим, Краскал, максимальный и минимально-стоимостный поток |
| [05 — Числа Фибоначчи](labs/05-fibonacci/README.md) | Итеративное вычисление n-го числа Фибоначчи |
| [06 — Магический квадрат](labs/06-magic-square/README.md) | Построение нормального магического квадрата |
| [07 — Разбиение вектора](labs/07-vector-partition/README.md) | Разделение чисел на две группы с близкими суммами |

## Как запускать

Требуется MATLAB или GNU Octave. Перейдите в каталог нужной лабораторной, добавьте его подпапку `matlab` в путь и запустите `run_demo` (если он есть):

```matlab
cd('labs/01-sorting/matlab');
run_demo
```

Отдельные функции можно вызывать напрямую. Примеры формата входных данных и ожидаемого результата находятся в README каждого раздела. Для C++:

```bash
g++ -std=c++17 -O2 labs/03-graph-traversal/cpp/connected_components.cpp -o connected_components
printf '6 4\n1 2\n2 3\n4 5\n5 6\n' | ./connected_components
```

## Среда запуска

Примеры написаны для MATLAB и GNU Octave. Перейдите в каталог нужной лабораторной, добавьте папку `matlab` в путь и запустите указанный в README пример.

## Лицензия

Код распространяется по [MIT License](LICENSE).
