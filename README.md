# Evolution of Flight Game Godot



https://github.com/fedcir/evolution-of-flight-innovation-center



email: acostaa@cafc.uscourts.gov

GitHub: acostaa-cafc



This application is a flight simulator with assets relevant to the U.F. Federal Circuit Court of Appeals, designed for the Evolution of Flight display in the Innovation Corridor.



### Gameplay:

Players can select a plane and map, then fly around using the throttle and joystick, attempting to collect different items relating to court history, then land in the runway, adding themselves to a local leaderboard.



### Simple Update Process:

To add more...



Planes (assets/plane\_models):

* Import the plane as its own scene. 
* Create a Plane\_Class resource file, and fill properties (name, zoom, ray length (how far the nose is from the origin for collisions), etc.) with the plane scene as the mesh. 
* Export the resource file into the Plane\_Class array of the AirplaneHangar node of the airplane\_hangar scene.
* Notes: In order to edit an imported model, clear mesh inheritance by instantiating a new scene, saving, and clearing inheritance from the main node. The plane should be edited to be just above the xz plane, and the wings should be pretty much directly above the origin for better turn "feel."



Maps (scenes/maps):

* Design the map in a new scene. The map needs two runways, and via export in the Runway node, determine one of the runways to be type 0 (takeoff runway) and the other to be type 1 (landing runway). 
* Create a new Map\_Class resource file, and make the starting coords the coordinates of the runway 0. 
* Export the resource file into the Map\_Class array of the AirplaneHangar node of the airplane\_hangar scene.



Collectable/Artifact Types (assets/collectables):

* Import the artifact as its own scene.
* Create a new Collectable\_Class resource file
* When putting a Collectable Nodes into a map, place the desired Collectable\_Class resource file as the Collectable property



### Programming:

The code was written almost entirely in GDScript, and technically there are some GDShader and GLSL elements. The leaderboard database is stored locally on a .db file, and accessed using SQL.









