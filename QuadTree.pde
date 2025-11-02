int maxCapacity = 4;
int maxDegree = 50;

interface IPosition
{
  public PVector getPosition();
}

class QuadTree<T extends IPosition>
{
  private QuadTree nwTree = null,neTree = null,swTree = null,seTree = null;
  private AABB boundary;
  private ArrayList<T> points;
  int degree;
  
  QuadTree(AABB b)
  {
    boundary = b;
    points = new ArrayList<T>(maxCapacity);
    degree = 0;
  }
  QuadTree(AABB b,int degree)
  {
    boundary = b;
    points = new ArrayList<T>(maxCapacity);
    this.degree = degree;
  }
  
  ArrayList<T> getRange(AABB range)
  {
    if(!boundary.intersects(range)) return new ArrayList<T>(0);
    
    ArrayList<T> found = new ArrayList<T>();
    if(nwTree != null)
    {
      found.addAll(nwTree.getRange(range));
      found.addAll(neTree.getRange(range));
      found.addAll(swTree.getRange(range));
      found.addAll(seTree.getRange(range));
    }
    else
    {
      for(T p : points)
      {
        if(range.contains(p.getPosition())) found.add(p);
      }
    }
    
    return found;
  }
  
  boolean add(T p)
  {
     if(!boundary.contains(p.getPosition()))
     return false;
    
    if(nwTree == null)
    {
        points.add(p);
        if(points.size() >= maxCapacity) subDevide();
        return true;
    }
    else
    {
        if (nwTree.add(p)) return true;
        if (neTree.add(p)) return true;
        if (swTree.add(p)) return true;
        if (seTree.add(p)) return true;
    }     
    return false;
  }
  
  void subDevide()
  {
    if(degree > maxDegree) return;
    
    nwTree = new QuadTree(new AABB(boundary.x                     ,boundary.y                      ,boundary.width / 2,boundary.height / 2),degree+1);
    neTree = new QuadTree(new AABB(boundary.x + boundary.width / 2,boundary.y                      ,boundary.width / 2,boundary.height / 2),degree+1);
    swTree = new QuadTree(new AABB(boundary.x                     ,boundary.y + boundary.height / 2,boundary.width / 2,boundary.height / 2),degree+1);
    seTree = new QuadTree(new AABB(boundary.x + boundary.width / 2,boundary.y + boundary.height / 2,boundary.width / 2,boundary.height / 2),degree+1);
    
    for(T p : points)
    {
      if (nwTree.add(p)) continue;
      if (neTree.add(p)) continue;
      if (swTree.add(p)) continue;
      if (seTree.add(p)) continue;
    }
  }
  
  void draw()
  {
    if(nwTree != null)
    {
      nwTree.draw();
      neTree.draw();
      swTree.draw();
      seTree.draw();
    }
    else
    {
      boundary.draw();
      for(IPosition ip : points)
      {
        PVector p = ip.getPosition();
        point(p.x,p.y);
      }
    }
  }
  
  void update()
  {
    ArrayList<T> moved = getAndRemoveChange();
    for(T m : moved)
    {
      add(m);;
    }
  }
  
  private ArrayList<T> getAndRemoveChange()
  {
    if(nwTree != null)
    {
      ArrayList<T> a = new ArrayList<T>();
      a.addAll(nwTree.getAndRemoveChange());
      a.addAll(neTree.getAndRemoveChange());
      a.addAll(swTree.getAndRemoveChange());
      a.addAll(seTree.getAndRemoveChange());
      return a;
    }
    else
    {
      ArrayList<T> a = new ArrayList<T>(4);
      
      for(int i = points.size() - 1; i >= 0; i--)
      {
        T point = points.get(i);
        if(!boundary.contains(point.getPosition()))
        {
          a.add(point);
          points.remove(i);
        }
      }
      
      return a;
    }
  }
  

}
