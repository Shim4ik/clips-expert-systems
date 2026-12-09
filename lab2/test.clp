(defrule test-father-of-john
   (family (child John) (father ?f))
   =>
   (printout t "Батько Джона: " ?f crlf))

(defrule test-all-males
   (gender (person ?p) (gender male))
   =>
   (printout t ?p " є чоловіком" crlf))

(defrule test-combine-role-gender
   (role (person ?p) (role father))
   (gender (person ?p) (gender male))
   =>
   (printout t ?p " — батько і чоловік одночасно" crlf))