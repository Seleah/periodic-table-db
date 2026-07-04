#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=<database_name> -t --no-align -c"

MAIN() {
  # if run with no argument
  if [[ -z $1 ]]
  # then prompt to run with an argument
  then
    echo -e "Please provide an element as an argument."
  # get element info
  # else
    # ELEMENT_INFO $1
  fi
}

MAIN