(defrule find-by-age
    (person (name $?name) (age 20))
    =>
    (printout t $?name " is 20 years old" crlf))