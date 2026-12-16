class Bullet extends Floater{
  public Bullet(Spaceship theShip){
    myCenterX= theShip.getX();
    myCenterY= theShip.getY();
    myXspeed= theShip.getXspeed();
    myYspeed= theShip.getYspeed();
    myPointDirection=theShip.getPointDirection();
    accelerate(6.0);
  }
  public void show(){
    fill(255,255,0);
    noStroke();
    ellipse((float)myCenterX,(float)myCenterY,8,8);
  }
  public double getX(){
    return myCenterX;
  }
  public double getY(){
    return myCenterY;
  }
}
