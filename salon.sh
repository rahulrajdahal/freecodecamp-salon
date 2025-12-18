#! /bin/bash

PSQL="psql --username=freecodecamp --dbname=salon --tuples-only -c"

SERVICES=$($PSQL "select * from services");



MAIN_MENU (){
  echo "$SERVICES" | while read SERVICE_ID BAR SERVICE_NAME
  do
    echo "$SERVICE_ID) $SERVICE_NAME" 
  done
  read SERVICE_ID_SELECTED

  SERVICE_SELECTED_NAME=$($PSQL "select name from services where service_id=$SERVICE_ID_SELECTED")
  if [[ -z $SERVICE_SELECTED_NAME ]]
  then
    MAIN_MENU
  else
    echo -e "\nEnter your phone number."
    read CUSTOMER_PHONE
    
    CUSTOMER_ID=$($PSQL "select customer_id from customers where phone='$CUSTOMER_PHONE'")
    
    if [[ -z $CUSTOMER_ID ]]
    then
      echo -e "\nEnter your name."
      read CUSTOMER_NAME

      $PSQL "insert into customers(phone, name) values('$CUSTOMER_PHONE', '$CUSTOMER_NAME')"
      CUSTOMER_ID=$($PSQL "select customer_id from customers where phone='$CUSTOMER_PHONE'")
    else
      CUSTOMER_NAME=$($PSQL "select name from customers where phone='$CUSTOMER_PHONE'")
    fi

    echo -e "\nWhen would you like to set your appointment?"
    read SERVICE_TIME

    $PSQL "insert into appointments(service_id, customer_id, time) values($SERVICE_ID_SELECTED, $CUSTOMER_ID, '$SERVICE_TIME')"
    echo -e "\nI have put you down for a $SERVICE_SELECTED_NAME at $SERVICE_TIME, $CUSTOMER_NAME."
  fi
}

MAIN_MENU