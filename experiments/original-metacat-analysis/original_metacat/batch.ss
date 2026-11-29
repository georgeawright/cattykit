(define-condition-type &batch-adapter-error &error
  make-batch-adapter-error batch-adapter-error?)

(define (batch-adapter-error message . irritants)
  (raise (condition (make-batch-adapter-error)
                    (make-message-condition message)
                    (make-irritants-condition irritants))))

(define (batch-json-string value)
  (if value
      (call-with-string-output-port
        (lambda (port)
          (put-char port #\")
          (string-for-each
            (lambda (ch)
              (cond
                ((or (char=? ch #\") (char=? ch #\\))
                 (put-char port #\\)
                 (put-char port ch))
                ((< (char->integer ch) 32)
                 (let ((digits (number->string (char->integer ch) 16)))
                   (display "\\u00" port)
                   (when (= (string-length digits) 1) (put-char port #\0))
                   (display digits port)))
                (else (put-char port ch))))
            value)
          (put-char port #\")))
      "null"))

(define (batch-condition-message condition)
  (call-with-string-output-port
    (lambda (port) (display-condition condition port))))

(define (batch-temperature temperature)
  (cond ((not temperature) "null")
        ((integer? temperature) (exact temperature))
        (else (inexact temperature))))

(define (write-batch-result report answer temperature codelets snags error-message)
  (fprintf report
    "{\"answer\":~a,\"final_temperature\":~a,\"codelets_run\":~a,\"snags\":~a,\"error\":~a}~%"
    (batch-json-string answer)
    (batch-temperature temperature)
    (or codelets "null")
    (or snags "null")
    (batch-json-string error-message))
  (flush-output-port report))

(define (batch-main initialize exit-worker)
  (let ((report (open-output-file (getenv "METACAT_RESPONSES") 'truncate)))
    (guard (condition
            (else
              (fprintf report "{\"error\":~a}~%"
                (batch-json-string (batch-condition-message condition)))
              (close-output-port report)
              (exit-worker 1)))
      ;; Metacat's printf captures the output port when the source loads.
      ;; Results and Scheme errors use the separate report port.
      (call-with-output-file "/dev/null"
        (lambda (quiet-output)
          (parameterize ((current-output-port quiet-output))
            (initialize)
            (call-with-input-file (getenv "METACAT_REQUESTS")
              (lambda (requests)
                (display "{\"ready\":true}" report)
                (put-char report #\newline)
                (flush-output-port report)
                (let loop ((trial (read requests)))
                  (unless (eof-object? trial)
                    (apply batch-trial report trial)
                    (loop (read requests))))))))
        'truncate)
      (close-output-port report)
      (exit-worker 0))))

(define (batch-trial report initial modified target seed limit)
  (let ((initialized? #f))
    (guard (condition
            ((batch-adapter-error? condition) (raise condition))
            (else
              (write-batch-result report #f
                (and initialized? *temperature*)
                (and initialized? *codelet-count*)
                #f
                (batch-condition-message condition))))
      (tell *memory* 'clear)
      (tell *control-panel* 'update-current-problem (list initial modified target seed))
      (tell *control-panel* 'switch-to-run-mode)
      (init-mcat initial modified target #f seed)
      (set! initialized? #t)
      (runtil limit)
      (call/cc
        (lambda (stopped)
          (parameterize ((reset-handler (lambda () (stopped #t))))
            (run-mcat))))
      (unless *breakpoint-continuation*
        (error 'batch-trial "Metacat reset outside its normal break handler"))
      (let* ((answers (tell *trace* 'get-events 'answer))
             ;; The trace keeps the newest events first.
             (answer (and (pair? answers) (car (reverse answers)))))
        (write-batch-result report
          (and answer (tell (tell answer 'get-answer-string) 'print-name))
          (if answer (tell answer 'get-temperature) *temperature*)
          ;; Answer and give-up stops occur inside the final codelet.
          (if (= *codelet-count* limit) limit (+ *codelet-count* 1))
          (tell *trace* 'get-num-of-events 'snag)
          #f)))))
