# Занятие 2: Окружение командной строки (`command-line-environment`) — кратко

Разделы **1–4** проверены в Ubuntu (WSL 2). Разделы **5–8** — на самостоятельную практику.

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


## 5–8. Самостоятельно

* **5 (Поиск самого свежего файла):**
  `find . -type f -printf '%T@ %p\n' | sort -n | tail -n 1`


* **6 (`tmux`):**
  `sudo apt install tmux`, префикс `Ctrl-b`, настройки в `~/.tmux.conf`.


* **7 (`dotfiles`):**
  `alias dc='cd'` в `~/.bashrc`, анализ `history`, свой git-репозиторий с `install.sh` на `ln -sf`.


* **8 (SSH):**
  `ssh-keygen -a 100 -t ed25519`, `~/.ssh/config` (`LocalForward 9999 localhost:8888`), `ssh-copy-id`, `sshd_config`, `mosh`, `ssh -N -f`.
