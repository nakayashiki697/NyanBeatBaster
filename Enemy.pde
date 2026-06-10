PImage planet[] = new PImage[9];
class Enemy extends Stage {
  Enemy(float cx, float cy) {
    x = cx; //敵の出現位置の設定
    y = cy;
    size = 100;
    structure = 1;
    i = (int)random(0, 9);
    baseY = y;
  }

  void display() { //敵の描画
    planet[i].resize(150, 0);
    image(planet[i], x, y);
  }
}
