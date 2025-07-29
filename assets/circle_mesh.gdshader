shader_type canvas_item;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
    vec2 center = vec2(0.5);
    float radius = 0.5; // 0.5 means 50% of the shortest side

    // Distance from center (normalized coordinates)
    float dist = distance(UV, center);

    // If outside the circle, make it transparent
    if (dist > radius) {
        COLOR = vec4(0.0);
    } else {
        COLOR = texture(TEXTURE, UV);
    }
}
