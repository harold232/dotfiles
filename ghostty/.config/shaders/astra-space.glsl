// =============================================================================
// Astra Space 3D — Hypnotic Depth Starfield Shader for Ghostty
// Space Gray & Pastel Zen Aesthetic
// =============================================================================

float hash21(vec2 p) {
    p = fract(p * vec2(123.34, 456.21));
    p += dot(p, p + 45.32);
    return fract(p.x * p.y);
}

// Capa de estrellas proyectadas en 3D (perspectiva hacia el observador)
vec3 starLayer3D(vec2 uv, float z, float layerSeed) {
    // uv está centrado en (0,0) y normalizado con el alto de la pantalla
    // Mayor escala para generar puntitos finos y bien repartidos
    float scale = 15.0;
    vec2 st = uv * (z * scale) + vec2(layerSeed * 19.31, layerSeed * 73.17);
    vec2 id = floor(st);
    vec2 gv = fract(st) - 0.5;

    float n = hash21(id);
    // Mayor cantidad de puntitos estelares (20% por celda)
    if (n > 0.20) return vec3(0.0);

    vec2 offset = vec2(fract(n * 34.12) - 0.5, fract(n * 78.23) - 0.5) * 0.65;
    vec2 delta = gv - offset;

    // Vector radial desde el centro de fuga hacia la periferia
    float uvLen = length(uv);
    vec2 dir = uvLen > 0.001 ? uv / uvLen : vec2(0.0, 1.0);

    // Deformación radial sutil (efecto warp de profundidad según proximidad)
    float streak = 1.0 + (1.0 - z) * 0.95;
    float par = dot(delta, dir);
    float perp = dot(delta, vec2(-dir.y, dir.x));
    float d = length(vec2(par / streak, perp));

    // Radio aparente más fino y delicado (puntitos pequeños y nítidos)
    float radius = mix(0.013, 0.0065, z);
    float twinkle = 0.70 + 0.30 * sin(iTime * 1.3 + n * 62.8);
    float star = smoothstep(radius, 0.0, d) * twinkle;

    // Atenuación suave para evitar cortes bruscos
    float depthFade = smoothstep(0.05, 0.26, z) * smoothstep(1.0, 0.75, z);

    // Paleta Pastel Zen sincronizada
    vec3 col = vec3(0.71, 0.82, 0.89);               // Azul hielo (#b6d0e2)
    if (n < 0.06) col = vec3(0.80, 0.72, 0.90);      // Lavanda (#cbb8e6)
    else if (n < 0.12) col = vec3(0.72, 0.88, 0.82); // Menta (#b8e0d2)

    // Brillo sutil balanceado
    float brightness = mix(0.70, 0.35, z);

    return col * star * depthFade * brightness;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    vec4 term = texture(iChannel0, uv);

    // Coordenadas normalizadas con centro en (0,0) y corrección de aspecto cuadrado
    vec2 centerUv = (fragCoord - 0.5 * iResolution.xy) / iResolution.y;

    // 5 capas escalonadas en profundidad continua para mayor volumen de puntitos
    vec3 stars = vec3(0.0);
    const float NUM_LAYERS = 5.0;
    const float SPEED = 0.024;

    for (float i = 0.0; i < NUM_LAYERS; i++) {
        float z = fract(i / NUM_LAYERS - iTime * SPEED);
        stars += starLayer3D(centerUv, z, i + 1.0);
    }

    // Detección de fondo por luminancia: nunca renderiza estrellas sobre texto ni código
    vec3 baseBg = term.a > 0.001 ? term.rgb / term.a : vec3(0.0);
    float luma = dot(baseBg, vec3(0.299, 0.587, 0.114));
    float bgMask = 1.0 - smoothstep(0.18, 0.35, luma);
    vec3 finalColor = term.rgb + stars * bgMask * term.a;

    fragColor = vec4(finalColor, term.a);
}
