(define (merge left right)
  (cond
    ((null? left) right)
    ((null? right) left)
    ((<= (car left) (car right))
     (cons (car left) (merge (cdr left) right)))
    (else
     (cons (car right) (merge left (cdr right))))))

(define (take-list values count)
  (if (= count 0)
      '()
      (cons (car values) (take-list (cdr values) (- count 1)))))

(define (drop-list values count)
  (if (= count 0)
      values
      (drop-list (cdr values) (- count 1))))

(define (merge-sort values)
  (if (or (null? values) (null? (cdr values)))
      values
      (let* ((middle (quotient (length values) 2))
             (left (take-list values middle))
             (right (drop-list values middle)))
        (merge (merge-sort left) (merge-sort right)))))

(define (all-integers? values)
  (cond
    ((null? values) #t)
    ((integer? (car values)) (all-integers? (cdr values)))
    (else #f)))

(display "Enter a list of integers, e.g. (8 3 5 1): ")
(let ((values (read)))
  (if (and (list? values) (all-integers? values))
      (begin
        (display "Sorted: ")
        (write (merge-sort values))
        (newline))
      (display "Invalid input. Enter a Scheme list of integers.\n")))
