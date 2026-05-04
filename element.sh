#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ -z $1 ]]
then
  echo Please provide an element as an argument.
else

  ELEMENT_RESULT=$($PSQL "SELECT * FROM elements INNER JOIN properties USING(atomic_number) WHERE symbol = '$1' OR elements.name = '$1'")

  if [[ !(-z $ELEMENT_RESULT) ]]
  then
    echo $ELEMENT_RESULT | while IFS='|' read AT_NUM SYMBOL NAME AT_MASS M_POINT_C B_POINT_C TYPE
    do

      TYPE_NAME=$($PSQL "SELECT type FROM types where type_id = $TYPE")


      echo "The element with atomic number $AT_NUM is $NAME ($SYMBOL). It's a $TYPE_NAME, with a mass of $AT_MASS amu. $NAME has a melting point of $M_POINT_C celsius and a boiling point of $B_POINT_C celsius."
    done
  else
    ELEMENT_RESULT=$($PSQL "SELECT * FROM elements INNER JOIN properties USING(atomic_number) WHERE atomic_number = $1")

    if [[ !(-z $ELEMENT_RESULT) ]]
    then
      echo $ELEMENT_RESULT | while IFS='|' read AT_NUM SYMBOL NAME AT_MASS M_POINT_C B_POINT_C TYPE
      do

        TYPE_NAME=$($PSQL "SELECT type FROM types where type_id = $TYPE")


        echo "The element with atomic number $AT_NUM is $NAME ($SYMBOL). It's a $TYPE_NAME, with a mass of $AT_MASS amu. $NAME has a melting point of $M_POINT_C celsius and a boiling point of $B_POINT_C celsius."
      done
    else
      echo I could not find that element in the database.
    fi
  fi
fi
