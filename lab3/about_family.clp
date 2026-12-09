(deftemplate family
   (slot child)
   (slot father)
   (slot mother))

(deftemplate role
   (slot person)
   (slot role))

(deftemplate gender
   (slot person)
   (slot gender))

(deffacts family-facts
   (family (child John) (father Tom) (mother Susan))

   (role (person Tom)   (role father))
   (role (person Susan) (role mother))
   (role (person John)  (role son))

   (gender (person Tom)   (gender male))
   (gender (person Susan) (gender female))
   (gender (person John)  (gender male))
)

;;; 1. The father of John is Tom.
(defrule print-father
   (declare (salience 90))
   (family (child ?c) (father ?f))
   =>
   (printout t "The father of " ?c " is " ?f "." crlf))

;;; 2. The mother of John is Susan.
(defrule print-mother
   (declare (salience 80))
   (family (child ?c) (mother ?m))
   =>
   (printout t "The mother of " ?c " is " ?m "." crlf))

;;; 3. The parents of John are Tom and Susan.
(defrule print-parents
   (declare (salience 70))
   (family (child ?c) (father ?f) (mother ?m))
   =>
   (printout t "The parents of " ?c " are " ?f " and " ?m "." crlf))

;;; 4. Tom is a father.
(defrule print-role-father
   (declare (salience 60))
   (role (person Tom) (role ?r))
   =>
   (printout t "Tom is a " ?r "." crlf))

;;; 5. Susan is a mother.
(defrule print-role-mother
   (declare (salience 50))
   (role (person Susan) (role ?r))
   =>
   (printout t "Susan is a " ?r "." crlf))

;;; 6. John is a son.
(defrule print-role-son
   (declare (salience 40))
   (role (person John) (role ?r))
   =>
   (printout t "John is a " ?r "." crlf))

;;; 7. Tom is a male.
(defrule print-gender-tom
   (declare (salience 30))
   (gender (person Tom) (gender ?g))
   =>
   (printout t "Tom is a " ?g "." crlf))

;;; 8. Susan is a female.
(defrule print-gender-susan
   (declare (salience 20))
   (gender (person Susan) (gender ?g))
   =>
   (printout t "Susan is a " ?g "." crlf))

;;; 9. John is a male.
(defrule print-gender-john
   (declare (salience 10))
   (gender (person John) (gender ?g))
   =>
   (printout t "John is a " ?g "." crlf))
