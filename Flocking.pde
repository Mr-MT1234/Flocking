QuadTree<IBoid> qt;
int BoidNumber = 500;
int lastTime;
float delta;

ArrayList<EvilBoid> evils = new ArrayList<EvilBoid>();

ArrayList<IBoid> boids = new ArrayList<IBoid>(BoidNumber);

void setup()
{
  size(1280 , 720);
  for(int i = 0; i < BoidNumber; i++) boids.add(new Boid(new PVector(random(0,width),random(0,height)),random(0,360)));
  lastTime = millis();
  delta = 1.0 / 60;
  /*for(int x = 0; x < 50;x++)
  {
     for(int y = 0; y < 20;y++)
     {
       if(x == 0 || x == 50 - 1 || y == 0 || y == 20 - 1)
        evils.add(new EvilBoid(new PVector(map(x,0,50 - 1,0,width),map(y,0,20 - 1,0,height))));
     }
  }*/
}

void draw()
{
  background(0);
  int now = millis();
  delta = 1000.0 / (now - lastTime);
  lastTime = now;
  
  qt = new QuadTree<IBoid>(new AABB(0,0,width,height));
  for(IBoid b : boids) qt.add(b);
  
  for(EvilBoid e : evils)
  {
    e.move();
    e.draw();
  }
  
  AABB box = new AABB(0, 0, 2*eyeReach, 2*eyeReach);
  for(IBoid b : boids)
  {
    box.x = b.getPosition().x - eyeReach;
    box.y = b.getPosition().y - eyeReach;
    
    b.update(qt.getRange(box),evils);
  }
  
  fill(255);
  for(IBoid b : boids)
  {
    b.move();
    b.draw();
  }
  
  println(frameRate);
}
