int stageCursor = 0; //演奏している譜面の位置
int catY = 0; //キャラクターのY座標
int catX = 200; //キャラクターのX座標
int score = 0; //スコア
int highscore;
int timeE = 0; //敵を表示するタイミング
boolean shot = false; //弾を撃ったかどうか
boolean fin = false; //演奏が終わったかどうか
ArrayList<Stage> enemy = new ArrayList<Stage>(); //敵の位置データ
ArrayList<Gun> guns = new ArrayList<Gun>();
int removeCountG = 0;
int removePointG = 0;
int removeCountE = 0;
int removePointE = 0;

void drawStage() {
  hitOrNot(); //あたり判定
  drawCat(catX, height / 2 + catY); //キャラ描画
  drawHP(catX, height / 2 + catY);
  drawScore(1300, 50);
  drawGun(); //弾丸描画
  drawEnemy(); //譜面描画

  shot = false;
}

void drawScore(int x, int y) {
  fill(255);
  textSize(80);
  text("SCORE :", x - 100, y);
  text(score, x + 150, y);
}
void drawHighScore(int x, int y) {
  fill(255);
  textSize(80);
  text("HIGHSCORE :", x - 150, y);
  text(highscore, x + 150, y);
}
void hitOrNot() {//攻撃があたったか
  for (int i=0; enemy.size() > i; i++) {
    for (int j=0; guns.size() > j; j++) {
      if (enemy.get(i).structure == 1 && guns.get(j).x - enemy.get(i).x >= 0 && guns.get(j).x - enemy.get(i).x <= 10 && guns.get(j).y < enemy.get(i).y + enemy.get(i).size / 2 && guns.get(j).y > enemy.get(i).y - enemy.get(i).size / 2) {
        removePointG = 10 * removePointG + j; //消す銃弾のリストの位置を記録
        removeCountG++;
        removePointE = 10 * removePointE + i;
        removeCountE++;
      }
    }
  }
  for (int i=0; removeCountG>i; i++) {
    guns.remove(removePointG % 10);
    removePointG = (removePointG - removePointG % 10) / 10;
  }
  for (int i=0; removeCountE>i; i++) {
    enemy.remove(removePointE % 10);
    removePointE = (removePointE - removePointE % 10) / 10;
    score += 100;
  }
  removeCountG = 0;
  removePointG = 0;
  removeCountE = 0;
  removePointE = 0;
  //敵にあたったか
  if (enemy.size() > 0) {
    for (int i=enemy.size() - 1; i >= 0; i--) {
      if (catX - enemy.get(i).x >= -10 && catX - enemy.get(i).x <= 10 && height / 2 + catY < enemy.get(i).y + enemy.get(i).size / 2 && height / 2 + catY > enemy.get(i).y - enemy.get(i).size / 2) {
        if (enemy.get(i).structure == 1) {
          HP -= 25;
          effect.play4();
        } else if (enemy.get(i).structure == 2 && HP < 50) {
          HP += 5;
          effect.play5();
        }
        enemy.remove(i);
      }
    }
  }
}

void drawGun() {
  if (shot == true) {
    guns.add(new Gun(catX + 50, height / 2 + catY, 10));
  }
  for (int i=guns.size() - 1; i>=0; i--) {
    guns.get(i).shoot();
    guns.get(i).display();
    if (guns.get(i).x > width) {
      guns.remove(i);
    }
  }
}
void drawEnemy() {//敵を描画
  for (int i = 0; i < enemy.size(); i++) {
    if (music.getCurrentTime()<45)
    {
      // 振幅を計算
      float amplitudeX = music.players[2].mix.level() * 30;  // X方向の振幅
      float amplitudeY = music.players[2].mix.level() * 200; // 振幅を調整
      // X方向の移動（常に右から左に動く）
      enemy.get(i).x -= amplitudeX;

      // 初期位置を中心に上下に振動
      float baseY = enemy.get(i).baseY; // 各敵の基準位置
      enemy.get(i).y = baseY +amplitudeY;
    } else
    {
      // 振幅を計算
      float amplitudeX = music.players[2].mix.level() * 30;  // X方向の振幅
      float amplitudeY = music.players[2].mix.level() * 800; // 振幅を調整
      // X方向の移動（常に右から左に動く）
      enemy.get(i).x -= amplitudeX;

      // 初期位置を中心に上下に振動
      float baseY = enemy.get(i).baseY; // 各敵の基準位置
      enemy.get(i).y = baseY +amplitudeY;
    }
  }

  if (enemy.size() > 0 && enemy.get(0).x <= 0) { //左端についたら削除
    enemy.remove(0);
  }

  for (int i=0; i<enemy.size(); i++) { //敵描画
    enemy.get(i).display();
  }

  if (2 * stageCursor < stageData[mode].length()) { //データの読み取り
    if (timeE > 20) {
      if (stageData[mode].charAt(2 * stageCursor) == 'e') {
        enemy.add(new Enemy((int)random(width / 2, width + 1), (int)random(100, height - 99)));
      }
      if (stageData[mode].charAt(2 * stageCursor) == 'p') {
        enemy.add(new Recovery((int)random(width / 2, width + 1), (int)random(100, height - 99)));
      }
      stageCursor ++;
      timeE = 0;
    }
    timeE++;
  } else {
    if (enemy.size() == 0) { //演奏の終了を検知
      fin = true;
    }
  }
}
