import ddf.minim.analysis.*;
import ddf.minim.*;
Minim minim;
FFT fft;
FFT fft2;
int fftSize;
float radious = 300;
int[][] star = new int[2][30];
//オーディオスペクトラムのwedサイトを参考に作成した。
void drawBack() {
  for (int i=0; i<30; i++) {
    strokeWeight((int)random(5, 10));
    stroke(255);
    point(star[0][i], star[1][i]);
    star[0][i] = (star[0][i] - 5 + width) % width;
  }
  strokeWeight(3);
  fft.forward(music.players[0].mix);
  for (int i=0; i<fft.specSize(); i+= 2) {
    float angle = +map(i, 0, fft.specSize(), 0, 2*PI) ; //放射状に伸びる線を0～2πの間に描写
    float len = fft.getBand(i);
    stroke(255);
    line((radious - len) * cos(angle) + width / 2, (radious - len) * sin(angle) + height / 2, (radious + len) * cos(angle) + width / 2, (radious + len) * sin(angle) + height / 2);
  }
}
void drawBack2() {
  for (int i=0; i<30; i++) {
    strokeWeight((int)random(5, 10));
    stroke(255);
    point(star[0][i], star[1][i]);
    star[0][i] = (star[0][i] - 5 + width) % width;
  }
  strokeWeight(3);
  fft2.forward(music.players[2].mix);
  for (int i=0; i<fft.specSize(); i+= 2) {
    float angle = +map(i, 0, fft2.specSize(), 0, 2*PI) ; //放射状に伸びる線を0～2πの間に描写
    float len = fft2.getBand(i);
    stroke(255);
    line((radious - len) * cos(angle) + width / 2, (radious - len) * sin(angle) + height / 2, (radious + len) * cos(angle) + width / 2, (radious + len) * sin(angle) + height / 2);
  }
}
