# VerGL/VerGL2D
back to package **[README](README.md)**

## **Method Overview:**
- **[VerGL2D:addRenderableObject0](#vergl2daddrenderableobject0object)**<br>
- **[VerGL2D:addRenderableObject1](#vergl2daddrenderableobject1objectpriority)**<br>
- **[VerGL2D:blitToBuffer](#vergl2dblittobuffer)**<br>
- **[VerGL2D:blitToBufferNoRefresh](#vergl2dblittobuffernorefresh)**<br>
- **[VerGL2D:changePriority](#vergl2dchangepriorityobjectnewpriority)**<br>
- **[VerGL2D:dumpErrorLog](#vergl2ddumperrorlog)**<br>
- **[VerGL2D:flipBuffer](#vergl2dflipbuffer)**<br>
- **[VerGL2D:getRenderList](#vergl2dgetrenderlist)**<br>
- **[VerGL2D:getWindow](#vergl2dgetwindow)**<br>
- **[VerGL2D:new0](#vergl2dnew0window)**<br>
- **[VerGL2D:new1](#vergl2dnew1xywidthheightperipheralnormcolornormtxtcolor)**<br>
- **[VerGL2D:removeRenderableObject0](#vergl2dremoverenderableobject0object)**<br>
- **[VerGL2D:removeRenderableObject1](#vergl2dremoverenderableobject1priority)**<br>
- **[VerGL2D:toVerGLCoords0](#vergl2dtoverglcoords0vec)**<br>
- **[VerGL2D:toVerGLCoords1](#vergl2dtoverglcoords1xinyin)**<br>

## VerGL2D:new0(window)

### Description:
this method is used to create a new VerGL instance from a VerGLWindow<br>

### Parameters:
- **(VerGLWindow)** window: the window as the buffer space<br>

### Returns:
- **(VerGL2D)** VerGLObject: the VerGL2D object<br>

### See Also:
- **[VerGLWindow](screen/VerGLWindow)**: VerGL's window class<br>


## VerGL2D:new1(x,y,width,height,peripheral,normColor,normTxtColor)

### Description:
this method is used to create a new VerGL instance<br>

### Parameters:
- **(number)** x: the x coordinate on screen of the graphics frame<br>
- **(number)** y: the y coordinate on screen of the graphics frame<br>
- **(number)** width: the width of the graphics frame<br>
- **(number)** height: the height of the graphics frame<br>
- **(table|nil)** peripheral: the output peripheral (has to be aligned with term.redirect) will default to term if not provided<br>
- **(number|nil)** normColor: the background color of the graphics frame will default to black if not provided<br>
- **(number|nil)** normTxtColor: the text color of the graphics frame will default to white if not provided<br>

### Returns:
- **(VerGL2D)** VerGLObject: the VerGL2D object<br>

### Example:
```lua
local gfx = VerGL2D:new1(1,1,20,10)
```
#### Explanation:
this creates a VerGL2D frame at the top corner of the screen that is 20x10 in size<br>


## VerGL2D:getWindow()

### Description:
this method gets the internal VerGLWindow of this graphics frame<br>

### Returns:
- **(VerGLWindow)** window: the VerGLWindow instance inside fo this graphics frame<br>

### See Also:
- **[VerGLWindow](screen/VerGLWindow)**: VerGL's window class<br>


## VerGL2D:addRenderableObject0(object)

### Description:
this method adds an object into the render pool (at the top)<br>

### Parameters:
- **(table)** object: this is the renderable object (has to have a blitToBuffer method)<br>

### See Also:
- **[Sprite](render/Sprite)**: Object that renders an image<br>
- **[Text](render/Text)**: Object that renders a paragraph<br>


## VerGL2D:addRenderableObject1(object,priority)

### Description:
this method adds an object into the render pool with the given priority (uses table.insert)<br>

### Parameters:
- **(table)** object: this is the renderable object (has to have a blitToBuffer method)<br>
- **(number)** priority: this is the priority, higher renders on top of lower (takes absolute value)<br>


## VerGL2D:removeRenderableObject0(object)

### Description:
this method removes an object from the rendering pool<br>

### Parameters:
- **(table)** object: this is the object you want to remove (has to pass a `==` check)<br>


## VerGL2D:removeRenderableObject1(priority)

### Description:
this method removes an object from the rendering pool<br>

### Parameters:
- **(number)** priority: the priority of the object you want to remove<br>


## VerGL2D:changePriority(object,newPriority)

### Description:
this method changes the priority of an object<br>

### Parameters:
- **(table)** object: the object who's priority you want to change (has to pass a `==` check)<br>
- **(number)** newPriority: the new priority of the object<br>


## VerGL2D:getRenderList()

### Description:
this method returns the rendering pool<br>

### Returns:
- **(table)** renderTbl: this is a table in which all objects that currently render are<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    returns a direct reference of all objects SO DO NOT MUTATE<br>
</p>


## VerGL2D:toVerGLCoords0(vec)

### Description:
this method turns screen coords to VerGL coords<br>

### Parameters:
- **(Vector2)** vec: the two dimensional vector in screen coords<br>

### Returns:
- **(Vector2)** screenVec: a two dimensional vector in VerGL coords<br>


## VerGL2D:toVerGLCoords1(xIn,yIn)

### Description:
this method turns screen coords to VerGL coords<br>

### Parameters:
- **(number)** xIn: the x coord on screen<br>
- **(number)** yIn: the y coord on screen<br>

### Returns:
- **(Vector2)** screenVec: a two dimensional vector in VerGL coords<br>


## VerGL2D:blitToBuffer()

### Description:
this method refreshes the buffer and calls all objects in the render pool to blit to buffer<br>


## VerGL2D:blitToBufferNoRefresh()

### Description:
this method calls all objects in the render pool to blit to buffer<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    does not refresh the buffer it self so last frame is preserved<br>
</p>


## VerGL2D:flipBuffer()

### Description:
this method renders the buffer onto the screen<br>


## VerGL2D:dumpErrorLog()

### Description:
this method returns all errors that happened in the render loop since last call of this method<br>

### Returns:
- **(table)** errorLog: a table of error massages<br>

### Example:
```lua
locale errors = frame:dumpErrorLog()
for i=1,#errors do
    print(errors[i])
end
```
#### Explanation:
this gets the errors and prints them out<br>

---
back to package **[README](README.md)**