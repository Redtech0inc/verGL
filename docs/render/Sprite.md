# VerGL/render/Sprite
back to package **[render](../render.md)**

## **Method Overview:**
- **[Sprite:addCollider](#spriteaddcollidertopbottom)**<br>
- **[Sprite:blitToBuffer](#spriteblittobufferbuffer)**<br>
- **[Sprite:fromJson](#spritefromjsonjsontbl)**<br>
- **[Sprite:getImg](#spritegetimg)**<br>
- **[Sprite:getNativeCollisionShape](#spritegetnativecollisionshape)**<br>
- **[Sprite:getPos](#spritegetpos)**<br>
- **[Sprite:isCollidingWithCollider](#spriteiscollidingwithcollidercollider)**<br>
- **[Sprite:isCollidingWithCollisionShape](#spriteiscollidingwithcollisionshapeshape)**<br>
- **[Sprite:isCollidingWithObject](#spriteiscollidingwithobjectcollidingobj)**<br>
- **[Sprite:isCollidingWithPoint](#spriteiscollidingwithpointvector)**<br>
- **[Sprite:loadImg](#spriteloadimgsrcmatrixwidthmatrixheight)**<br>
- **[Sprite:new](#spritenewposimg)**<br>
- **[Sprite:removeCollider](#spriteremovecolliderindex)**<br>
- **[Sprite:renderNativeCollision](#spriterendernativecollisionrendercollisionrenderoutlinecolor)**<br>
- **[Sprite:setImg](#spritesetimgimg)**<br>
- **[Sprite:setNativeCollisionShape](#spritesetnativecollisionshapeshape)**<br>
- **[Sprite:setPos](#spritesetpospos)**<br>
- **[Sprite:toJson](#spritetojsoniscompactindents)**<br>

## Sprite:new(pos, img)

### Description:
This method creates a new sprite object<br>

### Parameters:
- **(Vector2|nil)** pos: this is the position of the sprite in VerGL coords, defaults to 0,0 if not provided<br>
- **(ColorMatrix|nil)** img: this is it's image, defaults to empty if not provided<br>

### Returns:
- **(Sprite)** spriteObj: the resulting Sprite object<br>

### See Also:
- **[Vector2](../math/Vector2)**: a 2 dimensional vector class<br>
- **[ColorMatrix](ColorMatrix)**: an image class<br>


## Sprite:getPos()

### Description:
retrieves the position of this Sprite object<br>

### Returns:
- **(Vector2)** pos: the position the Sprite has in VerGL coords<br>

### See Also:
- **[Vector2](../math/Vector2)**: a 2 dimensional vector class<br>


## Sprite:setPos(pos)

### Description:
sets the position of this Sprite object<br>

### Parameters:
- **(Vector2)** pos: the new position of the Sprite in VerGL coords<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    this will throw an error if not provided with a Vector2 object<br>
</p>

### See Also:
- **[Vector2](../math/Vector2)**: a 2 dimensional vector class<br>


## Sprite:getImg()

### Description:
retrieves the image of this Sprite<br>

### Returns:
- **(ColorMatrix)** img: the ColorMatrix class which this Sprite displays<br>

### See Also:
- **[ColorMatrix](ColorMatrix)**: an image class<br>


## Sprite:setImg(img)

### Description:
sets the image of this Sprite<br>

### Parameters:
- **(ColorMatrix)** img: the new image of the Sprite<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    this will throw an error if not provided with a ColorMatrix object<br>
</p>

### See Also:
- **[ColorMatrix](ColorMatrix)**: an image class<br>


## Sprite:loadImg(src, matrixWidth, matrixHeight)

### Description:
sets the image from a nfp file<br>

### Parameters:
- **(string)** src: the absolute path of the nfp<br>
- **(number)** matrixWidth: the width of the image (will be increased if needed)<br>
- **(number)** matrixHeight: the height of the image (will be increased if needed)<br>


## Sprite:toJson(isCompact,indents)

### Description:
turns this Sprite into a Json string<br>

### Parameters:
- **(boolean)** isCompact: if `true` will compact the json string into 1 line<br>
- **(number)** indents: the number of tabs the json should have, will default to 1(normal) if not provided<br>

### Returns:
- **(string)** json: the json version of this Sprite<br>

### See Also:
- **[Sprite:fromJson](#spritefromjsonjsontbl)**: turns a json table into a Sprite object<br>


## Sprite:fromJson(jsonTbl)

### Description:
turns a table into a Sprite<br>

### Parameters:
- **(table)** jsonTbl: the table retrieved from `textutils.unserialiseJSON` (unsterilized version of Sprite:toJson)<br>

### Returns:
- **(Sprite)** spriteObj: the encoded Sprite object<br>

### See Also:
- **[Sprite:toJson](#spritetojsoniscompactindents)**: turns Sprites into a json string<br>


## Sprite:getNativeCollisionShape()

### Description:
retrieves the collision of this Sprite<br>

### Returns:
- **(CollisionShape)** shape: the internal CollisionShape<br>

### See Also:
- **[CollisionShape](../math/CollisionShape)**: a class to combine Colliders<br>


## Sprite:setNativeCollisionShape(shape)

### Description:
sets the internal CollisionShape of this Sprite<br>

### Parameters:
- **(CollisionShape)** shape: the new internal CollisionShape<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    will throw an error if not provided with a CollisionShape<br>
</p>

### See Also:
- **[CollisionShape](../math/CollisionShape)**: a class to combine Colliders<br>


## Sprite:addCollider(top,bottom)

### Description:
adds a collider into the internal CollisionShape<br>

### Parameters:
- **(Vector2)** top: the top position of this Collider in VerGL coords<br>
- **(Vector2)** bottom: the bottom position of this Collider in VerGL coords<br>

### Returns:
- **(number)** index: the index of the added collider<br>

### See Also:
- **[Vector2](../math/Vector2)**: a 2 dimensional vector class<br>
- **[Collider](../math/Collider)**: an AABB Collider class<br>


## Sprite:removeCollider(index)

### Description:
removes a collider from the internal CollisionShape<br>

### Parameters:
- **(number)** index: the index of the Collider you want to remove<br>

### See Also:
- **[Sprite:addCollider](#spriteaddcollidertopbottom)**: adds a collider and returns its index<br>


## Sprite:isCollidingWithPoint(vector)

### Description:
computes if this Sprite collides with a point<br>

### Parameters:
- **(Vector2)** vector: the point you want to check for<br>

### Returns:
- **(boolean)** isColliding: `true` if the point is inside of this Sprite's CollisionShape<br>

### See Also:
- **[Collider](../math/Collider)**: an AABB Collider class<br>


## Sprite:isCollidingWithCollider(collider)

### Description:
this method tells you if a Collider collides with this Sprite<br>

### Parameters:
- **(Collider)** collider: the Collider object<br>

### Returns:
- **(boolean)** isColliding: `true` if both collision boxes overlap<br>

### See Also:
- **[Collider](../math/Collider)**: an AABB Collider class<br>


## Sprite:isCollidingWithCollisionShape(shape)

### Description:
this method tells you if a CollisionShape collides with this Sprite<br>

### Parameters:
- **(CollisionShape)** shape: the CollisionShape you want to check for<br>

### Returns:
- **(boolean)** isColliding: `true` if both collisionShapes overlap<br>

### See Also:
- **[CollisionShape](../math/CollisionShape)**: a class to combine Colliders<br>


## Sprite:isCollidingWithObject(collidingObj)

### Description:
this method tells you if a CollisionShape collides with this Sprite<br>

### Parameters:
- **(table)** collidingObj: a object with collision<br>

### Returns:
- **(boolean)** isColliding: `true` if both collisionShapes overlap<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    will throw and error if the given object is not a table or doesn't have a getNativeCollisionShape method that returns a CollisionShape object<br>
</p>


## Sprite:renderNativeCollision(renderCollision,renderOutline,color)

### Description:
this method will make the internal CollisionShape render to screen<br>

### Parameters:
- **(boolean)** renderCollision: if `true` will make its Colliders show when rendering<br>
- **(boolean)** renderOutline: if `true` will only render the outline of each Collider, renders a square over the collider by default<br>
- **(number|table)** color: the color(s) of the collider, will use next color in table for each Collider if given a table (can be any length)<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    color has to be a color value other wise will throw<br>
</p>


## Sprite:blitToBuffer(buffer)

### Description:
will render this Sprite<br>

### Parameters:
- **(VerGLBuffer|VerGLDepthBuffer|BufferObject)** buffer: the buffer it renders to, can be anything that acts like a buffer (is accepted by VerGLWindow)<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    will throw if provided buffer doesn't have a blit method<br>
</p>

### See Also:
- **[VerGLBuffer](../screen/VerGLBuffer)**: the default screen buffer of VerGL<br>
- **[VerGLDepthBuffer](../screen/VerGLDepthBuffer)**: VerGL's default 3D screen buffer<br>
- **[VerGLWindow](../screen/VerGLWindow)**: VerGL's window class<br>

---
back to package **[render](../render.md)**