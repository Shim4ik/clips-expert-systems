(deftemplate spouse
   (slot husband)
   (slot wife))

(deftemplate parent
   (slot parent)
   (slot child)
   (slot gender))

(deftemplate sibling
   (slot person1)
   (slot person2)
   (slot relation))

(deffacts family-network
   (spouse (husband Bill)  (wife Ann))
   (spouse (husband David) (wife Carol))
   (spouse (husband Tom)   (wife Susan))

   (parent (parent Ann)   (child Susan) (gender female))
   (parent (parent Bill)  (child Susan) (gender male))
   (parent (parent Carol) (child Tom)   (gender female))
   (parent (parent David) (child Tom)   (gender male))
   (parent (parent Susan) (child John)  (gender female))
   (parent (parent Tom)   (child John)  (gender male))

   (sibling (person1 Ann) (person2 Carol) (relation sister-of))
)