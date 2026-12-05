# VerGL/render/Text
back to package **[render](../render.md)**

## **Method Overview:**
- **[Text:addCollider](#textaddcollidertopbottom)**<br>
- **[Text:blitToBuffer](#textblittobufferbuffer)**<br>
- **[Text:fromJson](#textfromjsonjsontbl)**<br>
- **[Text:getNativeCollisionShape](#textgetnativecollisionshape)**<br>
- **[Text:getPos](#textgetpos)**<br>
- **[Text:getText](#textgettext)**<br>
- **[Text:isCollidingWithCollider](#textiscollidingwithcollidercollider)**<br>
- **[Text:isCollidingWithCollisionShape](#textiscollidingwithcollisionshapeshape)**<br>
- **[Text:isCollidingWithObject](#textiscollidingwithobjectcollidingobj)**<br>
- **[Text:isCollidingWithPoint](#textiscollidingwithpointvector)**<br>
- **[Text:isWrapped](#textiswrapped)**<br>
- **[Text:new](#textnewpostextwrappedmaxwidth)**<br>
- **[Text:removeCollider](#textremovecolliderindex)**<br>
- **[Text:renderNativeCollision](#textrendernativecollisionrendercollisionrenderoutlinecolor)**<br>
- **[Text:setNativeCollisionShape](#textsetnativecollisionshapeshape)**<br>
- **[Text:setPos](#textsetpospos)**<br>
- **[Text:setText](#textsettexttext)**<br>
- **[Text:setWrapped](#textsetwrappedwrapped)**<br>
- **[Text:toJson](#texttojsoniscompactindents)**<br>

## Text:new(pos,text,wrapped,maxWidth)

### Description:
creates a new text object<br>

### Parameters:
- **(Vector2)** pos: the position of this text on screen in VerGL coords, defaults to 0,0 if not provided<br>
- **(string)** text: the string this Text should display<br>
- **(boolean)** wrapped: if `true` will adjust to screen size via smart wrapping<br>
- **(number)** maxWidth: the width this text will wrap to (only if `wrapped` is `true`)<br>

### Returns:
- **(Text)** textObj: the resulting Text object<br>

### See Also:
- **[Vector2](../math/Vector2)**: a 2 dimensional vector class<br>


## Text:getPos()

### Description:
retrieves the position of this Text object<br>

### Returns:
- **(Vector2)** pos: the position the Text has in VerGL coords<br>

### See Also:
- **[Vector2](../math/Vector2)**: a 2 dimensional vector class<br>


## Text:setPos(pos)

### Description:
sets the position of this Text object<br>

### Parameters:
- **(Vector2)** pos: the new position of the Text in VerGL coords<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    this will throw an error if not provided with a Vector2 object<br>
</p>

### See Also:
- **[Vector2](../math/Vector2)**: a 2 dimensional vector class<br>


## Text:getText()

### Description:
retrieves the string stored inside of this Text object<br>

### Returns:
- **(string)** text: the raw text of this Text object<br>


## Text:setText(text)

### Description:
sets the string this Text object displays<br>

### Parameters:
- **(string)** text: the raw string that this Text object should display<br>


## Text:isWrapped()

### Description:
tells you if the Text is wrapped or not<br>

### Returns:
- **(boolean)** isWrapped: `true` if the Text object has smart wrapping enabled<br>


## Text:setWrapped(wrapped)

### Description:
lets you set if the Text should wrap<br>

### Parameters:
- **(boolean)** wrapped: if `true`will make the Text utilize smart wrapping to wrap to a certain width<br>


## Text:toJson(isCompact,indents)

### Description:
turns this Text object into a formatted json string<br>

### Parameters:
- **(boolean)** isCompact: if true will compact the string into one line<br>
- **(number)** indents: amount of tabs used for formatting (only works if not compact)<br>

### Returns:
- **(string)** json: the json version of this Text object<br>


## Text:fromJson(jsonTbl)

### Description:
turns a json table into a Text object<br>

### Parameters:
- **(table)** jsonTbl: the table retrieved from `textutils.unserialiseJSON` (unsterilized version of Text:toJson)<br>

### Returns:
- **(Text)** textObj: the encoded Text object<br>


## Text:getNativeCollisionShape()

### Description:
retrieves the collision of this Text object<br>

### Returns:
- **(CollisionShape)** shape: the internal CollisionShape<br>

### See Also:
- **[CollisionShape](../math/CollisionShape)**: a class to combine Colliders<br>


## Text:setNativeCollisionShape(shape)

### Description:
sets the internal CollisionShape of this Text object<br>

### Parameters:
- **(CollisionShape)** shape: the new internal CollisionShape<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    will throw an error if not provided with a CollisionShape<br>
</p>

### See Also:
- **[CollisionShape](../math/CollisionShape)**: a class to combine Colliders<br>


## Text:addCollider(top,bottom)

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


## Text:removeCollider(index)

### Description:
removes a collider from the internal CollisionShape<br>

### Parameters:
- **(number)** index: the index of the Collider you want to remove<br>

### See Also:
- **[Text:addCollider](#textaddcollidertopbottom)**: adds a collider and returns its index<br>


## Text:isCollidingWithPoint(vector)

### Description:
computes if this Text object collides with a point<br>

### Parameters:
- **(Vector2)** vector: the point you want to check for<br>

### Returns:
- **(boolean)** isColliding: `true` if the point is inside of this Text object's CollisionShape<br>

### See Also:
- **[Collider](../math/Collider)**: an AABB Collider class<br>


## Text:isCollidingWithCollider(collider)

### Description:
this method tells you if a Collider collides with this Text object<br>

### Parameters:
- **(Collider)** collider: the Collider object<br>

### Returns:
- **(boolean)** isColliding: `true` if both collision boxes overlap<br>

### See Also:
- **[Collider](../math/Collider)**: an AABB Collider class<br>


## Text:isCollidingWithCollisionShape(shape)

### Description:
this method tells you if a CollisionShape collides with this Text object<br>

### Parameters:
- **(CollisionShape)** shape: the CollisionShape you want to check for<br>

### Returns:
- **(boolean)** isColliding: `true` if both collisionShapes overlap<br>

### See Also:
- **[CollisionShape](../math/CollisionShape)**: a class to combine Colliders<br>


## Text:isCollidingWithObject(collidingObj)

### Description:
this method tells you if a CollisionShape collides with this Text object<br>

### Parameters:
- **(table)** collidingObj: a object with collision<br>

### Returns:
- **(boolean)** isColliding: `true` if both collisionShapes overlap<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    will throw and error if the given object is not a table or doesn't have a getNativeCollisionShape method that returns a CollisionShape object<br>
</p>


## Text:renderNativeCollision(renderCollision,renderOutline,color)

### Description:
this method will make the internal CollisionShape render to screen<br>

### Parameters:
- **(boolean)** renderCollision: if `true` will make its Colliders show when rendering<br>
- **(boolean)** renderOutline: if `true` will only render the outline of each Collider, renders a square over the collider by default<br>
- **(number|table)** color: the color(s) of the collider, will use next color in table for each Collider if given a table (can be any length)<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    color has to be a or consist of color value(s) other wise will throw<br>
</p>


## Text:blitToBuffer(buffer)

### Description:
will render this Text object<br>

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