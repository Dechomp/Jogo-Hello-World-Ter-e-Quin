x += velocidadeHorizontal
y += velocidadeVertical

/*
//Verificação genérica
//Vai para a outra direção vertical
if y <= 0 or y >= room_height{
	velocidadeVertical *= -1
}

//Vai para a outra direção horizontal
if x <= 0 or x >= room_width{
	velocidadeHorizontal *= -1
}
*/

if x >= room_width and y <= room_width + 100{
	velocidadeHorizontal = -velocidade 
}

if x <= 0 and x >= -100{
	velocidadeHorizontal = velocidade
}


if y >= room_height and y <= room_height + 100 {
	velocidadeVertical = -velocidade
}

if y <= 0 and y >= -100{
	velocidadeVertical = velocidade
}

//Caso saia da tela
if x > room_width + 100{
	x = room_width - 10
	velocidadeHorizontal = -velocidade
}

if x < -100{
	x = 0 + 10 
	velocidadeHorizontal = velocidade
}


if y > room_height + 100{
	y = room_height - 10
	velocidadeVertical = -velocidade
}

if y < -100{
	y = 0 +10 
	velocidadeVertical = velocidade
}

//Se a velocidade sair do limite positivo ou negativo, ele para de aumentar
if velocidadeHorizontal < velocidadeMaxima and  velocidadeHorizontal > -velocidadeMaxima{
	velocidadeHorizontal *= 1.005
}

if velocidadeVertical < velocidadeMaxima and velocidadeVertical > -velocidadeMaxima{
	velocidadeVertical *= 1.005
}

if velocidadeGiro < velocidadeMaxima and velocidadeGiro > -velocidadeMaxima{
	velocidadeGiro *= 1.005
}

if velocidade < velocidadeMaxima and velocidade > -velocidadeMaxima{
	velocidade *= 1.005
}


//Inverte a imagem da esquerda para direita
if image_xscale > 0 and velocidadeHorizontal > 0{
	image_xscale *= -1
	
	//Inverte o giro de horario para antihorario
	if velocidadeGiro > 0{
		velocidadeGiro *= -1
	}
}
//Inverte a imagem da esquerda direita esquerda
if image_xscale < 0 and velocidadeHorizontal < 0{
	image_xscale *= -1
	
	//Inverte o giro de antihorario para horario
	if velocidadeGiro < 0{
		velocidadeGiro *= -1
	}
}

//Girar a imagem
image_angle += velocidadeGiro

//Colisão na direita
if place_meeting(x + 10, y, objInimigo){
	velocidadeHorizontal = -velocidade
}
if place_meeting(x + 10, y, objInimigoAndando){
	outraInstancia = instance_place(x + 10, y, objInimigoAndando)
	velocidadeHorizontal = -velocidade
	
	outraInstancia.velocidadeHorizontal = outraInstancia.velocidade
}


//Colisão na esquerda 
if place_meeting(x - 10, y, objInimigo){
	velocidadeHorizontal = velocidade
}
if place_meeting(x - 10, y, objInimigoAndando){
	outraInstancia = instance_place(x - 10, y, objInimigoAndando)
	velocidadeHorizontal = velocidade
	
	outraInstancia.velocidadeHorizontal = -outraInstancia.velocidade
}

//Colisão em cima
if place_meeting(x , y - 10, objInimigo){
	 velocidadeVertical = velocidade	
}

if place_meeting(x , y - 10, objInimigoAndando){
	outraInstancia = instance_place(x , y - 10, objInimigoAndando)
	velocidadeVertical = velocidade
	outraInstancia.velocidadeVertical = -outraInstancia.velocidade	
}

//Colisão em baixo
if place_meeting(x , y + 10, objInimigo){
	velocidadeVertical = -velocidade
}
if place_meeting(x , y + 10, objInimigoAndando){
	outraInstancia = instance_place(x , y + 10, objInimigoAndando)
	velocidadeVertical = -velocidade	
	outraInstancia.velocidadeVertical = outraInstancia.velocidade
}
/*
//Jeito de verificação genérico
//Colisao Horizontal
if place_meeting(x + velocidadeHorizontal * 2, y, objInimigo) or place_meeting(x + velocidadeHorizontal * 2, y, objInimigoAndando){
	velocidadeHorizontal *= -1
}

//Colisão Vertical
if place_meeting(x, y + velocidadeVertical * 2, objInimigo) or place_meeting(x, y + velocidadeVertical * 2, objInimigoAndando){
	velocidadeVertical *= -1 
}*/