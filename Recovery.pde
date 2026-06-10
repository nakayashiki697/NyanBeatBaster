PImage donut;
class Recovery extends Stage {
  Recovery(float cx, float cy) {
    x = cx; //敵の出現位置の設定
    y = cy;
    size = 100;
    structure = 2;
    baseY = y;
    i = (int)random(0, 9);
  }

  void display() { //敵の描画
    donut.resize(100, 0);
    image(donut, x, y);
  }
}
