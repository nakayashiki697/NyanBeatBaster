String[] stageData = new String[3];

class Stage { //ステージ描画用の親クラス

  float x;
  float y;
  int size;
  int structure;
  int i;
  float baseY;
  Stage() {
    x = 1200;
    y = height / 2;
    structure = 0;
  }

  void display() {
    point(x, y);
  }
}
