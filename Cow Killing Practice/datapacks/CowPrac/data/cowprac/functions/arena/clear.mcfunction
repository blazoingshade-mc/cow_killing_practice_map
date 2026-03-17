# Clear only the arena footprint (no moat) - arena clone provides ground flush with surroundings
# Arena: X -10 to 10, Z 90 to 110, Y 62-80
fill -10 62 90 10 80 110 air
# Remove item entities (flowers, seeds, cow drops) from previous round
kill @e[type=item,x=-10,y=62,z=90,dx=20,dy=18,dz=20]
