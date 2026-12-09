(defrule find-by-name
    (person (name $?name) (age ?age))
    (test (member$ Ivan $?name))
    =>
    (printout t $?name " found, age " ?age crlf))