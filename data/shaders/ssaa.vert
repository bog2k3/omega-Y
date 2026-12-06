#version 330 core
 
attribute vec2 pos;
attribute vec2 uv;

out vec2 fragUV;
 
void main() {
	gl_Position = vec4(pos, 0, 1);
	fragUV = uv;
}
