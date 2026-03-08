# Лабораторная работа №5. Git Advanced

## Репозиторий
https://github.com/maxvorontsov581/git-practice

## Шаг 1. Создание файла и первый коммит

    git add example.txt && git commit -m "File added example.txt" && git push origin main

## Шаг 2. Создание ветки feature-branch

    git checkout -b feature-branch
    git add example.txt && git commit -m "Added chapter 3"
    git checkout main && git merge feature-branch && git push origin main

## Шаг 3. Ветка feature-login и конфликт

    git checkout -b feature-login
    git commit -m "Добавлена глава 3: Вход в систему"
    git checkout main
    git commit -m "Изменено название книги и введение"
    git checkout feature-login
    git commit -m "Добавлен раздел о магии конфликтов"
    git checkout main && git merge feature-login
    git commit -m "Resolved conflict in chapter 2"

## Шаг 4. Git Hook

    cp check_format.sh .git/hooks/pre-commit && chmod +x .git/hooks/pre-commit
    echo "test without header" > test.txt && git add test.txt && git commit -m "Тест хука"

Хук заблокировал коммит так как файл не начинался с #.

## Шаг 5. Git Flow

    git flow init
    git flow feature start task-management
    git commit -m "Добавлен функционал управления задачами"
    git flow feature finish task-management
    git flow release start v1.0.0
    git commit -m "Обновлена версия для релиза v1.0.0"
    git flow release finish v1.0.0
    git flow hotfix start hotfix-1.0.1
    git commit -m "Исправлена критическая ошибка"
    git flow hotfix finish hotfix-1.0.1
    git push origin develop && git push origin main
