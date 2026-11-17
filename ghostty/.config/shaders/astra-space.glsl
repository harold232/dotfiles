float hash21(vec2 p) {
    p = fract(p * vec2(123.34, 456.21));
    p += dot(p, p + 45.32);
    return fract(p.x * p.y);
}

vec3 starLayer(vec2 uv, float scale, float speed, float time) {
    vec2 st = uv * scale;
    st.y += time * speed;
    vec2 id = floor(st);
    vec2 gv = fract(st) - 0.5;

    float n = hash21(id);
    // Más poblado (24% de densidad)
    if (n > 0.24) return vec3(0.0);

    vec2 offset = vec2(fract(n * 34.12) - 0.5, fract(n * 78.23) - 0.5) * 0.65;
    float d = length(gv - offset);

    float twinkle = 0.65 + 0.35 * sin(time * 1.8 + n * 62.8);
    float size = mix(0.014, 0.030, fract(n * 19.7));
    float star = smoothstep(size, 0.0, d) * twinkle;

    // Tintes pastel sincronizados con Starship
    vec3 col = vec3(0.71, 0.82, 0.89);               // Azul hielo (#b6d0e2)
    if (n < 0.08) col = vec3(0.80, 0.72, 0.90);      // Lavanda (#cbb8e6)
    else if (n < 0.16) col = vec3(0.72, 0.88, 0.82); // Menta (#b8e0d2)

    return col * star * 0.55;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    vec4 term = texture(iChannel0, uv);

    vec2 aspectUv = fragCoord / iResolution.y;

    // Mayor velocidad de deriva en ambas capas
    vec3 stars = vec3(0.0);
    stars += starLayer(aspectUv, 15.0, 0.028, iTime);
    stars += starLayer(aspectUv + 17.3, 26.0, 0.014, iTime) * 0.65;

    // Compensa el alfa premultiplicado de Ghostty para dibujar solo sobre el fondo
    vec3 baseBg = term.a > 0.001 ? term.rgb / term.a : vec3(0.0);
    float bgMask = 1.0 - smoothstep(0.03, 0.18, length(baseBg - vec3(0.075, 0.082, 0.102)));
    vec3 finalColor = term.rgb + stars * bgMask * term.a;

    fragColor = vec4(finalColor, term.a);
}
