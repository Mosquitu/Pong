//me desenhando
draw_self();

//pegando o alinhamento inicial
var _meu_halign, _meu_valign
_meu_valign = draw_get_valign();
_meu_halign = draw_get_halign();

//escrevendo no botão
draw_set_font(fnt_1);

//setando a cor da fonte
draw_set_colour(c_black);

//alinhando o texto
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

//escrevendo no botão
draw_text(x, y, info);

//resetando o alinhamento
draw_set_halign(_meu_halign);
draw_set_valign(_meu_valign);
	
//voltando a cor pro padrão
draw_set_colour(c_white);

//voltando a fonte pro padrão
draw_set_font(-1);