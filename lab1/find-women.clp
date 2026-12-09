(defrule find-women
    (person (name $?name) (gender female))
    =>
    (printout t $?name " is a woman" crlf))