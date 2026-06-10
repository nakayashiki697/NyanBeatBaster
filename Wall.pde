class Wall extends Stage {
  Wall(int cy) { //壁の初期位置
    x = 1200;
    y = cy;
    structure = 1; //壁か敵かを識別する値
  }

  void display() { //壁の描画
    fill(0, 255, 255);
    rect(x, y, 100, 100);
    rect(x, y, 80, 80);
  }
}
