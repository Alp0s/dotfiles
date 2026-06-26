;; --- 1. Настройка пакетов (MELPA) ---
(require 'package)
(setq package-archives '(("gnu"   . "https://elpa.gnu.org/packages/")
                         ("melpa" . "https://melpa.org/packages/")))
(package-initialize)

;; Обеспечиваем, что use-package установлен
(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))
(require 'use-package)
(setq use-package-always-ensure t) ; Автоматически скачивать пакеты

;; --- 2. Базовые настройки UI ---
(tool-bar-mode -1)          ; Отключить верхнюю панель инструментов
(scroll-bar-mode -1)        ; Отключить полосу прокрутки
(menu-bar-mode -1)          ; Отключить строку меню (опционально)
(global-display-line-numbers-mode t) ; Номера строк
(show-paren-mode t)         ; Подсветка скобок
(electric-pair-mode t)      ; Автозакрытие скобок и кавычек
(setq inhibit-startup-screen t) ; Не показывать экран приветствия
(setq make-backup-files nil) ; Не создавать файлы бекапа ~~

;; Тема (можно закомментировать, если нравится стандартная)
(use-package doom-themes
  :config
  (load-theme 'doom-one t)) ; Темная тема. Для светлой используйте 'doom-one-light

;; --- 3. Автодополнение (Company) ---
(use-package company
  :config
  (global-company-mode t)
  (setq company-idle-delay 0.2)      ; Появление подсказки быстрее
  (setq company-minimum-prefix-length 2))
;; --- Добавьте это в ваш конфиг ---

(use-package projectile
  :config
  (projectile-mode +1)
  ;; Совет: использовать автоматическую индексацию проекта
  (setq projectile-indexing-method 'alien)
  ;; Если не используете ivy/helm, можно закомментировать строку ниже
  ;; (setq projectile-completion-system 'default) 
  )
  
;; --- 4. Проверка синтаксиса (Flycheck) ---
(use-package flycheck
  :config
  (global-flycheck-mode t))

;; --- 5. PYTHON (LSP + Pyright) ---
;; LSP Mode - ядро протокола
(use-package lsp-mode
  :commands lsp
  :hook ((python-mode . lsp))
  :config
  (setq lsp-prefer-capf t)) ; Использовать company как фронтенд

;; LSP UI - красивые интерфейсы для LSP
(use-package lsp-ui
  :commands lsp-ui-mode
  :hook (lsp-mode . lsp-ui-mode)
  :config
  (setq lsp-ui-doc-enable t       ; Всплывающая документация
        lsp-ui-doc-position 'bottom
        lsp-ui-sideline-enable nil)) ; Информация сбоку (можно включить)

;; Pyright - быстрый сервер языка для Python
(use-package lsp-pyright
  :ensure t
  :hook (python-mode . (lambda ()
                          (require 'lsp-pyright)
                          (lsp)))) ; или (lsp-deferred)

;; Дополнительно: Pytest для запуска тестов из Emacs
(use-package pytest
  :config
  (setq pytest-runner 'pytest-pytest))

;; --- 6. BASH / Shell Script ---
(use-package sh-script
  :ensure nil ; Встроенный пакет
  :config
  ;; Настройка отступов в bash (2 пробела)
  (setq sh-basic-offset 2
        sh-indentation 2))

;; --- 7. MARKDOWN ---
(use-package markdown-mode
  :mode (("README\\.md\\'" . gfm-mode)
         ("\\.md\\'" . markdown-mode)
         ("\\.markdown\\'" . markdown-mode))
  :init (setq markdown-command "multimarkdown") ; или pandoc, если установлен
  :config
  (setq markdown-fontify-code-blocks-natively t))

;; --- 8. ORG MODE ---
;; Базовые улучшения
(setq org-startup-indented t)       ; Включить визуальные отступы (столбиком)
(setq org-hide-emphasis-markers t)  ; Скрывать символы * / _ = и т.д.
(setq org-src-fontify-natively t)   ; Подсветка синтаксиса внутри блоков кода
(setq org-src-tab-acts-natively t)  ; Tab работает внутри блоков кода как в языке

;; Быстрая вставка заметок
(global-set-key (kbd "C-c c") 'org-capture)

;; --- 9. Magit (Git) ---
(use-package magit
  :bind ("C-x g" . magit-status)) ; C-x g чтобы открыть git статус

;; --- 10. Утилиты (Which-key) ---
;; Показывает комбинации клавиш после ввода префикса (например, C-c ...)
(use-package which-key
  :config
  (which-key-mode))
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages nil))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
