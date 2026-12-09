(defrule test-father-of-john
   (parent (parent ?f) (child John) (gender male))
   =>
   (printout t "Батько Джона: " ?f crlf))

(defrule test-all-males
   (parent (parent ?p) (gender male))
   =>
   (printout t ?p " є чоловіком" crlf))

(defrule test-combine-parent-spouse
   (parent (parent ?p) (gender male))
   (spouse (husband ?p) (wife ?w))
   =>
   (printout t ?p " — батько і чоловік " ?w " одночасно" crlf))