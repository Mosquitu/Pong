//movimentação
var _up, _down;
_up		= keyboard_check(ord("W"));
_down	= keyboard_check(ord("S"));

//indo pra cima e pra baixo
y += (_down - _up) * vel;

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