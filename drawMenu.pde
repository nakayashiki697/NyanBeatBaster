int mode = 0; //難易度(0~2)値が大きいほど難しい
void drawMenu() { //難易度選択画面

  fill(255);
  textSize(120);
  text("Game Mode", width / 2, height / 2 - 300);
  textSize(100);
  text("E A S Y", width / 2, height / 2 - 100);
  text("N O R M A L", width / 2, height / 2);
  text("H A R D", width / 2, height / 2 + 100);

  drawCat(width / 2 - 100 * (mode % 2 + 1) - 150, height / 2 + (mode - 1) * 100);
}
