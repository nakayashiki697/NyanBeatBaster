import ddf.minim.*;
import ddf.minim.analysis.*;
//音楽データを配列に管理する方法についてchatGPTを利用した。
class Music {
  Minim minim;
  AudioPlayer[] players; // 音楽データの配列
  int currentTrackIndex; // 現在再生中のトラックのインデックス

  // コンストラクタ
  Music(PApplet app, String[] fileNames) {
    minim = new Minim(app);
    players = new AudioPlayer[fileNames.length];
    for (int i = 0; i < fileNames.length; i++) {
      players[i] = minim.loadFile(fileNames[i]); // 音楽ファイルをロード
    }
    currentTrackIndex = -1; // 初期値は何も再生していない状態
  }

  // 曲を再生
  void play(int index) {
    if (index >= 0 && index < players.length) {
      if (currentTrackIndex != -1 && players[currentTrackIndex].isPlaying()) {
        players[currentTrackIndex].pause(); // 現在再生中の曲を停止
      }
      currentTrackIndex = index;
      players[currentTrackIndex].play();
    }
  }
  // 曲を停止
  void stop() {
    if (currentTrackIndex != -1 && players[currentTrackIndex].isPlaying()) {
      players[currentTrackIndex].pause();
    }
  }
  // 再生時間の取得
  float getCurrentTime() {
    if (currentTrackIndex != -1) {
      return players[currentTrackIndex].position() / 1000.0; // ミリ秒を秒に変換
    }
    return 0;
  }
  // 終了処理
  void close() {
    for (AudioPlayer player : players) {
      player.close();
    }
    minim.stop();
  }
}
