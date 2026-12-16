Spaceship bob;
Star[] nightSky = new Star[200];
ArrayList <Asteroid> rocks = new ArrayList<Asteroid>();
ArrayList <Bullet> shots= new ArrayList<Bullet>();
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
  for(int i=0;i<shots.size();i++){
    shots.get(i).move();
    shots.get(i).show();
  }
  for ( int i=0; i<shots.size(); i++){
    for( int j=0;j<rocks.size();j++){
      float d = dist((float) shots.get(i).getX(),(float)shots.get(i).getY(),(float)rocks.get(j).getX(),(float)rocks.get(j).getY());
      if (d<20){
        rocks.remove(j);
        shots.remove(i);
        i--;
        break;
      }
    }
  }
}
public void keyPressed(){
  if (key=='a'){
    bob.turn(-10);
  } else if (key=='d'){
    bob.turn(10);
  } else if (key=='w'){
    bob.accelerate(0.2);
  } else if (key=='h'){
    bob.hyperspace();
  } else if (key==' '){
    shots.add(new Bullet(bob));
  }
}
