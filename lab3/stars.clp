(deftemplate star
   (slot name)
   (slot class)
   (slot magnitude)
   (slot distance))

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

;;; Вхідні факти: спектральний клас і величина
(deffacts input-facts
   (input-class A)
   (input-magnitude 1)
   (step 1))

;;; 1. Усі зірки заданого спектрального класу
(defrule by-class
   ?s <- (step 1)
   (input-class ?c)
   =>
   (retract ?s)
   (assert (step 2))
   (printout t "Stars of spectral class " ?c ":" crlf)
   (do-for-all-facts ((?x star)) (eq ?x:class ?c)
      (printout t "  " ?x:name crlf)))

;;; 2. Усі зірки заданої величини
(defrule by-magnitude
   ?s <- (step 2)
   (input-magnitude ?m)
   =>
   (retract ?s)
   (assert (step 3))
   (printout t "Stars of magnitude " ?m ":" crlf)
   (do-for-all-facts ((?x star)) (= ?x:magnitude ?m)
      (printout t "  " ?x:name crlf)))

;;; 3. Зірки із заданим класом І величиною разом з відстанню
(defrule by-class-and-magnitude
   ?s <- (step 3)
   (input-class ?c)
   (input-magnitude ?m)
   =>
   (retract ?s)
   (printout t "Stars of class " ?c " and magnitude " ?m ":" crlf)
   (do-for-all-facts ((?x star))
      (and (eq ?x:class ?c) (= ?x:magnitude ?m))
      (printout t "  " ?x:name ", distance: " ?x:distance " light years" crlf)))
