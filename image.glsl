float hash(vec2 p) {
    return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
    }
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec3 paint = vec3(
    0.5 + 0.5*sin(iTime),
    0.5 + 0.5*cos(iTime),
    1.0/cosh(iTime)
    );
    vec2 uv = fragCoord/iResolution.xy;
    vec2 center =  vec2(0.5+0.2*sin(iTime),0.5+0.2*cos(iTime));
    vec2 point = (uv-center)*vec2(iResolution.x/iResolution.y,1.0);
    float circle = 1.0 - smoothstep(.24,0.25,length(point));
    vec3 bg = vec3(1.0) - paint;
    
    vec3 sun = bg*.6;
    vec3 sky = bg*.15;

    float t = iTime ;
    float bend = sin(uv.x * 20.0) * 0.05;
    float bendy = sin(uv.y * 20.0) * 0.05;
    float h = uv.y + bend;
    float w = uv.x + bendy;
    vec3 col = mix(sun, sky, smoothstep(0.0, 1.0, h));
    vec3 row = mix(sun, sky, smoothstep(0.0, 1.0, w));
    col = col * (0.8 + 0.2 * sin(h * 60.0 - t * 6.0));
    row = row * (0.8 + 0.2 * cos(w * 60.0 - t * 6.0));
    vec2 grid = uv * 80.0;
    vec2 id = floor(grid);
    float random = hash(id);
    float twinkle = 0.5 + 0.5*sin(iTime * 3.0 + random * 20.0);
    float star = step(0.98, random) * twinkle;
    vec3 stars = vec3(star);
    col = mix(col, row, 0.5);
    col = stars+col;
    vec3 finalColor = mix(col, paint, circle);
    fragColor = vec4(finalColor, 1.0);
    
}

