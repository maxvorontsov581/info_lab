# Лабораторная работа №3. Виртуализация

## Инструменты
- Multipass (использован вместо VirtualBox — Apple M1 не поддерживает VirtualBox)
- Ubuntu 24.04 LTS

## Машины
| Машина | IP |
|--------|-----|
| A | 192.168.64.2 |
| B | 192.168.64.3 |
| C | 192.168.64.4 |

## Шаг 1. Запуск машин
```bash
multipass launch --name A && multipass launch --name B && multipass launch --name C
multipass list
```
![Запуск машин](screenshots/multipass_list.png)

## Шаг 2. Проверка интернета на машине А
```bash
multipass exec A -- ping -c 4 google.com
```
![Интернет на машине А](screenshots/internet_a.png)

## Шаг 3. Доступ из А в Б
```bash
multipass exec A -- ping -c 4 192.168.64.3
```
![А→Б](screenshots/a_to_b.png)

## Шаг 4. Доступ из А в В
```bash
multipass exec A -- ping -c 4 192.168.64.4
```
![А→В](screenshots/a_to_c.png)

## Шаг 5. Запрет доступа из Б в В
```bash
multipass exec C -- sudo iptables -A INPUT -s 192.168.64.3 -j DROP
multipass exec B -- ping -c 4 192.168.64.4
```
![Б→В заблокирован](screenshots/b_to_c_blocked.png)
