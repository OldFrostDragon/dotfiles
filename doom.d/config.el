;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

;; Place your private configuration here! Remember, you do not need to run 'doom
;; sync' after modifying this file!


;; Some functionality uses this to identify you, e.g. GPG configuration, email
;; clients, file templates and snippets.
(setq user-full-name "Vyacheslav Shevchuk"
      user-mail-address "shevchukvb@gmail.com")

;; Doom exposes five (optional) variables for controlling fonts in Doom. Here
;; are the three important ones:
;;
;; + `doom-font'
;; + `doom-variable-pitch-font'
;; + `doom-big-font' -- used for `doom-big-font-mode'; use this for
;;   presentations or streaming.
;;
;; They all accept either a font-spec, font string ("Input Mono-12"), or xlfd
;; font string. You generally only need these two:
;; (setq doom-font (font-spec :family "monospace" :size 12 :weight 'semi-light)
;;       doom-variable-pitch-font (font-spec :family "sans" :size 13))
;; There are two ways to load a theme. Both assume the theme is installed and
;; available. You can either set `doom-theme' or manually load a theme with the
;; `load-theme' function. This is the default:

;; (setq doom-theme 'doom-tomorrow-night)
(setq doom-theme 'catppuccin)
(setq catppuccin-flavor 'mocha)
;;(load-theme 'catppuccin t t)
;;(catppuccin-set-color 'crust "#040406" 'mocha)
;;(catppuccin-reload)

;; Here are some additional functions/macros that could help you configure Doom:
;;
;; - `load!' for loading external *.el files relative to this one
;; - `use-package!' for configuring packages
;; - `after!' for running code after a package has loaded
;; - `add-load-path!' for adding directories to the `load-path', relative to
;;   this file. Emacs searches the `load-path' when you load packages with
;;   `require' or `use-package'.
;; - `map!' for binding new keys
;;
;; To get information about any of these functions/macros, move the cursor over
;; the highlighted symbol at press 'K' (non-evil users must press 'C-c c k').
;; This will open documentation for it, including demos of how they are used.
;;
;; You can also try 'gd' (or 'C-c c d') to jump to their definition and see how
;; they are implemented.

;; ============================ Configuration ==================================

(setq doom-font (font-spec :family "BlexMono Nerd Font Mono" :size 15)
      doom-unicode-font (font-spec :family "BlexMono Nerd Font Mono" :size 15)
      doom-big-font (font-spec :family "BlexMono Nerd Font Mono" :size 20)
      doom-variable-pitch-font (font-spec :family "PT Mono" :size 15)
      doom-symbol-font (font-spec :family "BlexMono Nerd Font Mono" :size 15)
)

;; Doom maps the Nerd Font PUA ranges to "Symbols Nerd Font Mono", whose metrics
;; differ from doom-font, so ghostel rescales prompt icons and separators.
(add-hook! 'after-setting-font-hook
  (defun +use-doom-font-for-nerd-icons-h ()
    (dolist (range '((#xe000 . #xf8ff) (#xf0000 . #xfffff)))
      (set-fontset-font t range "BlexMono Nerd Font Mono"))))

;; This determines the style of line numbers in effect. If set to `nil', line
;; numbers are disabled. For relative line numbers, set this to `relative'.
(setq display-line-numbers-type 'relative)

;; don't ask on quit
(setq confirm-kill-emacs nil)

;; If you use `org' and don't want your org files in the default location below,
;; change `org-directory'. It must be set before org loads!
(setq org-directory "~/Documents/org")
(setq org-agenda-files (directory-files-recursively org-directory "\\.org$"))

;; use org-mode as default major mode instead of fundamental mode
(setq-default major-mode 'org-mode)

;; Edit, search, etc,
(after! evil-snipe
  (setq evil-snipe-scope 'whole-buffer
        evil-snipe-repeat-scope 'whole-buffer))


(setq undo-limit 80000000                 ; Raise undo-limit to 80Mb
      evil-want-fine-undo t               ; By default while in insert all changes are one big blob. Be more granular
      auto-save-default t
      inhibit-compacting-font-caches t    ; When there are lots of glyphs, keep them in memory
      truncate-string-ellipsis "…")       ; Unicode ellispis are nicer than "...", and also save /precious/ space

;; vterm
(setq vterm-shell "/usr/local/bin/fish")
(setq ghostel-shell (executable-find "fish"))

;; Window management
;; Switch active window by SPC 1-6.
(map! :after winum
      :leader
      :desc "Go to window 1" "1" #'winum-select-window-1
      :desc "Go to window 2" "2" #'winum-select-window-2
      :desc "Go to window 3" "3" #'winum-select-window-3
      :desc "Go to window 4" "4" #'winum-select-window-4
      :desc "Go to window 5" "5" #'winum-select-window-5
      :desc "Go to window 6" "6" #'winum-select-window-6
      :desc "Go to treemacs" "0" #'treemacs-select-window
      )

;; Company settings
(after! company
   (setq company-idle-delay 0.2
         company-minimum-prefix-length 2)
   (setq company-show-quick-access t)

   (setq company-ispell-dictionary (expand-file-name "en-custom-dict.txt" doom-user-dir))
)

;; Org-mode
(after! org
  (set-company-backend! 'org-mode '(:separate company-dabbrev company-yasnippet))
  (setq org-todo-keywords
        '((sequence "TODO(t)" "PROG(p)" "HOLD(h)" "|" "DONE(d)" "CANC(c)")
          (sequence "[ ](T)" "[-](S)" "[?](W)" "|" "[X](D)")))
)

;; Change header height
;; (custom-set-faces!
;  '(outline-1 :weight extra-bold :height 1.50)
;  '(outline-2 :weight bold       :height 1.40)
;  '(outline-3 :weight bold       :height 1.30)
;  '(outline-4 :weight semi-bold  :height 1.20)
;  '(outline-5 :weight semi-bold  :height 1.15)
;  '(outline-6 :weight semi-bold  :height 1.10)
;  '(outline-8 :weight semi-bold              )
; '(outline-9 :weight semi-bold              ))

;; Markdown
(add-hook! (gfm-mode markdown-mode) #'visual-line-mode #'turn-off-auto-fill)

(custom-set-faces!
  '(markdown-header-face-1 :height 1.25 :weight extra-bold :inherit markdown-header-face)
  '(markdown-header-face-2 :height 1.15 :weight bold       :inherit markdown-header-face)
  '(markdown-header-face-3 :height 1.08 :weight bold       :inherit markdown-header-face)
  '(markdown-header-face-4 :height 1.00 :weight bold       :inherit markdown-header-face)
  '(markdown-header-face-5 :height 0.90 :weight bold       :inherit markdown-header-face)
  '(markdown-header-face-6 :height 0.75 :weight extra-bold :inherit markdown-header-face))

;; org
(setq org-deadline-warning-days 5)
(setq org-agenda-start-with-log-mode t)
(setq org-log-done 'time)
(setq org-log-into-drawer t)

(setq org-agenda-custom-commands
      '(("d" "Dashboard"
         ((agenda "" ((org-deadline-warning-days 5)))
          (todo "PROG"
                ((org-agenda-overriding-header "Current Tasks")))
          (todo "TODO"
                ((org-agenda-overriding-header "Next Tasks")))
          (tags-todo "agenda/ACTIVE" ((org-agenda-overriding-header "Active Projects")))))

        ("n" "Next Tasks"
         ((todo "TODO"
                ((org-agenda-overriding-header "Next Tasks")))))

        ;; Low-effort next actions
        ("e" tags-todo "+TODO=\"TODO\"+Effort<15&+Effort>0"
         ((org-agenda-overriding-header "Low Effort Tasks")
          (org-agenda-max-todos 20)
          (org-agenda-files org-agenda-files)))))

(setq org-refile-targets
    '(("Archive.org" :maxlevel . 1)
      ("Tasks.org" :maxlevel . 1)))

;; Save Org buffers after refiling!
(advice-add 'org-refile :after 'org-save-all-org-buffers)

(setq org-tag-alist
    '((:startgroup)
       ; Put mutually exclusive tags here
       (:endgroup)
       ("@work" . ?W)
       ("planning" . ?p)
       ("note" . ?n)
       ("idea" . ?i)))

(setq org-capture-templates
      `(("t" "Task" entry (file+olp "~/Documents/org/Tasks.org" "Inbox")
         "* TODO %?\n  %U\n  %a\n  %i" :empty-lines 1))
)


(setq vterm-shell "/opt/homebrew/bin/fish")

;; (setq org-modern-fold-stars
;;       '(("▶" . "▼")
;;         ("▷" . "▽")
;;         ;; ("⯈" . "⯆")
;;         ("▷" . "▽")
;;         ("▹" . "▿")
;;         ("▸" . "▾"))
;; )

(use-package! spice-mode :mode "\\.cir$")

(add-to-list 'initial-frame-alist '(fullscreen . maximized))

(after! rustic
  ; Type hints is really long and can't be elided. Just fix the max size of the box
  (setq company-tooltip-maximum-width 60)
  (map! :map rustic-mode-map "<f9>" #'rustic-cargo-build)
)

(defun utils/move-down-and-center ()
  "Move buffer down and center the screen."
  (interactive)
  ; scroll half of the screen up
  (evil-scroll-down 0)
  (recenter))

(defun utils/move-up-and-center ()
  "Move buffer down and center the screen."
  (interactive)
  ; scroll half of the screen down
  (evil-scroll-up 0)
  (recenter))

(map! :map evil-normal-state-map
     "C-d" #'utils/move-down-and-center)

(map! :map evil-normal-state-map
     "C-u" #'utils/move-up-and-center)

(after! dap-mode
  (require 'dap-cpptools))

;; Spell check: personal dictionary kept in the Doom config dir
(setq ispell-dictionary "en_US"
      ispell-personal-dictionary (expand-file-name "aspell.en.pws" doom-user-dir))

;; Read-only technical vocabulary (tcp, stdout, localhost, ...), so `z g'
;; keeps writing to the personal dictionary without asking which one.
;; Words come from https://github.com/streetsidesoftware/cspell-dicts
;; (software-terms, fullstack, cpp) plus a hand-picked supplement.
(after! spell-fu
  (defvar +spell-tech-dictionary
    (spell-fu--dictionary-create
     :name "spell-fu-tech-words"
     :description "Technical vocabulary"
     :update #'spell-fu--personal-update
     :add-word nil
     :remove-word nil
     :aspell-name nil
     :file (expand-file-name "tech-words.txt" doom-user-dir)))
  (add-hook! 'spell-fu-mode-hook
    (defun +spell-add-tech-dictionary-h ()
      (spell-fu-dictionary-add +spell-tech-dictionary))))

;; Cmd+[ / Cmd+] walk the jump list across buffers, like Xcode/VS Code
(map! "s-[" #'better-jumper-jump-backward
      "s-]" #'better-jumper-jump-forward)
