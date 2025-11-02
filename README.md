# Flocking

This project uses [Processing](https://processing.org/) to make a flocking simulation based on this [paper](https://www.cs.toronto.edu/~dt/siggraph97-course/cwr87/). 

Each boid follows three simple rules:
1. **Collision Avoidance**: avoid collisions with nearby flockmates
2. **Velocity Matching**: attempt to match velocity with nearby flockmates
3. **Flock Centering**: attempt to stay close to nearby flockmates

The implementation also takes advantge of a QuadTree to optimize distance calculations and nearby boids queries.

![image](./flocking_image.png)
