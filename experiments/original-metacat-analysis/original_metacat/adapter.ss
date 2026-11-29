;; SWL loads this file in its REPL thread.
(load-shared-object "libc.so.6")
;; SWL's exit handler returns to the REPL. Exit the dedicated worker process.
(define batch-exit (foreign-procedure "exit" (int) void))

(load "/opt/metacat-batch/original_metacat/batch.ss")
(batch-main
  (lambda ()
    (load "/opt/metacat-batch/original_metacat/metacat-linux.ss")
    (setup)
    (speed-slider-action #f 100))
  batch-exit)
