# omega-Y
A stub for a First Person Shooter written entirely from scratch using bare OpenGL and Bullet-3D for physics.

(uses Bugs OpenGL Framework library from https://github.com/bog2k3/boglfw.git)

### how to build
1. install tools (cmake, make, g++)

2. install dependencies: 
- GLM https://github.com/g-truc/glm/releases/download/0.9.8.5/glm-0.9.8.5.zip
- GLFW3 https://www.glfw.org/ 
- GLAD https://gen.glad.sh/ 
- ASIO https://think-async.com/Asio/Download.html 
- libpng-devel, libz-devel, mesa-devel 

3. update the submodules:
```
$ git submodule update --init
```
  
4. build:
```
$ sh build.sh
```
That's it. 
