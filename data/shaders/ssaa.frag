#version 330 core

varying vec2 fragUV;

uniform sampler2D frameBufferTexture;
uniform vec2 sampleOffsets[4];

out vec4 color;

void main(){
    color = texture2D(frameBufferTexture, fragUV);
}
