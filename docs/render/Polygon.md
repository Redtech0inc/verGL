# VerGL/render/Polygon
back to package **[render](../render.md)**

## **Method Overview:**
- **[Polygon:drawFrame](#polygondrawframebuffercolor)**<br>
- **[Polygon:new0](#polygonnew0)**<br>
- **[Polygon:new1](#polygonnew1vertices)**<br>
- **[Polygon:project](#polygonprojectprojmat)**<br>

## Polygon:new0(...)

### Description:
creates a new Polygon with the given vertices<br>

### Parameters:
- **(Vector3)** ...: a `n` long list of all vertices in side this Polygon<br>

### Returns:
- **(Polygon)** polygon: a polygon connecting vertices[i] with vertices[i+1] ... and vertices[1] with vertices[#vertices]<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    must be ordered either clockwise or counterclockwise for drawing algorithm to work<br>
</p>

### See Also:
- **[Vector3](.../math/Vector3)**: a 3 dimensional vector class<br>


## Polygon:new1(vertices)

### Description:
creates a new Polygon with the given vertices<br>

### Parameters:
- **(table)** vertices: a `n` long list of all vertices in side this Polygon<br>

### Returns:
- **(Polygon)** polygon: a polygon connecting vertices[i] with vertices[i+1] ... and vertices[1] with vertices[#vertices]<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    must be ordered either clockwise or counterclockwise for drawing algorithm to work<br>
</p>

### See Also:
- **[Vector3](.../math/Vector3)**: a 3 dimensional vector class<br>


## Polygon:project(projMat)

### Description:
projects this polygon<br>

### Parameters:
- **(Matrix4x4)** projMat: the projection matrix used for projecting<br>

### Returns:
- **(Polygon)** projection: the projected version of this Polygon<br>

### See Also:
- **[Matrix4x4](../math/Matrix4x4)**: a mathematical matrix class used for projection<br>


## Polygon:drawFrame(buffer,color)

### Description:
draws a wireframe of the polygon in the given buffer<br>

### Parameters:
- **(VerGLBuffer|VerGLDepthBuffer|BufferObject)** buffer: the buffer it renders to, can be anything that acts like a buffer (is accepted by VerGLWindow)<br>
- **(number)** color: the color of the wire frame<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    should be projected first will look odd otherwise<br>
</p>

---
back to package **[render](../render.md)**