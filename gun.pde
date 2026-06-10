PImage img;
class Gun
{
  float x;//弾の位置
  float y;
  float speed;//弾の速さ
  Gun(float x, float y, float speed)//初期化
  {
    this.x = x;
    this.y = y;
    this.speed = speed;
  }
  void shoot()
  {
    x += speed;
  }
  void display()//描画
  {
    img.resize(5, 0);
    image(img, x, y, 80, 80);
  }
}
