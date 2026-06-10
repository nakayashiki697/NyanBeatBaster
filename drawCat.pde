int animeFrameCat = 0;
int timeC = 0; //画像変化のタイミング
PImage [] parapara=new PImage[6];
void drawCat(int x, int y) {
  if (animeFrameCat == 0) { //猫のアニメーション 本来は画像が入る
    image(parapara[0], x, y, 350, 300);
  }
  if (animeFrameCat == 1) {
    image(parapara[1], x, y, 350, 300);
  }
  if (animeFrameCat == 2) {
    image(parapara[2], x, y, 350, 300);
  }
  if (animeFrameCat == 3) {
    image(parapara[3], x, y, 350, 300);
  }
  if (animeFrameCat == 4) {
    image(parapara[4], x, y, 350, 300);
  }
  if (animeFrameCat == 5) {
    image(parapara[5], x, y, 350, 300);
  }
  if (timeC < 2) {
    timeC ++;
  } else {
    animeFrameCat = (animeFrameCat + 1) % 6; //コマ送りする(変数が0~5でぐるぐるする)
    timeC = 0;
  }
}

void drawHP(int x, int y)
{
  fill(255);
  textSize(80);
  text(HP, 250, 50);
  text("HP :", 100, 50);
  fill(0, 255, 0);
  noStroke();
  rect(x - 50 + HP*2 / 2, y - 110, HP*2, 15);
  noFill();
  stroke(255);
  rect(x, y - 110, 100, 15);
}
