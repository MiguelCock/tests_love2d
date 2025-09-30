extern number threshold = 0.5;     // threshold for black/white
extern number ditherSize = 4.0;     // size of the dithering grid (Bayer size)
extern bool useDither = true;       // toggle dithering
extern bool useThreshold = true;    // toggle hard black/white; if false → grayscale

// A simple 4x4 Bayer matrix for ordered dithering
float bayer[16] = float[16](
    0.0,  8.0,  2.0, 10.0,
    12.0, 4.0, 14.0,  6.0,
    3.0, 11.0,  1.0,  9.0,
    15.0, 7.0, 13.0,  5.0
);

vec4 effect(vec4 color, Image tex, vec2 texture_coords, vec2 screen_coords)
{
    // Sample the texture
    vec4 texcol = Texel(tex, texture_coords) * color;
    float gray = dot(texcol.rgb, vec3(0.299, 0.587, 0.114));

    // If grayscale only (no threshold), use gray
    if (!useThreshold) {
        return vec4(vec3(gray), texcol.a);
    }

    // Hard B&W threshold (if dithering off)
    float bw = gray > threshold ? 1.0 : 0.0;

    if (useDither) {
        // compute position in Bayer matrix
        // screen_coords are pixel coordinates
        float x = mod(screen_coords.x, ditherSize);
        float y = mod(screen_coords.y, ditherSize);
        // index in 4x4 matrix
        // For general ditherSize you'd want larger matrix, but here assume 4
        int xi = int(x);
        int yi = int(y);
        int idx = yi * 4 + xi;
        float m = bayer[idx] / 16.0;   // normalized threshold from 0.0 to ~0.9375

        // Compare m vs gray
        float dithered = gray < m ? 0.0 : 1.0;
        return vec4(vec3(dithered), texcol.a)/1.1 * texcol;
    } else {
        return vec4(vec3(bw), texcol.a);
    }
}
