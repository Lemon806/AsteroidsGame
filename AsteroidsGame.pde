Spaceship bob;
Star[] nightSky = new Star[200];
ArrayList <Asteroid> rocks = new ArrayList<Asteroid>();
public void setup() 
{
  size(500,500);
  bob= new Spaceship();
  for (int i=0;i<nightSky.length;i++){
    nightSky[i]=new Star();
  }
  for (int i=0;i<10;i++){
    rocks.add(new Asteroid());
  }
}
public void draw() 
{
  background(0);
  for (int i=0;i<nightSky.length;i++){
    nightSky[i].show();
  }
  bob.move();
  bob.show();
  for (int i=0;i<rocks.size();i++){
    rocks.get(i).move();
    rocks.get(i).show();
    float d =dist((float)bob.getX(),(float)bob.getY(),(float)rocks.get(i).getX(),(float)rocks.get(i).getY());
    if (d<20){
      rocks.remove(i);
      i--;
    }
  }
}
public void keyPressed()
{
  if (key=='a'){
    bob.turn(-10);
  } else if (key=='d'){
    bob.turn(10);
  } else if (key=='w'){
    bob.accelerate(0.2);
  } else if (key=='h'){
    bob.hyperspace();
  }
}
