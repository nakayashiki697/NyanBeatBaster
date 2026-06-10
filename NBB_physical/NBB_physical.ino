void setup() {
  Serial.begin(9600);
  pinMode(6, OUTPUT);
  pinMode(7, INPUT);
  pinMode(8, OUTPUT);
  pinMode(9, INPUT);
  pinMode(10, OUTPUT);
  pinMode(11, INPUT);
}

void loop() {
  int r = 0;
  int b = 0;
  int bl = 0;
  digitalWrite(8, HIGH);
  while(digitalRead(9) != HIGH){
    r++;
  }
  digitalWrite(10, HIGH);
  while(digitalRead(11) != HIGH){
    b++;
  }
  digitalWrite(6, HIGH);
  while(digitalRead(7) != HIGH){
    bl++;
  }

  delayMicroseconds(500);

  if(r > 11){
    Serial.write('U');
  }
  if(b > 11){
    Serial.write('D');
  }
  if(bl > 13){
    Serial.write('E');
    delay(80);
  }
  

  digitalWrite(8, LOW);
  digitalWrite(10, LOW);
  digitalWrite(6, LOW);

  delay(10);
}
