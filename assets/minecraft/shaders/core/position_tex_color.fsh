#version 330
#extension GL_ARB_separate_shader_objects : require

#include <minecraft:skybox_utils.glsl>
#include <minecraft:globals.glsl>
#include <minecraft:dynamictransforms.glsl>

uniform sampler2D Sampler0;

layout(location = 0) in vec2 texCoord0;
layout(location = 1) in vec4 vertexColor;
layout(location = 2) flat in int isPerspective;

layout(location = 0) out vec4 fragColor;

void main() {
    if (isPerspective == 1) {
        discardControl(gl_FragCoord.xy, ScreenSize.x);
    }
    vec4 color = texture(Sampler0, texCoord0) * vertexColor;
    if (color.a == 0.0) {
        discard;
    }
    fragColor = color * ColorModulator;
}