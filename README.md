# Ver(tex)GL

this is a 2D and 3D graphic library for CC:Tweaked made after the image of 'GLFW'(OpenGL for Windows) and 'Blaze3d'(Minecraft's Java Interface for OpenGL) so a lot of OpenGL orientation.

## Goals
- mostly just to improve my old TDGameLib and show my old self who's boss
- being a light weight - bla bla bla, let's be real it's mostly a OpenGL larp

## Capabilities

### Screen & Peripherals
- works with anything that also works for term.redirect
- uses a custom window class simulating "window handles"
- comes with two sorts of frame buffers:
  - VerGLBuffer
  - VerGLDeapthBuffer

### 2D
- Vector2: a vector with just x and y (has default vector methods along with other math stuff)
- ColorMatrix: to represent a plain image (can be loaded from NFP or json)
- Sprite: for rendering Color matrices 
- Text: with coloring and formatting

### 3D
- Vector3: a upgrade to the common vector lib (includes more math methods)
- Matrix4x4: to project triangles or rotate stuff
- Triangle: cause 3D
- Meshes: for rendering triangles (can be loaded from OBJ or json)
