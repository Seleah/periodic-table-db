#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

MAIN() {
  # if run with no argument
  if [[ -z $1 ]]
  # then prompt to run with an argument
  then
    echo -e "Please provide an element as an argument."
  # get element info
  else
    ELEMENT_INFO $1
  fi
}

ELEMENT_INFO() {
  # save argument in variable
  ARG=$1
  # check if argument is not a valid whole number
  if [[ ! $ARG =~ ^[0-9]+$ ]]
  # if argument is not a valid whole number
  then
    # get the atomic number
    ATOMIC_NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE symbol='$ARG' OR name='$ARG';")
  # if argument is a valid whole number
  else
    # confirm the atomic number is in the database
    ATOMIC_NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE atomic_number=$ARG;")
  fi

  # if argument does not correspond to any elements in the database
  if [[ -z $ATOMIC_NUMBER ]]
  then
    # print the "not found" message
    echo "I could not find that element in the database."
  # if argument does correspond to an element in the database
  else
    # save element info in variables
    TYPE_ID=$($PSQL "SELECT type_id FROM properties WHERE atomic_number=$ATOMIC_NUMBER;")
    NAME=$($PSQL "SELECT name FROM elements WHERE atomic_number=$ATOMIC_NUMBER;")
    SYMBOL=$($PSQL "SELECT symbol FROM elements WHERE atomic_number=$ATOMIC_NUMBER;")
    ATOMIC_MASS=$($PSQL "SELECT atomic_mass FROM properties WHERE atomic_number=$ATOMIC_NUMBER;")
    MELTING_POINT_CELSIUS=$($PSQL "SELECT melting_point_celsius FROM properties WHERE atomic_number=$ATOMIC_NUMBER;")
    BOILING_POINT_CELSIUS=$($PSQL "SELECT boiling_point_celsius FROM properties WHERE atomic_number=$ATOMIC_NUMBER;")
    TYPE=$($PSQL "SELECT type FROM elements LEFT JOIN properties USING(atomic_number) LEFT JOIN types USING(type_id) WHERE atomic_number=$ATOMIC_NUMBER;")

    echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT_CELSIUS celsius and a boiling point of $BOILING_POINT_CELSIUS celsius."
  fi
}

MAIN $1