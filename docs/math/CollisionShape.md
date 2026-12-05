# VerGL/math/CollisionShape
back to package **[math](../math.md)**

## **Method Overview:**
- **[CollisionShape:addCollider](#collisionshapeaddcollidercollider)**<br>
- **[CollisionShape:clear](#collisionshapeclear)**<br>
- **[CollisionShape:fromJson](#collisionshapefromjsonjsontbl)**<br>
- **[CollisionShape:isCollidingWithCollider](#collisionshapeiscollidingwithcollidercollider)**<br>
- **[CollisionShape:isCollidingWithCollisionShape](#collisionshapeiscollidingwithcollisionshapeshape)**<br>
- **[CollisionShape:isCollidingWithPoint](#collisionshapeiscollidingwithpointvector)**<br>
- **[CollisionShape:new](#collisionshapenew)**<br>
- **[CollisionShape:removeCollider](#collisionshaperemovecolliderindex)**<br>
- **[CollisionShape:renderBoxes](#collisionshaperenderboxesbuffercolor)**<br>
- **[CollisionShape:renderOutlines](#collisionshaperenderoutlinesbuffercolor)**<br>
- **[CollisionShape:setPos](#collisionshapesetpospos)**<br>
- **[CollisionShape:toJson](#collisionshapetojsoniscompactindents)**<br>

## CollisionShape:new()

### Description:
creates a new Collision Shape<br>

### Returns:
- **(CollisionShape)** shape: an empty CollisionShape<br>


## CollisionShape:addCollider(collider)

### Description:
adds a Collider into the shape<br>

### Parameters:
- **(Collider)** collider: the collider you want to add to this shape<br>

### Returns:
- **(number)** index: the index of this collider in the CollisionShape<br>

### See Also:
- **[Collider](Collider)**: an AABB Collider class<br>


## CollisionShape:removeCollider(index)

### Description:
removes a Collider in this CollisionShape<br>

### Parameters:
- **(number)** index: the index of the Collider you want to remove<br>

### Returns:
- **(boolean)** removed: `true` if removed successfully<br>


## CollisionShape:clear()

### Description:
resets this CollisionShape back to an empty state<br>


## CollisionShape:setPos(pos)

### Description:
sets the reference position of all Colliders in this CollisionShape<br>

### Parameters:
- **(Vector2|Vector3)** pos: the new reference position of all Colliders in this CollisionShape<br>

### See Also:
- **[Vector2](Vector2)**: a 2 dimensional vector class<br>
- **[Vector3](Vector3)**: a 3 dimensional vector class<br>


## CollisionShape:isCollidingWithPoint(vector)

### Description:
lets you know if a point is inside of this CollisionShape<br>

### Parameters:
- **(Vector2|Vector3)** vector: the point you want to check for<br>

### Returns:
- **(boolean)** collides: `true` if any Collider inside of this CollisionShape collides with the point<br>

### See Also:
- **[Vector2](Vector2)**: a 2 dimensional vector class<br>
- **[Vector3](Vector3)**: a 3 dimensional vector class<br>


## CollisionShape:isCollidingWithCollider(collider)

### Description:
lets you know if a Collider is inside of this CollisionShape collides with a Collider<br>

### Parameters:
- **(Collider)** collider: the Collider you want to check for<br>

### Returns:
- **(boolean)** collides: `true` if any Collider inside of this CollisionShape collides with the given Collider<br>

### See Also:
- **[Collider](Collider)**: an AABB Collider class<br>


## CollisionShape:isCollidingWithCollisionShape(shape)

### Description:
lets you know if a Collider is colliding with this CollisionShape<br>

### Parameters:
- **(CollisionShape)** shape: the CollisionShape you want to check for<br>

### Returns:
- **(boolean)** collides: `true` if any Collider inside of this CollisionShape collides with the any Collider inside of the other CollisionShape<br>


## CollisionShape:renderBoxes(buffer,color)

### Description:
renders a filled square over the Collider's area<br>

### Parameters:
- **(VerGLBuffer|VerGLDepthBuffer|BufferObject)** buffer: the buffer it renders to, can be anything that acts like a buffer (is accepted by VerGLWindow)<br>
- **(number|table)** color: the color(s) of the squares, will use next color in table for each square if given a table (can be any length)<br>


## CollisionShape:renderOutlines(buffer,color)

### Description:
renders a square over the Collider's area only showing its outlines<br>

### Parameters:
- **(VerGLBuffer|VerGLDepthBuffer|BufferObject)** buffer: the buffer it renders to, can be anything that acts like a buffer (is accepted by VerGLWindow)<br>
- **(number|table)** color: the color(s) of the outlines, will use next color in table for each square if given a table (can be any length)<br>


## CollisionShape:toJson(isCompact,indents)

### Description:
turns this CollisionShape into a formatted json string<br>

### Parameters:
- **(boolean)** isCompact: if true will compact the string into one line<br>
- **(number)** indents: amount of tabs used for formatting (only works if not compact)<br>

### Returns:
- **(string)** json: the json version of this CollisionShape<br>


## CollisionShape:fromJson(jsonTbl)

### Description:
turns a json table into a CollisionShape<br>

### Parameters:
- **(table)** jsonTbl: the table retrieved from `textutils.unserialiseJSON` (unsterilized version of CollisionShape:toJson)<br>

### Returns:
- **(CollisionShape)** shapeObj: the encoded CollisionShape<br>

---
back to package **[math](../math.md)**