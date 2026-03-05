//velocidades da bola
vel		= 2;
max_vel = 15;

//começando parado
speed = 0;

//aleatoriezando a direção que a bola irá começar
randomise()

//indo pra uma direção aleatória
direction = choose(45, 135, 225, 315);

//variavel para computar o gol
computa_gol = 0;

//iniciando o alarme para tocar em 1 segundo
alarm[0] = 60;