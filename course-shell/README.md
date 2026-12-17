# Занятие 1: Введение в оболочку (`course-shell`) — кратко

Все 18 заданий проверены в Ubuntu (WSL 2).

---


1. **Оболочка:**
   `echo $SHELL` → `/bin/bash`.


2. **Права `ls -l`:**
   Первый символ — тип (`-` файл, `d` каталог, `l` ссылка), далее по 3 символа `rwx` для владельца, группы и остальных.


3. **Glob-шаблоны:**
   Раскрываются оболочкой до запуска команды (`*.txt` — любое имя, `file?.txt` — ровно 1 символ, `{a,b}.txt` — перебор вариантов).


4. **Кавычки:**
   `'...'` — всё буквально; `"..."` — подставляются `$VAR`, `$(...)`, `!`; `$'...'` — как `'...'`, но понимает `\n`, `\t`:

   ```bash
   echo $'$!\nsecond_line'
   ```


5. **Потоки `0/1/2`:**
   Раздельно: `cmd > out.txt 2> err.txt`.
   Вместе: `cmd > both.txt 2>&1` или `cmd &> both.txt` (порядок в `> file 2>&1` важен).


6. **Коды возврата:**
   `[ -d /tmp/mydir ] || mkdir /tmp/mydir` — создаст каталог только при ошибке проверки.


7. **Почему `cd` встроенная (`builtin`):**
   Дочерний процесс не может менять рабочий каталог родительской оболочки.


8. **Запуск без `+x` (`check.sh`):**
   Даёт `Permission denied` (`126`).


9. **Права на запуск (`chmod +x`):**
   После `chmod +x check.sh` запускается как `./check.sh /etc/hosts`.


10. **Трассировка `set -x` (`debug_demo.sh`):**
    Выводит в `stderr` каждую команду с префиксом `+` уже после подстановки переменных.


11. **Дата в имени (`backup.sh`):**

    ```bash
    cp notes.txt "notes_$(date +%Y-%m-%d).txt"
    ```


12. **Flaky-раннер (`flaky_runner.sh`):**
    Передаём команду через `"$@"`, цикл `while "$@"` крутится до первого сбоя.


13. **Топ-5 расширений в `~`:**

    ```bash
    find ~ -type f -printf '%f\n' | grep -E '.+\.[^.]+$' | sed -n 's/.*\.\([^.]*\)$/\1/p' | sort | uniq -c | sort -rn | head -n 5
    ```


14. **`find` + `xargs` с пробелами:**
    `-print0` + `xargs -0` разделяют пути нулевым байтом `\0`:

    ```bash
    find /tmp/xargs_demo -type f -name "*.sh" -print0 | xargs -0 wc -l
    ```


15. **Подсчёт лекций:**
    `curl -sL https://missing.csail.mit.edu/ | grep -cE 'href="/2026/[a-z-]+/"'` → `9`.


16. **`curl` + `jq`:**
    `curl -sL https://microsoftedge.github.io/Demos/json-dummy-data/64KB.json | jq -r '.[] | select(.version > 6) | .name'` (89 имён).


17. **Фильтрация в `awk`:**
    `printf 'a 50 x\nb 150 y\nc 200 z\n' | awk '$2 > 100 {print $3, $2, $1}'` → `y 150 b` и `z 200 c`.


18. **Разбор SSH-пайплайна и история:**
    `ssh ... journalctl` берёт логи `sshd` за прошлую загрузку → `grep` фильтрует `"Disconnected from"` → `sed` вырезает имя → `sort | uniq -c` считает повторы → `sort -nk1,1 | tail -n10` берёт топ-10 → `awk` + `paste -sd,` склеивает через запятую.

    Топ-10 команд из истории:

    ```bash
    awk '{print $1}' ~/.bash_history | sort | uniq -c | sort -rn | head -n 10
    ```
