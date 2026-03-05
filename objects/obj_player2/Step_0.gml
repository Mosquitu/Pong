//só pode ser controlado por outro jogador
//se o modo multiplayer estiver ativo
if (global.multi == true)
{
	//zerando a velocidade 
	vspeed = 0;
	//controles do player 2
	//movimentação
	var _up, _down;
	_up		= keyboard_check(ord("I"));
	_down	= keyboard_check(ord("K"));
	
	//indo pra cima e pra baixo
	y += (_down - _up) * vel;
}
else
{
	//indo na mesma velocidade da bola
	vspeed = obj_bola.vspeed
	
	//limitando as velocidades
	if (vspeed >= vel)
	{
		vspeed = vel;	
	}
	if (vspeed <= -vel)
	{
		vspeed = -vel;	
	}
}

//impedindo o player de sair da tela
//impedindo de sair por baixo
if (y > room_height - sprite_height/2)
{
	y = room_height - sprite_height/2;
}
//impedindo de sair por cima
if (y < sprite_height/2)
{		
	y = sprite_height/2;
}