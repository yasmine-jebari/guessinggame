#!/bin/bash
# Jeu : deviner le nombre de fichiers du répertoire actuel

count_files() {
  find . -maxdepth 1 -type f | wc -l
}

is_number() {
  [[ $1 =~ ^[0-9]+$ ]]
}

total=$(count_files)
guess=-1

echo "Bienvenue dans le jeu de devinettes !"
echo "Combien de fichiers y a-t-il dans le répertoire actuel ?"

while [[ $guess -ne $total ]]
do
  read -p "Votre réponse : " answer
  if ! is_number "$answer"
  then
    echo "Merci de saisir un nombre entier positif."
    continue
  fi
  guess=$answer
  if [[ $guess -lt $total ]]
  then
    echo "Trop bas, essayez encore."
  elif [[ $guess -gt $total ]]
  then
    echo "Trop haut, essayez encore."
  fi
done

echo "Bravo, vous avez trouvé : il y a $total fichiers !"
