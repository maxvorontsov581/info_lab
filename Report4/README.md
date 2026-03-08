# Лабораторная работа №4. Docker

## Шаг 1. Сборка образа
```bash
docker build -t aafire .
```

## Шаг 2. Запуск aafire в контейнере
```bash
docker run -it aafire aafire
```
![aafire](screenshots/aafire.png)

## Шаг 3. Запуск двух контейнеров
```bash
docker run -d --name container1 aafire sleep infinity
docker run -d --name container2 aafire sleep infinity
```

## Шаг 4. Создание сети и подключение контейнеров
```bash
docker network create myNetwork
docker network connect myNetwork container1
docker network connect myNetwork container2
docker network inspect myNetwork
```

## Шаг 5. Проверка связи между контейнерами
```bash
docker exec container1 ping -c 4 172.18.0.3
```
![ping](screenshots/ping.png)
