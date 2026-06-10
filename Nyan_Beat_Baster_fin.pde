//Nyan Beat Baster //<>//
//Base Program
import  processing.serial.*;
int gameFrame = 0; //ゲーム画面を操作するための変数。
int HP = 50; //自機のHP
int input;
PImage clear;
Serial serial;
Music music;
Effect effect;
void setup() {
  size(1600, 1000);
  textAlign(CENTER, CENTER); //テキスト、図形の描画が中心に変換してある
  rectMode(CENTER);
  imageMode(CENTER);
  stageData[1] = "b,e,b,p,e,b,e,b,,b,e,b,e,p,b,e,b";//ステージのデータ。bは空白、eは敵、pは回復。敵はうち落とさないといけなくて、壁はよけないといけない
  stageData[0] = "e,b,e,b,e,p,b,e,b,b,e,p,b,e,b,p,e,b,e,b,e,p,b,e,b,p,e,b,e,b,e,p,b,e,b,p,e,b,e,b,e,p,b,e,b,p,e,b,e,b,e,p,b,e,b,p,e,b,e,b,e,p,b,e,b,p,e,b,e,b,e,p,b,e,b,p,e,b,e,b,e,p,b,e,b,p,e,b,e,b,e,p,b,e,b";//ステージのデータ。bは空白、eは敵、pは回復。敵はうち落とさないといけなくて、壁はよけないといけない
  stageData[2] = "e,b,e,b,e,p,b,e,b,p,b,b,e,p,e,e,b,e,b,e,p,b,e,b,p,e,b,e,b,e,p,b,e,b,p,e,b,e,b,e,p,b,e,b,p,e,b,e,b,e,p,b,e,b,p,e,b,e,b,e,p,b,e,b,p,e,b,e,b,e,p,b,e,b,p,e,b,e,b,e,p,b,e,b,p,e,b,e,b,e,p,b,e,b,p,e,b,e,b,e,p,b,e,b,p,e,b,e,b,e,p,b,e,b,p,e,b,e,b,e,p,b,e,b,p,e,b,e,b,e,p,b,e,b,p,e,b,e,b,e,p,b,e,b,p,e,b,e,b,e,p,b,e,b";//ステージのデータ。bは空白、eは敵、pは回復。敵はうち落とさないといけなくて、壁はよけないといけない
  planet[0] = loadImage("earth.PNG");
  planet[1] = loadImage("venus.PNG");
  planet[2] = loadImage("saturn.PNG");
  planet[3] = loadImage("mars.PNG");
  planet[4] = loadImage("jupitor.PNG");
  planet[5] = loadImage("neptune.PNG");
  planet[6] = loadImage("pluto.PNG");
  planet[7] = loadImage("mercury.PNG");
  planet[8] = loadImage("uranus.PNG");
  donut = loadImage("donut.PNG");
  clear = loadImage("nyancat.png");
  parapara[0]=loadImage("neko.png");
  parapara[1]=loadImage("neko2.png");
  parapara[2]=loadImage("neko3.png");
  parapara[3]=loadImage("neko4.png");
  parapara[4]=loadImage("neko5.png");
  parapara[5]=loadImage("neko6.png");
  serial = new Serial( this, Serial.list()[0], 9600 );
  img=loadImage("tama.PNG");
  String[] lines = loadStrings("count.txt");
  if (lines != null ) {
    highscore = int(lines[0]);
  }

  minim = new Minim(this);
  effect = new Effect(minim);
  String[] tracks1 = { "Nyan Cat! [Official].mp3", "a001.mp3", "Nightcore  Fly Away.mp3"};
  music = new Music(this, tracks1);
  fft = new FFT(music.players[0].bufferSize(), music.players[0].sampleRate());
  fft2 = new FFT(music.players[2].bufferSize(), music.players[0].sampleRate());
  music.play(0);
  for (int i=0; i<30; i++) {
    star[0][i] = (int)random(0, width);
    star[1][i] = (int)random(0, height);
  }
}

void draw() {
  background(0, 0, 100); //背景。紺色。

  if (gameFrame == 0) {
    drawBack();
    drawTitle(); //タイトル画面
    delay(10);
  } else if (gameFrame == 1) {
    drawMenu(); //難易度選択画面
    music.stop();
    music.play(1);
    delay(10);
    score = 0;
  } else if (gameFrame == 2) {
    delay(10);
    drawStage(); //プレイ画面
    drawBack2();
    music.stop();
    music.play(2);
    if (HP <= 0) { //HPが0になると、GAMEOVERの画面に切り替わる
      gameFrame = 3;
      music.stop();
    }
    if (fin == true && HP > 0) { //HPが0以上で演奏が終了するとCLEAR
      gameFrame = 4;
      music.stop();
      effect.play6();
      if (highscore<score)
      {
        String[] lines = new String[1];
        lines[0] = str(score);
        saveStrings("count.txt", lines);
        highscore = score;
      }
    }
  } else if (gameFrame == 3) { //GAMEOVER
    fill(255);
    textSize(200);
    text("GAMEOVER...", width / 2, height / 2);
    drawScore(width / 2, height / 2 + 200);
  } else if (gameFrame == 4) { //GAMECLEAR
    background(0, 52, 102);
    image(clear, width/2, height/2);
    fill(255);
    textSize(200);
    text("GAMECLEAR!", width / 2, height / 8);
    drawScore(width / 2, height / 2 + 400);
    drawHighScore(width / 2, height / 2 + 300);
  }
}
void serialEvent(Serial port) {
  input = port.read();
  if (input == 'E') { //画面切り替えをENTERで行う
    effect.play1();
    if (gameFrame < 2) {
      gameFrame++;
    } else if (gameFrame > 2) {
      gameFrame = 0;
    }
  }
  if (gameFrame == 1) {
    if (input == 'U') { //上下キーで難易度選択
      effect.play2();
      mode = (mode + 2) % 3;
    }
    if (input == 'D') {
      effect.play2();
      mode = (mode + 1) % 3;
    }
  } else if (gameFrame == 2) { //sキーで弾を撃つ
    if (input == 'E') {
      effect.play3();
      shot = true;
    }
    if (input == 'U') { //上下キーで移動
      catY -= 15;
    }
    if (input == 'D') {
      catY += 15;
    }
  }
}
void keyPressed() {
  if (keyCode == ENTER) { //画面切り替えをENTERで行う
    effect.play1();
    if (gameFrame < 2) {
      gameFrame++;
    } else if (gameFrame > 2) {
      gameFrame = 0;
    }
  }
  if (gameFrame == 1) {
    if (keyCode == UP) { //上下キーで難易度選択
      effect.play2();
      mode = (mode + 2) % 3;
    }
    if (keyCode == DOWN) {
      effect.play2();
      mode = (mode + 1) % 3;
    }
  } else if (gameFrame == 2) { //sキーで弾を撃つ
    if (key == 's') {
      effect.play3();
      shot = true;
    }
    if (keyCode == UP) { //上下キーで移動
      catY -= 15;
    }
    if (keyCode == DOWN) {
      catY += 15;
    }
  }
}
