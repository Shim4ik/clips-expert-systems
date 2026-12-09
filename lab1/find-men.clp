(defrule find-men
    (person (name $?name) (gender male))
    =>
    (printout t $?name " is a man" crlf))