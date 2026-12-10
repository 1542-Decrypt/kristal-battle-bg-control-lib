extern float time;
extern float amplitude;
extern float speed;

vec4 effect (vec4 color, Image tex, vec2 uv, vec2 px){
    uv = mix(vec2(0.02), vec2(0.98), uv);
    return Texel(tex, uv + sin(time * speed + cos(uv.x * 20.) + sin(uv.y * 20.)) * amplitude) * color;
}