//colisão horizontal com as duas raquetes
if (place_meeting(x + hspeed, y, obj_player1) or place_meeting(x + hspeed, y, obj_player2))
{
	//mudando a direção e tocando e som
    hspeed = -hspeed;
    audio_play_sound(snd_quicar,-1,-1);
    
	//comparando a velocidade com a velocidade maxima
    if (abs(hspeed) < max_vel)
	{	
		//se caso a velocidade for menor do que a velocidade maxima usada
		//a velocidade aumenta
        hspeed *= 1.1;
	}
}

//colisão vertical com as duas raquetes
if (place_meeting(x, y + vspeed, obj_player1) or place_meeting(x, y + vspeed, obj_player2))
{
	//mudando a direção
    vspeed = -vspeed;
}

//colisão teto/chão
if (place_meeting(x, y + vspeed, obj_colisor))
{
    vspeed = -vspeed;
	audio_play_sound(snd_quicar,-1,-1);
}

//mover
x += hspeed;
y += vspeed;