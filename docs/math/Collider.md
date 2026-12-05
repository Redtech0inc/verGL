# VerGL/math/Collider
back to package **[math](../math.md)**

## **Method Overview:**
- **[Collider:computeOverlap](#collidercomputeoverlapcollider)**<br>
- **[Collider:fromJson](#colliderfromjsonjsontbl)**<br>
- **[Collider:getBottom](#collidergetbottom)**<br>
- **[Collider:getRefPos](#collidergetrefpos)**<br>
- **[Collider:getRelativeBottom](#collidergetrelativebottom)**<br>
- **[Collider:getRelativeTop](#collidergetrelativetop)**<br>
- **[Collider:getTop](#collidergettop)**<br>
- **[Collider:isCollidingWithCollider](#collideriscollidingwithcollidercollider)**<br>
- **[Collider:isCollidingWithPoint](#collideriscollidingwithpointvector)**<br>
- **[Collider:new2D](#collidernew2drefpostopbottom)**<br>
- **[Collider:new3D](#collidernew3drefpostopbottom)**<br>
- **[Collider:renderBox](#colliderrenderboxbuffercolor)**<br>
- **[Collider:renderOutline](#colliderrenderoutlinebuffercolor)**<br>
- **[Collider:setRefPos](#collidersetrefpospos)**<br>
- **[Collider:toJson](#collidertojsoniscompactindents)**<br>

## Collider:new3D(refPos,top,bottom)

### Description:
this method creates a new 3D Collider<br>

### Parameters:
- **(Vector3)** refPos: this is the reference position and the origin of the collider<br>
- **(Vector3)** top: this is the top pos in reference of the origin (must be above the bottom pos & can be negative)<br>
- **(Vector3)** bottom: this is the bottom pos in reference of the origin (must be blow the top pos & can be negative)<br>

### Returns:
- **(Collider)** colliderObj: the finished collider object which is a box from top vector to bottom vector<br>

### Example:
```lua
local refPos = Vector3.new(5,5,5)
local topPos = Vector3.new(0,0,0) --at 5,5,5 in space
local bottomPos = Vector3.new(2,2,2) --at 7,7,7 in space
local col = Collider:new3D(refPos, topPos, bottomPos)
```
#### Explanation:
in the example above we have a collider whose origin sits at 5,5,5.<br>
its top pos is 0,0,0 away from the origin so it's at 5,5,5<br>
its bottom pos is 2,2,2 away from the origin so it's at 7,7,7<br>
thus creating a collider box of size 3,3,3 (from 5,5,5 to 7,7,7)<br>

### See Also:
- **[Vector3](Vector3)**: a 3 dimensional vector class<br>


## Collider:new2D(refPos,top,bottom)

### Parameters:
- **(Vector2)** refPos: this is the reference position and the origin of the collider<br>
- **(Vector2)** top: this is the top pos in reference of the origin (must be above the bottom pos & can be negative)<br>
- **(Vector2)** bottom: this is the bottom pos in reference of the origin (must be blow the top pos & can be negative)<br>

### Returns:
- **(Collider)** colliderObj: the finished collider object which is a square from top vector to bottom vector sitting on Z:0<br>

### Example:
```lua
local refPos = Vector3.new(5,5)
local topPos = Vector3.new(0,0) --at 5,5 in space
local bottomPos = Vector3.new(2,2) --at 7,7 in space
local col = Collider:new3D(refPos, topPos, bottomPos)
```
#### Explanation:
in the example above we have a collider whose origin sits at 5,5.<br>
its top pos is 0,0 away from the origin so it's at 5,5<br>
its bottom pos is 2,2 away from the origin so it's at 7,7<br>
thus creating a collider box of size 3,3 (from 5,5 to 7,7)<br>

### See Also:
- **[Vector2](Vector2)**: a 2 dimensional vector class<br>


## Collider:setRefPos(pos)

### Description:
this method lets you set the ref pos which is used to reposition the Collider in space<br>

### Parameters:
- **(Vector2|Vector3)** pos: this is the new reference pos (origin of the Collider)<br>

### See Also:
- **[Vector2](Vector2)**: a 2 dimensional vector class<br>
- **[Vector3](Vector3)**: a 3 dimensional vector class<br>


## Collider:getRefPos()

### Description:
this retrieves the reference pos (origin)<br>

### Returns:
- **(Vector3)** refPos: the origin of this the Collider<br>

### See Also:
- **[Vector3](Vector3)**: a 3 dimensional vector class<br>


## Collider:getRelativeTop()

### Description:
this retrieves the top in reference to the origin<br>

### Returns:
- **(Vector3)** refTop: the top in reference to the colliders refPos<br>

### See Also:
- **[Vector3](Vector3)**: a 3 dimensional vector class<br>


## Collider:getRelativeBottom()

### Description:
this retrieves the bottom in reference to the origin<br>

### Returns:
- **(Vector3)** refBottom: the bottom in reference to the colliders refPos<br>

### See Also:
- **[Vector3](Vector3)**: a 3 dimensional vector class<br>


## Collider:getTop()

### Description:
this retrieves the top<br>

### Returns:
- **(Vector3)** top: the top vector of the collider<br>

### See Also:
- **[Vector3](Vector3)**: a 3 dimensional vector class<br>


## Collider:getBottom()

### Description:
this retrieves the bottom<br>

### Returns:
- **(Vector3)** bottom: the bottom vector of the collider<br>

### See Also:
- **[Vector3](Vector3)**: a 3 dimensional vector class<br>


## Collider:isCollidingWithPoint(vector)

### Description:
this method tells you if a point is inside the collision box<br>

### Parameters:
- **(Vector2|Vector3)** vector: the point you want to check for<br>

### Returns:
- **(boolean)** isColliding: is `true` if the point is inside of the colliders collision box<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    if the vector only has x and y then the colliders z is ignored<br>
</p>


## Collider:computeOverlap(collider)

### Description:
this method retrieves a 3 dimensional overlap<br>

### Parameters:
- **(Collider)** collider: another Collider<br>

### Returns:
- **(Vector3)** overlap: the overlap as a 3 dimensional vector<br>

### See Also:
- **[Vector3](Vector3)**: a 3 dimensional vector class<br>


## Collider:isCollidingWithCollider(collider)

### Description:
this method tells you if two colliders collide<br>

### Parameters:
- **(Collider)** collider: this is the other collider object<br>

### Returns:
- **(boolean)** isColliding: `true` if both collision boxes overlap<br>


## Collider:renderBox(buffer, color)

### Description:
this is a debug method that draws a box<br>

### Parameters:
- **(VerGLBuffer|VerGLDepthBuffer|BufferObject)** buffer: the buffer it renders to, can be anything that acts like a buffer (is accepted by VerGLWindow)<br>
- **(number)** color: this is the color the box should be<br>

### See Also:
- **[VerGLBuffer](screen/VerGLBuffer)**: this is a basic buffer class<br>
- **[this](screen/VerGLDepthBuffer)**: is a depth buffer class<br>


## Collider:renderOutline(buffer,color)

### Description:
this is a debug method that draws a outline<br>

### Parameters:
- **(VerGLBuffer|VerGLDepthBuffer|BufferObject)** buffer: the buffer it renders to, can be anything that acts like a buffer (is accepted by VerGLWindow)<br>
- **(number)** color: this is the color the outline should be<br>

### See Also:
- **[VerGLBuffer](screen/VerGLBuffer)**: this is a basic buffer class<br>
- **[this](screen/VerGLDepthBuffer)**: is a depth buffer class<br>


## Collider:toJson(isCompact,indents)

### Description:
this method serializes a Collider into json text<br>

### Parameters:
- **(boolean)** isCompact: if `true` then the output will be as compact as possible<br>
- **(number)** indents: number of indents used for readable formatting when not compact<br>

### Returns:
- **(string)** json: this is the Collider serialized in json format<br>


## Collider:fromJson(jsonTbl)

### Description:
this method reconstructs a Collider from json data<br>

### Parameters:
- **(table)** jsonTbl: this is the unsterilized table from textutils.unserialiseJSON()<br>

### Returns:
- **(Collider)** colliderObj: this is the json data reconstructed into a Collider object<br>

---
back to package **[math](../math.md)**