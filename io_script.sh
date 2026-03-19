#!/bin/bash

echo "Введіть ім'я файлу:"
read filename

# stdout
echo "Перевірка файлу: $filename"

# перевірка існування файлу
if [ -f "$filename" ]; then
    echo "Файл існує"
    cat "$filename"
    exit 0
else 
    echo "Помилка: файл не існує" 1>&2
    exit 1
fi
