;;; vermeil-cream-theme.el --- Vermeil with lightly tinted types -*- lexical-binding: t; no-byte-compile: t; -*-

;; Author: ludvary
;; URL: https://github.com/ludvary/vermeil-theme
;; Version: 0.1.0
;; Package-Requires: ((emacs "27.1") (doom-themes "2.3.0"))
;; Keywords: faces themes

;;; Commentary:

;; Vermeil: near-black warm background, cream text, and two accents.
;; Coral marks function names, pale gold marks strings, deeper gold marks
;; numbers and constants. Everything else stays neutral.
;; Cream variant: types get a light warm cream tint instead of plain text color.

;;; Code:

(require 'doom-themes)

(def-doom-theme vermeil-cream
  "Vermeil with types (int, double, std::string...) in a light cream tint."

  ;; name        gui       256       16
  ((bg         '("#0f0e0d" "#121212" "black"))
   (fg         '("#d9d5cc" "#d0d0d0" "brightwhite"))

   (bg-alt     '("#0a0908" "#080808" "black"))
   (fg-alt     '("#8c8983" "#878787" "white"))

   (base0      '("#060605" "#080808" "black"))
   (base1      '("#191817" "#1c1c1c" "brightblack"))
   (base2      '("#1f1e1c" "#1c1c1c" "brightblack"))
   (base3      '("#292826" "#262626" "brightblack"))
   (base4      '("#3f3e3b" "#3a3a3a" "brightblack"))
   (base5      '("#74726c" "#6c6c6c" "brightblack"))
   (base6      '("#8c8983" "#878787" "brightblack"))
   (base7      '("#a6a39c" "#9e9e9e" "brightblack"))
   (base8      '("#c5c1b9" "#bcbcbc" "white"))

   (grey       base4)
   (red        '("#f47c70" "#ff875f" "red"))
   (orange     '("#e3b160" "#d7af5f" "brightred"))
   (green      '("#a9b176" "#afaf87" "green"))
   (teal       '("#7fb19f" "#87afaf" "brightgreen"))
   (yellow     '("#f0e2a9" "#ffd7af" "yellow"))
   (blue       '("#84a4b7" "#87afaf" "brightblue"))
   (dark-blue  '("#2b4c5f" "#444444" "blue"))
   (magenta    '("#bc90a4" "#af87af" "brightmagenta"))
   (violet     '("#9d8ba2" "#949494" "magenta"))
   (cyan       '("#7db7b6" "#87afaf" "brightcyan"))
   (dark-cyan  '("#45726f" "#626262" "cyan"))

   ;; ── Semantic roles ── (the whole theme is these few lines)
   (highlight      red)
   (vertical-bar   base3)
   (selection      base3)
   (builtin        fg)
   (comments       base5)
   (doc-comments   base6)
   (constants      orange)
   (functions      red)
   (keywords       fg)
   (methods        red)
   (operators      base6)
   (type           '("#f3d9bf" "#ffd7af" "brightwhite"))
   (strings        yellow)
   (variables      fg)
   (numbers        orange)
   (region         '("#412623" "#303030" "brightblack"))
   (error          red)
   (warning        yellow)
   (success        green)
   (vc-modified    orange)
   (vc-added       green)
   (vc-deleted     red)

   ;; ── Modeline ──
   (modeline-fg              fg)
   (modeline-fg-alt          base6)
   (modeline-bg              base1)
   (modeline-bg-alt          bg-alt)
   (modeline-bg-inactive     bg-alt)
   (modeline-bg-inactive-alt bg-alt)
   (-modeline-pad            4))

  ;; ── Face overrides ── (doom-themes-base already styles magit, org, diff,
  ;; corfu, vertico, treemacs, etc. from the palette above)
  (
   ;; Syntax
   ((font-lock-keyword-face &override)       :foreground keywords :slant 'italic)
   ((font-lock-builtin-face &override)       :foreground builtin :slant 'italic)
   ((font-lock-function-name-face &override) :foreground functions)
   ((font-lock-function-call-face &override) :foreground functions :slant 'italic)
   ((font-lock-type-face &override)          :foreground type :slant 'italic)
   ((font-lock-constant-face &override)      :foreground constants)
   ((font-lock-variable-name-face &override) :foreground variables)
   ((font-lock-variable-use-face &override)  :foreground variables)
   ((font-lock-property-name-face &override) :foreground variables)
   ((font-lock-property-use-face &override)  :foreground variables)
   ((font-lock-string-face &override)        :foreground strings)
   ((font-lock-number-face &override)        :foreground numbers)
   ((font-lock-operator-face &override)      :foreground operators)
   ((font-lock-punctuation-face &override)   :foreground operators)
   ((font-lock-bracket-face &override)       :foreground operators)
   ((font-lock-delimiter-face &override)     :foreground operators)
   ((font-lock-preprocessor-face &override)  :foreground orange)
   ((font-lock-escape-face &override)        :foreground orange)
   ((font-lock-negation-char-face &override) :foreground red)
   ((font-lock-warning-face &override)       :foreground red :weight 'bold)
   ((font-lock-comment-face &override)       :foreground comments :slant 'italic)
   ((font-lock-doc-face &override)           :foreground doc-comments :slant 'italic)

   ;; UI
   (cursor :background red)
   (hl-line :background base1)
   ((line-number &override) :foreground base5)
   ((line-number-current-line &override) :foreground fg)
   (isearch :background red :foreground bg :weight 'bold)
   (lazy-highlight :background base4 :foreground fg)
   (link :foreground red :underline t)
   ((minibuffer-prompt &override) :foreground red)
   (mode-line
    :background modeline-bg :foreground modeline-fg
    :box (if -modeline-pad `(:line-width ,-modeline-pad :color ,modeline-bg)))
   (mode-line-inactive
    :background modeline-bg-inactive :foreground modeline-fg-alt
    :box (if -modeline-pad `(:line-width ,-modeline-pad :color ,modeline-bg-inactive)))
   (mode-line-emphasis :foreground red)
   (doom-modeline-bar :background red)

   ;; Headings: coral, then fading gold and neutrals
   ((outline-1 &override) :foreground red :weight 'bold)
   ((outline-2 &override) :foreground orange :weight 'bold)
   ((outline-3 &override) :foreground yellow)
   ((outline-4 &override) :foreground base7)
   ((outline-5 &override) :foreground base6)
   ((outline-6 &override) :foreground base6)
   ((outline-7 &override) :foreground base5)
   ((outline-8 &override) :foreground base5)

   ;; Rainbow brackets in the same warm palette (no lime, blue or purple)
   (rainbow-delimiters-depth-1-face :foreground red)
   (rainbow-delimiters-depth-2-face :foreground yellow)
   (rainbow-delimiters-depth-3-face :foreground base7)
   (rainbow-delimiters-depth-4-face :foreground orange)
   (rainbow-delimiters-depth-5-face :foreground "#ec978c")
   (rainbow-delimiters-depth-6-face :foreground base5)
   (rainbow-delimiters-depth-7-face :foreground red)
   (rainbow-delimiters-depth-8-face :foreground yellow)
   (rainbow-delimiters-depth-9-face :foreground base7)))

;;; vermeil-cream-theme.el ends here
