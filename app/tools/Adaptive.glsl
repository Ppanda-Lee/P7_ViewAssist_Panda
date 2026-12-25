uniform sampler2D uGrid;
uniform float uStage;
uniform float uQuality;
uniform float uDay;
const vec2 gridSize=vec2(64.0,36.0);
const vec3 weights=vec3(0.299,0.587,0.114);

vec4 measure(){
    vec2 st=gl_FragCoord.xy/gridSize;
    float sum=0.0, peak=0.0;
    for(int i=0;i<4;i++){
        for(int j=0;j<4;j++){
            vec2 at=st+(vec2(float(i),float(j))-1.5)*0.25/gridSize;
            vec2 uv=(uTexMatrix*vec4(at,0.0,1.0)).xy;
            float y=dot(texture2D(uTexture,uv).rgb,weights);
            sum+=y;
            peak=max(peak,y);
        }
    }
    vec2 now=vec2(sum/16.0,peak);
    if(uStage>1.5){
        vec2 prev=texture2D(uGrid,st).rg;
        vec2 delta=abs(now-prev);
        vec2 speed=mix(vec2(0.14),vec2(0.34),smoothstep(vec2(0.06),vec2(0.32),delta));
        if(now.g>prev.g) speed.g=max(speed.g,0.5);
        now=mix(prev,now,speed*step(vec2(0.012),delta));
    }
    return vec4(now,0.0,1.0);
}

vec3 enhance(vec2 q,vec2 uv,vec3 rgb){
    vec2 pos=clamp(q,0.0,0.9995);
    vec2 origin=floor(pos*2.0)*0.5;
    vec2 margin=0.5/gridSize;
    vec2 stats=texture2D(uGrid,clamp(pos,origin+margin,origin+0.5-margin)).rg;
    float y=dot(rgb,weights);
    vec2 edge=(0.25-abs(pos-origin-0.25))*vec2(1280.0,720.0);
    float detail=0.0;
    if(min(edge.x,edge.y)>2.0 && y<0.94){
        vec2 dx=uTexMatrix[0].xy/1280.0;
        vec2 dy=uTexMatrix[1].xy/720.0;
        vec3 mean=(texture2D(uTexture,uv+dx).rgb+texture2D(uTexture,uv-dx).rgb+
                   texture2D(uTexture,uv+dy).rgb+texture2D(uTexture,uv-dy).rgb)*0.25;
        float diff=y-dot(mean,weights);
        float a=abs(diff);
        float denoise=0.32*(1.0-smoothstep(0.06,0.18,y))*(1.0-smoothstep(0.012,0.045,a));
        rgb=mix(rgb,mean,denoise);
        y=dot(rgb,weights);
        float mid=smoothstep(0.035,0.17,y)*(1.0-smoothstep(0.68,0.94,y));
        float mask=smoothstep(0.014,0.055,a)*(1.0-smoothstep(0.105,0.28,a));
        detail=mid*clamp(0.42*diff*mask,-0.026,0.026);
    }
    float shade=1.0-0.84*smoothstep(0.04,0.49,stats.r);
    float lamp=smoothstep(0.63,0.97,stats.g);
    float t=1.0-y;
    float lift=0.49*shade*y*t*t*t/(0.155+y);
    float shoulder=(0.045+0.065*lamp)*y*y*y;
    float day=smoothstep(0.17,0.35,stats.r);
    float mid=smoothstep(0.05,0.22,y)*(1.0-smoothstep(0.68,0.94,y));
    float outY=y+uQuality*(lift-shoulder)+detail+uDay*day*mid;
    float sat=0.86+0.20*smoothstep(0.035,0.23,y);
    return clamp(vec3(outY)+(rgb-y)*sat,0.0,1.0);
}
