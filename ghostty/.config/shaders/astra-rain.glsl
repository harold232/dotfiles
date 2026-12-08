// =============================================================================
// Astra Rain — Subtle Multi-Layer Rain Shader for Ghostty
// Space Gray & Pastel Zen Aesthetic
// =============================================================================

float hash21(vec2 p) {
    p = fract(p * vec2(123.34, 456.21));
    p += dot(p, p + 45.32);
    return fract(p.x * p.y);
}

vec3 rainLayer(vec2 uv, float speed, float scaleX, float scaleY, float density, float brightness, float seed) {
    // Suave inclinación diagonal por brisa
    vec2 tilted = vec2(uv.x + uv.y * 0.14, uv.y);

    // Grilla alargada verticalmente para formar gotas finas cayendo hacia abajo
    vec2 st = vec2(tilted.x * scaleX, tilted.y * scaleY + iTime * speed) + vec2(seed * 17.31, seed * 41.73);
    vec2 id = floor(st);
    vec2 gv = fract(st) - 0.5;

    float n = hash21(id);
    if (n > density) return vec3(0.0);

    float xOff = (fract(n * 31.73) - 0.5) * 0.65;
    float yOff = (fract(n * 83.19) - 0.5) * 0.25;

    float dx = abs(gv.x - xOff);
    float dy = gv.y - yOff;

    // Trazo fino y delicado
    float width = 0.024;
    float streakX = smoothstep(width, 0.0, dx);

    // Cabeza de la gota abajo (-0.26) y estela suave hacia arriba (+0.36)
    float streakY = smoothstep(0.36, -0.22, dy) * smoothstep(-0.36, -0.26, dy);

    float drop = streakX * streakY;

    // Paleta Misty Forest (armonizada con fondo verde pino #141c1a)
    vec3 col = vec3(0.68, 0.78, 0.76);                         // Niebla salvia (#adc7c2)
    if (n < density * 0.30) col = vec3(0.64, 0.82, 0.75);      // Menta pino (#a3d1bf)
    else if (n < density * 0.60) col = vec3(0.60, 0.76, 0.80); // Agua bruma (#99c2cc)

    return col * drop * brightness;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    vec4 term = texture(iChannel0, uv);

    // Coordenadas normalizadas manteniendo proporción de aspecto
    vec2 aspectUv = (fragCoord - 0.5 * iResolution.xy) / iResolution.y;

    // 3 capas de lluvia lenta a distinta profundidad y velocidad (intensidad extra sutil)
    vec3 rain = vec3(0.0);
    rain += rainLayer(aspectUv, 0.85, 48.0, 6.0, 0.14, 0.018, 1.0);
    rain += rainLayer(aspectUv, 1.25, 36.0, 4.5, 0.11, 0.028, 2.0);
    rain += rainLayer(aspectUv, 1.70, 26.0, 3.5, 0.08, 0.038, 3.0);

    // Detección de fondo por luminancia: nunca renderiza lluvia sobre texto ni código
    vec3 baseBg = term.a > 0.001 ? term.rgb / term.a : vec3(0.0);
    float luma = dot(baseBg, vec3(0.299, 0.587, 0.114));
    float bgMask = 1.0 - smoothstep(0.18, 0.35, luma);
    vec3 finalColor = term.rgb + rain * bgMask * term.a;

    fragColor = vec4(finalColor, term.a);
}
