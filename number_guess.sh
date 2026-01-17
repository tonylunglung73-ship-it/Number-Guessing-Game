#!/bin/bash
# Project Number Guessing Game2
# Project Number Guessing Game
# Variabel PSQL untuk query database
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

# Generate angka acak antara 1 sampai 1000
SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))

echo "Enter your username:,"
read USERNAME

# Cek apakah username ada di database
USER_ID=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME'")

if [[ -z $USER_ID ]]
then
  # Jika user tidak ditemukan (User Baru)
  echo "Welcome, $USERNAME! It looks like this is your first time here."
  
  # Masukkan user baru ke database
  INSERT_USER_RESULT=$($PSQL "INSERT INTO users(username) VALUES('$USERNAME')")
  
  # Dapatkan user_id yang baru dibuat
  USER_ID=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME'")
else
  # Jika user ditemukan (User Lama)
  # Ambil statistik games_played dan best_game
  GAMES_PLAYED=$($PSQL "SELECT COUNT(*) FROM games WHERE user_id=$USER_ID")
  BEST_GAME=$($PSQL "SELECT MIN(guesses) FROM games WHERE user_id=$USER_ID")
  
  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

echo "Guess the secret number between 1 and 1000:"
GUESS_COUNT=0

# Loop permainan
while true
do
  read GUESS
  ((GUESS_COUNT++))

  # Cek apakah input adalah angka integer valid
  if [[ ! $GUESS =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
  else
    # Logika lebih besar / lebih kecil
    if [[ $GUESS -eq $SECRET_NUMBER ]]
    then
      break;
    elif [[ $GUESS -gt $SECRET_NUMBER ]]
    then
      echo "It's lower than that, guess again:"
    else
      echo "It's higher than that, guess again:"
    fi
  fi
done

# Masukkan hasil permainan ke database
INSERT_GAME_RESULT=$($PSQL "INSERT INTO games(user_id, guesses) VALUES($USER_ID, $GUESS_COUNT)")

echo "You guessed it in $GUESS_COUNT tries. The secret number was $SECRET_NUMBER. Nice job!"


