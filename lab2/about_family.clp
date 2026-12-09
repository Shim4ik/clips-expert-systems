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
