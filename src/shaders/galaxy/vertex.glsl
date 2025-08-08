uniform float uSize;
attribute float aScale;

varying vec3 vColor;
uniform float uTime;

attribute vec3 aRandomness;
void main() {


    vec4 modelPosition = vec4(position, 1.0);
    float angle = atan(modelPosition.x, modelPosition.z);
    float dis = length(modelPosition.xz);
    float angleOffset = (1.0 / dis) * uTime * 0.2;
    angle += angleOffset;
    modelPosition.x = cos(angle) * dis;
    modelPosition.z = sin(angle) * dis;

    modelPosition.xyz += aRandomness;
    
    vec4 viewPosition = modelViewMatrix * modelPosition;
    vec4 projectedPosition = projectionMatrix * viewPosition;
    


    gl_Position = projectedPosition;

    gl_PointSize = uSize * aScale;
    gl_PointSize *= (1.0 / - viewPosition.z);

    vColor = color;
}