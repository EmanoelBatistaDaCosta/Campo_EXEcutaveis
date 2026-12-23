#!/bin/bash

read -p "Digite o número do respectivo fator-primeiro: " n1

read -p "Digite o número do respectivo fator-segundo: " n2

for (( i = 1; i <= $n2; i++ ))
do
	resul=$(( $n1 * i ))
	echo "$n1 x $i = $resul"
done
