;;; ЛР №4. Функції в CLIPS. Варіант 4: класифікація зірок

;;; Шаблон
(deftemplate star
   (slot name)
   (slot class)
   (slot magnitude)
   (slot distance))

;;; Таблиця зірок
(deffacts stars-table
   (star (name Sirius)     (class A) (magnitude  1) (distance 8.8))
   (star (name Canopus)    (class F) (magnitude -3) (distance 98))
   (star (name Arcturus)   (class K) (magnitude  0) (distance 36))
   (star (name Vega)       (class A) (magnitude  1) (distance 26))
   (star (name Capella)    (class G) (magnitude -1) (distance 46))
   (star (name Rigel)      (class B) (magnitude -7) (distance 880))
   (star (name Procyon)    (class F) (magnitude  3) (distance 11))
   (star (name Betelgeuse) (class M) (magnitude -5) (distance 490))
   (star (name Altair)     (class A) (magnitude  2) (distance 16))
   (star (name Aldebaran)  (class K) (magnitude -1) (distance 68))
   (star (name Spica)      (class B) (magnitude -3) (distance 300))
   (star (name Antares)    (class M) (magnitude -4) (distance 250))
   (star (name Pollux)     (class K) (magnitude  1) (distance 35))
   (star (name Deneb)      (class A) (magnitude -7) (distance 1630)))

;;; Вхідні факти
(deffacts input-facts
   (input-class B)
   (input-magnitude -7)
   (step 1))

;;; ФУНКЦІЇ

;;; Перевірка коректності спектрального класу
(deffunction valid-class-p (?c)
   (return (member$ ?c (create$ O B A F G K M))))

;;; Перевірка коректності величини (ціле число від -7 до 15)
(deffunction valid-magnitude-p (?m)
   (return (and (integerp ?m) (>= ?m -7) (<= ?m 15))))

;;; Вивід назви однієї зірки
(deffunction print-name (?star)
   (printout t "  " (fact-slot-value ?star name) crlf))

;;; Вивід назви зірки з відстанню
(deffunction print-name-distance (?star)
   (printout t "  " (fact-slot-value ?star name)
             ", distance: " (fact-slot-value ?star distance)
             " light years" crlf))

;;; 1. Усі зірки заданого спектрального класу
(deffunction print-by-class (?c)
   (printout t "Stars of spectral class " ?c ":" crlf)
   (do-for-all-facts ((?x star)) (eq ?x:class ?c)
      (print-name ?x)))

;;; 2. Усі зірки заданої величини
(deffunction print-by-magnitude (?m)
   (printout t "Stars of magnitude " ?m ":" crlf)
   (do-for-all-facts ((?x star)) (= ?x:magnitude ?m)
      (print-name ?x)))

;;; 3. Зірки заданого класу ТА величини з відстанню
(deffunction print-by-class-and-magnitude (?c ?m)
   (printout t "Stars of class " ?c " and magnitude " ?m ":" crlf)
   (do-for-all-facts ((?x star))
      (and (eq ?x:class ?c) (= ?x:magnitude ?m))
      (print-name-distance ?x)))

;;; ПРАВИЛА

(defrule check-input
   ?s <- (step 1)
   (input-class ?c)
   (input-magnitude ?m)
   (test (or (not (valid-class-p ?c)) (not (valid-magnitude-p ?m))))
   =>
   (retract ?s)
   (printout t "Input error: class must be O,B,A,F,G,K,M; magnitude -7..15" crlf))

(defrule by-class
   ?s <- (step 1)
   (input-class ?c)
   (input-magnitude ?m)
   (test (and (valid-class-p ?c) (valid-magnitude-p ?m)))
   =>
   (retract ?s)
   (assert (step 2))
   (print-by-class ?c))

(defrule by-magnitude
   ?s <- (step 2)
   (input-magnitude ?m)
   =>
   (retract ?s)
   (assert (step 3))
   (print-by-magnitude ?m))

(defrule by-class-and-magnitude
   ?s <- (step 3)
   (input-class ?c)
   (input-magnitude ?m)
   =>
   (retract ?s)
   (print-by-class-and-magnitude ?c ?m))
