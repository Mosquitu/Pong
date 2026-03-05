draw_set_font(fnt_1);  // fonte que você criou
draw_set_color(c_white);   // cor do texto

// pontuação do jogador 1
draw_text(room_width/4, 32, string(global.gol_p1));

// pontuação do jogador 2
draw_text(room_width*3/4, 32, string(global.gol_p2));

draw_set_font(-1);  // fonte que você criou
draw_set_color(c_white);   // cor do texto