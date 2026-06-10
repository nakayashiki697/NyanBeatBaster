import ddf.minim.*;
//効果音が一回なるともう2度と鳴らなくなるバグが起きたのでchatGPTに修正してもらった。
class Effect {
  Minim minim;
  AudioPlayer effect1, effect2, effect3, effect4, effect5, effect6, effect7;
  Effect(Minim minim) {
    this.minim = minim;
    effect1 = minim.loadFile("決定ボタンを押す31.mp3");
    effect2 = minim.loadFile("カーソル移動5.mp3");
    effect3 = minim.loadFile("拳銃を撃つ.mp3");
    effect4 = minim.loadFile("軽いキック2.mp3");
    effect5 = minim.loadFile("回復魔法1.mp3");
    effect6 = minim.loadFile("HitPaw Joiner Audio.mp3");
  }
  void play1() {
    playSound(effect1);
  }
  void play2() {
    playSound(effect2);
  }
  void play3() {
    playSound(effect3);
  }
  void play4() {
    playSound(effect4);
  }
  void play5() {
    playSound(effect5);
  }
  void play6() {
    playSound(effect6);
  }
  void play7() {
    playSound(effect7);
  }
  private void playSound(AudioPlayer sound) {
    sound.rewind(); // Always rewind to allow immediate replay
    sound.play();
  }
  void closeAll() {
    effect1.close();
    effect2.close();
    effect3.close();
    effect4.close();
    effect5.close();
    effect6.close();
    effect7.close();
    minim.stop();
  }
}
