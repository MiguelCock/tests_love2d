extern number numLevels = 8.0;      // number of quantization levels per channel
extern number ditherSize = 4.0;      // size of the Bayer matrix (we’ll assume 4x4 here)

// 4x4 Bayer matrix
float bayer[16] = float[16](
    0.0,  8.0,  2.0, 10.0,
    12.0, 4.0, 14.0,  6.0,
    3.0, 11.0,  1.0,  9.0,
    15.0, 7.0, 13.0,  5.0
);

vec4 effect(vec4 color, Image tex, vec2 texture_coords, vec2 screen_coords)
{
    vec4 texcol = Texel(tex, texture_coords) * color;
    vec3 col = texcol.rgb;

    // For each color channel, we quantize + dither
    // compute which cell in the Bayer matrix this pixel belongs to
    float xs = mod(screen_coords.x, ditherSize);
    float ys = mod(screen_coords.y, ditherSize);
    int xi = int(xs);
    int yi = int(ys);
    int idx = yi * int(ditherSize) + xi;
    idx = int(mod(idx, 16));  // ensure we’re in range
    float threshold = (bayer[idx] + 0.5) / 16.0;  
    // +0.5 to reduce bias

    vec3 result = vec3(0.0);

    // process R, G, B separately
    for (int i = 0; i < 3; i++) {
        float channel = col[i];              // between 0.0 and 1.0
        float level = floor(channel * numLevels); 
        float base = level / (numLevels - 1.0);
        // Apply dithering offset
        float next = (level + 1.0) / (numLevels - 1.0);
        // if channel fraction part > threshold → go up a level
        float fraction = (channel * numLevels) - level;
        float outc = fraction < threshold ? base : next;
        result[i] = clamp(outc, 0.0, 1.0);
    }

    return vec4(result, texcol.a);
}