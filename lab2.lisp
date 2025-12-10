(defun reverse-and-nest-tail (lst)
  (labels ((helper (rest result)
             (if (null rest)
                 result
                 (helper (cdr rest)
                         (if (null result)
                             (list (car rest))        
                             (list (car rest) result))))))
    (helper lst nil)))

(defun compress-list (lst)
  (labels ((count-same (x rest n)
             (if (and rest (equal (car rest) x))  
                 (count-same x (cdr rest) (+ n 1))
                 (cons (list n x) (compress-list rest)))))
    (if (null lst)
        nil
        (count-same (car lst) (cdr lst) 1))))



(defun check-my-reverse-and-nest-tail (name input expected)
  (format t "~:[FAILED~;passed~]... ~a~%"
          (equal (reverse-and-nest-tail input) expected)
          name))


(defun check-my-compress-list (name input expected)
  (format t "~:[FAILED~;passed~]... ~a~%"
          (equal (compress-list input) expected)
          name))



(defun test-my-reverse-and-nest-tail ()
  (check-my-reverse-and-nest-tail "test 1" '(1 2 3) '(3 (2 (1))))
  (check-my-reverse-and-nest-tail "test 2" nil nil)
  (check-my-reverse-and-nest-tail "test 3" '(nil (nil)) '((nil) (nil))  )
  (check-my-reverse-and-nest-tail "test 4" '((a b) ((a b c)) a b (a) ) '( (a) (b (a ((( a b c)) (( a b))))))  )
  (check-my-reverse-and-nest-tail "test 5" '(x)  '(x))
  (check-my-reverse-and-nest-tail "test 6" '(nil x nil y nil) '(nil (y (nil (x (nil))))))

  )

(defun test-my-compress-list ()
  (check-my-compress-list "test 1" '(1 1 1 2 2 3)  '( (3 1) (2 2) (1 3)  )  )
  (check-my-compress-list "test 2" '(a a a a a a)  '((6 a)) )
  (check-my-compress-list "test 3" nil nil)
  (check-my-compress-list "test 4" '(nil nil) '((2 nil))  )
  (check-my-compress-list "test 5" '((x) (x) x x x ((x)) ((x)))  '( (2 (x))  (3 x)  (2 ((x))) ))
  (check-my-compress-list "test 6" '(x)  '((1 x)))
  )




