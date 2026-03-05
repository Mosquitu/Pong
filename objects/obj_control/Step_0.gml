////trocando de modo
//if (keyboard_check_pressed(ord("P")))
//{
//	global.multi = !global.multi;
//}
//iniciando o sistema de detecção do multiplayer
//show_debug_message(global.multi);

if (instance_exists(obj_bola))
{	
	//gol jogador 2
	//se a bola saiu da tela pela esquerda e o gol não estiver sendo computado
	if (obj_bola.x < 0 && !obj_bola.computa_gol)
	{
		//aumenta em 1 gol e computa o gol pra não computar todo frame
		global.gol_p2			+= 1;
		obj_bola.computa_gol	= true;
		
		//reseta a room
		room_restart();
	}
	else if (obj_bola.x > room_width && !obj_bola.computa_gol)
	{
		global.gol_p1	+= 1;
		obj_bola.computa_gol = true;
		
		//reseta a room
		room_restart();
	}
	// Quando a bola volta para dentro da área válida, reseta a flag
    if (obj_bola.x > 0 && obj_bola.x < room_width)
    {
        obj_bola.computa_gol = false;
    }
	if (global.gol_p1 == 5 or global.gol_p2 == 5)
	{
		global.gol_p1	= 0;
		global.gol_p2	= 0;
		room_goto(rm_inicio);
	}
}


show_debug_message(global.gol_p1);
show_debug_message(global.gol_p2);
