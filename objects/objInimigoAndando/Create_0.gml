velocidadeHorizontal = random_range(-1, 1)
velocidadeVertical   = random_range(-1, 1)

if velocidadeVertical < 0{
		velocidadeVertical = -1
}
else{
		velocidadeVertical = 1
}

if velocidadeHorizontal < 0{
		velocidadeHorizontal = -1
}
else{
		velocidadeHorizontal = 1
}

velocidadeMaxima = 10

velocidadeGiro = random_range(-1, 1)

if velocidadeGiro < 0{
		velocidadeGiro = -1
}
else{
		velocidadeGiro = 1
}

velocidade = 1