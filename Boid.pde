
float maxSpeed = 200;
float eyeReach = 100;
float eyeReachSq = eyeReach * eyeReach;
float fov = 270;
float cosFov = cos(fov);
float agility = 20;

interface IBoid extends IPosition
{
  public void update(ArrayList<IBoid> boids,ArrayList<EvilBoid> evils);
  public void move();
  public void draw();
  public PVector getVelocity();
}

class Boid implements IBoid
{
  PVector position;
  PVector vel;
  
  Boid(PVector position, float angle)
  {
    this.position = position;
    this.vel = new PVector(cos(angle),sin(angle));
  }
  
  public PVector getPosition() {return position; }
  public PVector getVelocity() {return vel; }
  
  public void update(ArrayList<IBoid> others,ArrayList<EvilBoid> evils)
  {
    PVector change = new PVector();
    change.add(Cohesion(others).mult(1));
    change.add(Alignment(others).mult(1));
    change.add(Separation(others).mult(1));
    
    
    change.normalize().mult(agility);
    
    vel.add(change).normalize().mult(maxSpeed);
   
  }
  
  PVector Cohesion(ArrayList<IBoid> others)
  {
    PVector median = new PVector();
    float num = 0;
    
    for(IBoid b : others)
    {
      if(b != this)
      {
        if(isValid(this,b))
        {
          median.add(b.getPosition());
          num++;
        }
      }
    }
    if(num != 0)
    {
      median.div(num);
      return median.sub(position).normalize();
    }
    else
    {
     median.set(0,0);
     return median;
    }
   }
  PVector Alignment(ArrayList<IBoid> others)
  {
    PVector median = new PVector();
    float num = 0;
    
    for(IBoid b : others)
    {
      if(b != this)
      {
        if(isValid(this,b))
        {
          median.add(b.getVelocity());
          num++;
        }
      }
    }
    if(num != 0)
    {
      median.div(num);
      return median.normalize();
    }
    else
    {
       median.set(vel);
       return median;
    }
  }
  PVector Separation(ArrayList<IBoid> others)
  {
    PVector median = new PVector();
    float num = 0;
    
    for(IBoid b : others)
    {
      if(b != this)
      {
        if(isValid(this,b))
        {
          median.add(PVector.sub(position,b.getPosition()).normalize().mult((1 / distSq(position,b.getPosition()))));
          num++;
        }
      }
    }
    if(num != 0)
    {
      median.div(num);
      return median.normalize();
    }
    else
    {
       median.set(0,0);
       return median;
    }
  }
  
  private PVector Escape(ArrayList<EvilBoid> evils)
  {
    PVector median = new PVector();
    int n = 0;
    for(EvilBoid b : evils)
    {
      if(distSq(position,b.getPosition()) < eyeReachSq)
      {
        PVector toDanger = PVector.sub(position,b.getPosition()).normalize();
        PVector p = new PVector(-toDanger.y,toDanger.x).mult(((toDanger.x * vel.y) - (toDanger.y * vel.x)) >= 0 ? 1 : -1).mult(abs(PVector.dot(toDanger,vel)));
        median.add(p);
        n++;
      }
    }
    
    if(n != 0)
      return median.div(n);
    else
      return median;
      
  }
  
  private PVector Dodge()
  {
    return new PVector();
  }
  
  public void move()
  {
    position.add(PVector.div(vel,frameRate));
    
    if(position.x > width)
      position.x = 0;
    else if(position.x < 0)
      position.x = width;
    if(position.y > height)
      position.y = 0;
    else if(position.y < 0)
      position.y = height;
  }
  
  public void draw()
  {
    float s1 = 10, s2 = 4;
    
    PVector velocity = vel;
    
    PVector prep = new PVector(velocity.y / maxSpeed,-velocity.x / maxSpeed);
    
    fill(255);
    noStroke();
    
    beginShape();
    
    vertex(position.x + velocity.x / maxSpeed * s1,position.y + velocity.y / maxSpeed * s1);
    vertex(position.x - velocity.x / maxSpeed * s2 - prep.x * s2 ,position.y - velocity.y / maxSpeed  * s2 - prep.y * s2);
    vertex(position.x - velocity.x / maxSpeed * s2 + prep.x * s2,position.y - velocity.y / maxSpeed * s2 + prep.y * s2);
    
    endShape();
  }
}

public class EvilBoid
{
  private PVector position;
  
  EvilBoid(PVector p) {position = p;}
  
  public void move()
  {
    
  }
  public void draw()
  {
    fill(255,0,0);
    noStroke();
    circle(position.x,position.y,30);
  }
  
  public PVector getPosition(){return position;}
}


boolean isValid(IBoid b1,IBoid b2)
{
  PVector nV = b1.getVelocity().normalize(new PVector());
  PVector nE = PVector.sub(b2.getPosition(),b1.getPosition()).normalize();
  return nV.dot(nE) < cosFov && distSq(b1.getPosition(), b2.getPosition()) < eyeReachSq;
}

float distSq(PVector p1,PVector p2) 
{
  float x = p1.x - p2.x;
  float y = p1.y - p2.y;
  return x * x + y * y; 
}
