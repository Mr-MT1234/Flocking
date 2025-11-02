
class AABB
{
  float x, y, width, height;
  
  public AABB(float x,float y ,float w,float h)
  {
    this.x = x;
    this.y = y;
    this.width = w;
    this.height = h;
  }
  
  
  public boolean intersects(AABB o)
  { 
    return contains(o.x,o.y) || contains(o.x + o.width,o.y) || contains(o.x,o.y + o.height) || contains(o.x + o.width,o.y + o.height)
        || o.contains(x,y) || o.contains(x + width,y) || o.contains(x,y + height) || o.contains(x + width,y + height);
  }
  public boolean contains(PVector o)
  {
    return contains(o.x,o.y);
  }
  
  public boolean contains(float ox,float oy)
  {
    float minX = x, maxX = x + width;
    float minY = y, maxY = y + height;
    
    return minX <= ox && maxX >= ox && minY <= oy && maxY >= oy;
  }
  
  public void draw()
  {
    rect(x,y,width,height);
  }
}
