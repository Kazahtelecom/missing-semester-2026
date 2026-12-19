# Занятие 2: Окружение командной строки (`command-line-environment`)

Разделы **1–5** и **8 (шаги 1–4)** проверены в Ubuntu (WSL 2).

---


## 1. Аргументы и подстановка

* **`--` (конец флагов):**
  Всё после `--` считается именем файла, а не опцией (`touch -- -myfile`, `rm -- -myfile`; без `--` будет `invalid option`).


* **`ls` (скрытые, читаемый размер, по свежести, цвет):**

  ```bash
  ls -laht --color=auto
  ```


* **`diff <(printenv | sort) <(export | sort)`:**
  `<(...)` подставляет вывод команды как файл. Отличаются, потому что `printenv` выводит `NAME=VALUE` (унаследованное окружение), а `export` — команды вида `declare -x NAME="VALUE"` (включая переменные без значения и разницу в `_`).


---


## 2. Переменные окружения (`marco` / `polo`)

Файл: [`marco.sh`](./marco.sh). Загружать через `source ./marco.sh` (чтобы `cd` работал в текущей оболочке, а не в дочерней):

* **`marco`** — сохраняет `$PWD` в `MARCO_DIR`.

* **`polo`** — делает `cd "$MARCO_DIR"`.


---


## 3. Коды возврата

Файлы: [`buggy.sh`](./buggy.sh), [`run_until_fail.sh`](./run_until_fail.sh).

* `run_until_fail.sh` запускает `buggy.sh` в цикле до кода возврата `!= 0`, перезаписывая `stdout` (`>`) и `stderr` (`2>`) в файлы, и в конце выводит счётчик попыток и оба лога.


---


## 4. Сигналы и управление заданиями

* **`Ctrl-Z` / `bg` / `pgrep` / `pkill`:**
  `Ctrl-Z` ставит на паузу (`SIGTSTP`), `bg` продолжает в фоне (`SIGCONT`).
  `pgrep -lf "sleep 10000"` находит PID по командной строке (`-f`), `pkill -f "sleep 10000"` завершает процесс без ввода PID.


* **`wait` и `pidwait`:**
  `sleep 60 & wait; ls` ждёт только дочерний процесс.
  Для чужого PID — [`pidwait.sh`](./pidwait.sh) (`source ./pidwait.sh`): крутит `kill -0 "$pid"` (проверяет, жив ли процесс) с `sleep 1`.


---


## 5. Файлы и права доступа

Файл: [`latest_files.sh`](./latest_files.sh).

* **Все файлы рекурсивно по давности изменения (свежие сверху):**

  ```bash
  find . -type f -printf '%T@\t%p\n' | sort -nr | cut -f2-
  ```

* **Только последний изменённый файл:**
  `./latest_files.sh --latest` (добавляет `head -n 1`). `%T@` даёт время изменения в секундах, `\t` сохраняет пробелы в именах файлов.


---


## 8. Удалённые машины (SSH)

* **SSH-сервер и ключи:**
  `sudo apt install -y openssh-server && sudo service ssh start`
  `ssh-keygen -a 100 -t ed25519` → созданы `~/.ssh/id_ed25519` и `~/.ssh/id_ed25519.pub`.


* **Конфиг `~/.ssh/config` (`chmod 600`):**

  ```sshconfig
  Host vm
      User kz444gron
      HostName 127.0.0.1
      IdentityFile ~/.ssh/id_ed25519
      LocalForward 9999 localhost:8888
  ```


* **Копирование ключа и подключение:**
  `ssh-copy-id vm` → ключ записался в `~/.ssh/authorized_keys`; `ssh vm` заходит по ключу и открывает проброс `9999 -> 8888`.


* **Веб-сервер через туннель:**
  `python3 -m http.server 8888` внутри `ssh vm` → `http://localhost:9999` отвечает `200 OK` (список файлов каталога, или `index.html`, если его создать).
