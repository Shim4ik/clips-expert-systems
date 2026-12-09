;;; ЛР №5. Індивідуальне завдання, варіант 4:
;;; суми площ і периметрів геометричних фігур

;;; ---------- Шаблони фігур ----------
(deftemplate square    (slot id) (slot side-length))
(deftemplate rectangle (slot id) (slot width) (slot height))
(deftemplate circle    (slot id) (slot radius))

;;; ---------- Службові шаблони ----------
;;; total   - накопичувач суми (kind: area або perimeter)
;;; counted - позначка, що фігура вже врахована в сумі
(deftemplate total   (slot kind) (slot value))
(deftemplate counted (slot kind) (slot figure) (slot id))

;;; ---------- Тестові дані ----------
(deffacts test-8-8
   (square    (id A) (side-length 3))
   (square    (id B) (side-length 5))
   (rectangle (id C) (width 5) (height 7))
   (circle    (id D) (radius 2))
   (circle    (id E) (radius 6)))

(deffacts start-totals
   (total (kind area)      (value 0))
   (total (kind perimeter) (value 0)))

;;; ================= ПЛОЩІ =================

(defrule area-square
   (declare (salience 20))
   (square (id ?i) (side-length ?s))
   (not (counted (kind area) (figure square) (id ?i)))
   ?t <- (total (kind area) (value ?v))
   =>
   (bind ?a (* ?s ?s))
   (printout t "Square " ?i ": area = " ?a crlf)
   (modify ?t (value (+ ?v ?a)))
   (assert (counted (kind area) (figure square) (id ?i))))

(defrule area-rectangle
   (declare (salience 20))
   (rectangle (id ?i) (width ?w) (height ?h))
   (not (counted (kind area) (figure rectangle) (id ?i)))
   ?t <- (total (kind area) (value ?v))
   =>
   (bind ?a (* ?w ?h))
   (printout t "Rectangle " ?i ": area = " ?a crlf)
   (modify ?t (value (+ ?v ?a)))
   (assert (counted (kind area) (figure rectangle) (id ?i))))

(defrule area-circle
   (declare (salience 20))
   (circle (id ?i) (radius ?r))
   (not (counted (kind area) (figure circle) (id ?i)))
   ?t <- (total (kind area) (value ?v))
   =>
   (bind ?a (* (pi) ?r ?r))
   (printout t "Circle " ?i ": area = " ?a crlf)
   (modify ?t (value (+ ?v ?a)))
   (assert (counted (kind area) (figure circle) (id ?i))))

;;; ================= ПЕРИМЕТРИ =================

(defrule perimeter-square
   (declare (salience 10))
   (square (id ?i) (side-length ?s))
   (not (counted (kind perimeter) (figure square) (id ?i)))
   ?t <- (total (kind perimeter) (value ?v))
   =>
   (bind ?p (* 4 ?s))
   (printout t "Square " ?i ": perimeter = " ?p crlf)
   (modify ?t (value (+ ?v ?p)))
   (assert (counted (kind perimeter) (figure square) (id ?i))))

(defrule perimeter-rectangle
   (declare (salience 10))
   (rectangle (id ?i) (width ?w) (height ?h))
   (not (counted (kind perimeter) (figure rectangle) (id ?i)))
   ?t <- (total (kind perimeter) (value ?v))
   =>
   (bind ?p (* 2 (+ ?w ?h)))
   (printout t "Rectangle " ?i ": perimeter = " ?p crlf)
   (modify ?t (value (+ ?v ?p)))
   (assert (counted (kind perimeter) (figure rectangle) (id ?i))))

(defrule perimeter-circle
   (declare (salience 10))
   (circle (id ?i) (radius ?r))
   (not (counted (kind perimeter) (figure circle) (id ?i)))
   ?t <- (total (kind perimeter) (value ?v))
   =>
   (bind ?p (* 2 (pi) ?r))
   (printout t "Circle " ?i ": perimeter = " ?p crlf)
   (modify ?t (value (+ ?v ?p)))
   (assert (counted (kind perimeter) (figure circle) (id ?i))))

;;; ================= ПІДСУМКИ =================
;;; Пріоритети (salience): площі 20 → сума площ 15 → периметри 10 → сума периметрів 5.
;;; Сума друкується лише після того, як усі фігури відповідної групи враховано.

(defrule print-area-sum
   (declare (salience 15))
   (total (kind area) (value ?v))
   =>
   (printout t "Sum of areas = " ?v crlf))

(defrule print-perimeter-sum
   (declare (salience 5))
   (total (kind perimeter) (value ?v))
   =>
   (printout t "Sum of perimeters = " ?v crlf))
