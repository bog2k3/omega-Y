#version 330 core

#include common.glsl
#include underwater.glsl

attribute vec3 pos;
attribute vec3 normal;
attribute vec4 color;
attribute vec2 uv;

out VertexData {
	vec3 normal;
	vec4 color;
	vec2 uv[5];
	vec4 texBlendFactor;
} vertexOut;

uniform mat4 matW;

void main() {
	vec3 wPos = (matW * vec4(pos, 1)).xyz;
	gl_Position = vec4(wPos, 1);
	gl_ClipDistance[0] = bEnableClipping != 0 
		? wPos.y * sign(subspace) 
		: 1.0;

    vertexOut.normal = (matW * vec4(normal, 0)).xyz;
    vertexOut.color = color;
    vertexOut.uv[0] = uv;
}
