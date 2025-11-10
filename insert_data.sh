#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

TRUNCATE=$($PSQL "TRUNCATE TABLE teams, games")

cat games.csv | while IFS="," read YEAR ROUND WINNER OPPONENT WINNERGOALS OPPONENTGOALS
do
if [[ $WINNER != winner ]]
then
  WINNERID=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER'")
  OPPONENTID=$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT'")
  if [[ -z $WINNERID ]]
  then
    INSERTWINNERID=$($PSQL "INSERT INTO teams(name) VALUES('$WINNER')")
  fi
  if [[ -z $OPPONENTID ]]
  then
    INSERTOPPONENTID=$($PSQL "INSERT INTO teams(name) VALUES('$OPPONENT')")
  fi
  WINNERID=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER'")
  OPPONENTID=$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT'")
  INSERTGAME=$($PSQL "INSERT INTO games(opponent_goals,winner_goals,year,winner_id,opponent_id,round) VALUES($OPPONENTGOALS,$WINNERGOALS,$YEAR,$WINNERID,$OPPONENTID,'$ROUND')")
fi
done