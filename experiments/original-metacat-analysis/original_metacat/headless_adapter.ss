;; Load the upstream model without starting SWL or Tcl/Tk.
(load "/opt/metacat-batch/original_metacat/batch.ss")

(define *metacat-directory* "/opt/Metacat/")
(define *platform* 'linux)

;; The model stores colors in display descriptions. Plain RGB values suffice
;; here because these descriptions are never drawn.
(define <rgb> 'rgb)
(define (make class . args)
  (if (eq? class <rgb>)
      args
      (batch-adapter-error "Unexpected SWL object in headless adapter" class)))

(define (swl:sync-display) (void))
(define swl:version "1.3")
(define sans-serif 'sans-serif)
(define serif 'serif)
(define (swl-font . description) description)
;; general-graphics.ss allocates this queue at load time. The resize listener
;; is never started by the headless adapter.
(define (thread-make-msg-queue name) #f)
(define *EEG* #f)

;; Some group rejection paths erase graphics even with drawing disabled.
(define (group-graphics operation group)
  (unless (eq? operation 'erase)
    (batch-adapter-error "Unsupported headless group graphics operation" operation)))

(define (headless-window name notifications)
  (lambda (self message . args)
    (if (memq message notifications)
        (void)
        (batch-adapter-error "Unsupported headless window message" name message))))

(define (initialize-headless)
  (for-each
    (lambda (file) (load (string-append *metacat-directory* file)))
    '("syntactic-sugar.ss" "utilities.ss" "constants.ss" "setup.ss"
      "coderack.ss" "descriptions.ss" "bonds.ss" "groups.ss" "bridges.ss"
      "breakers.ss" "workspace.ss" "workspace-objects.ss"
      "workspace-structures.ss" "workspace-strings.ss" "concept-mappings.ss"
      "workspace-structure-formulas.ss" "run.ss" "formulas.ss" "slipnet.ss"
      "images.ss" "rules.ss" "answers.ss" "themes.ss" "justify.ss"
      "trace.ss" "jootsing.ss" "memory.ss"
      ;; The trace and commentary use text helpers defined in these files.
      "general-graphics.ss" "trace-graphics.ss"))
  (set! %workspace-graphics% #f)
  (set! %slipnet-graphics% #f)
  (set! %coderack-graphics% #f)
  (set! %codelet-count-graphics% #f)
  (set! *workspace-window* (headless-window 'workspace '(garbage-collect)))
  (set! *slipnet-window* (headless-window 'slipnet '(clear)))
  (set! *coderack-window* (headless-window 'coderack '(clear set-last-codelet-type)))
  ;; Codelet objects notify their assigned window even with drawing disabled.
  (for-each
    (lambda (codelet-type)
      (tell codelet-type 'set-graphics-parameters
        *coderack-window* #f #f #f #f #f #f #f #f))
    *codelet-types*)
  (set! *themespace-window* (headless-window 'themespace
    '(garbage-collect erase-all-themes erase-theme update-thematic-pressure
      update-graphics set-theme-graphics-parameters-and-draw)))
  (set! *memory-window* (headless-window 'memory
    '(initialize add-memory-icon erase-memory-icon)))
  (set! *comment-window* (headless-window 'commentary
    '(clear new-problem add-comment)))
  (set! *trace-window* (headless-window 'trace '(initialize add-event)))
  (set! *temperature-window* (headless-window 'temperature
    '(initialize update-graphics)))
  (set! *EEG-window* (headless-window 'eeg '(initialize)))
  (set! *EEG* (headless-window 'eeg-data '(initialize)))
  (set! *control-panel* (headless-window 'control-panel
    '(update-current-problem switch-to-run-mode switch-to-input-mode
      set-verbose-step-mode display-breakpoint-message clear-breakpoint-message))))

(batch-main initialize-headless exit)
