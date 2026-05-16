#pragma bind_symbol ( aPosition.xyz , v0 )
#pragma bind_symbol ( aColor.xyzw , v1 )
#pragma bind_symbol ( aTexCoord.xy , v2 )
#pragma bind_symbol ( bTexCoord.xy , v3 )
#pragma bind_symbol ( WORLDVIEWPROJ , c0 , c3 )
#pragma bind_symbol ( WORLDVIEW , c4 , c7 )
#pragma bind_symbol ( PROJ , c8 , c11 )
#pragma bind_symbol ( FOG_COLOR , c12 )
#pragma bind_symbol ( FOG_CONTROL , c13 )
#pragma bind_symbol ( RENDER_DISTANCE , c14 )
#pragma bind_symbol ( VIEWPORT_DIMENSION , c15 )
#pragma bind_symbol ( CURRENT_COLOR , c16 )
#pragma bind_symbol ( CHUNK_ORIGIN_AND_SCALE , c17 )
#pragma bind_symbol ( VIEW_POS , c18 )
#pragma bind_symbol ( FAR_CHUNKS_DISTANCE , c19 )
#pragma bind_symbol ( ENABLE_FOG , b1 )
#pragma bind_symbol ( ALLOW_FADE , b2 )

#pragma output_map ( position , o0 )
#pragma output_map ( color , o1 )
#pragma output_map ( texcoord0 , o2 )
#pragma output_map ( texcoord1 , o3 )

def c32, 1.000000, -1.000000, 1.000000, 1.000000
def c33, 0.003922, 0.003922, 0.003922, 0.003922
def c34, 0.00001526, 0.00001526, 0.00001526, 0.00001526
def c35, 0.000000, 0.000000, 0.000000, 0.000000
def c51, 0.000000, 1.000000, 0.025000, 0.022346
def c52, 0.679993, 0.949997, 0.000450, 1.799988
def c53, 0.919998, 0.949997, 1.000000, 1.000000
def c54, 0.279999, 0.179998, -0.040000, 0.000000
def c55, 0.160000, 0.120000, 0.040000, 0.000000
def c56, 0.000028, 0.179998, 0.179998, 0.000000
def c57, 0.299999, 0.589996, 0.110000, 0.699997
def c58, 0.480000, 0.659996, 0.000000, 0.000000
def c59, 0.001600, 0.820000, 1.099991, 0.719994
def c60, 0.279999, 0.000000, 0.000000, 0.000000

normalizedepth:
mul r0.z, r0.zzzz, r0.wwww
add r0.z, -c51.zzzz, r0.zzzz
mul r0.z, c51.wwww, r0.zzzz
endnormalizedepth:

main:
mul r0.xyz, c17.wwww, v0.xyzz
add r1.xyz, c17.xyzz, r0.xyzz
mov r1.w, c32.xxxx
mov r3, r1
dp4 r2.x, c4, r1
dp4 r2.y, c5, r1
dp4 r2.z, c6, r1
dp4 r2.w, c7, r1
dp4 r0.x, c8, r2
dp4 r0.y, c9, r2
dp4 r0.z, c10, r2
dp4 r0.w, c11, r2
mov r0.xyz, r0.yxzz
mul o0, c32, r0
mul r6, c33, v1
mov r4.xyz, c18.xyzz
add r4.xyz, r3.xyzz, -r4.xyzz
dp3 r4.x, r4.xyzz, r4.xyzz
mul r4.y, c52.zzzz, r4.xxxx
add r4.y, c32.xxxx, -r4.yyyy
max r4.y, c35.xxxx, r4.yyyy
min r4.y, c32.xxxx, r4.yyyy
mul r5.x, c52.yyyy, r4.yyyy
add r5.x, c52.xxxx, r5.xxxx
min r5.x, c52.wwww, r5.xxxx
mul r7.xyz, r6.xyzz, r5.xxxx
dp3 r12.x, c57, r6
mul r12.z, r12.xxxx, r12.xxxx
mul r12.y, c58.xxxx, r12.zzzz
add r12.y, c57.wwww, r12.yyyy
min r12.y, c32.xxxx, r12.yyyy
max r12.y, c58.yyyy, r12.yyyy
mul r7.xyz, r7.xyzz, r12.yyyy
mul r13.x, c59.xxxx, r3.yyyy
add r13.x, c59.yyyy, r13.xxxx
min r13.x, c59.zzzz, r13.xxxx
max r13.x, c59.wwww, r13.xxxx
mul r7.xyz, r7.xyzz, r13.xxxx
mul r14.xyz, c60.xxxx, r6.xyzz
add r7.xyz, r7.xyzz, r14.xyzz
mul r8.xyz, c54.xyzz, r4.yyyy
add r8.xyz, c53.xyzz, r8.xyzz
mul r7.xyz, r7.xyzz, r8.xyzz
mul r8.x, r4.yyyy, r4.yyyy
mul r8.xyz, c55.xyzz, r8.xxxx
add r7.xyz, r7.xyzz, r8.xyzz
mul r9.x, c56.xxxx, r4.xxxx
add r9.x, -c56.yyyy, r9.xxxx
max r9.x, c35.xxxx, r9.xxxx
min r9.x, c32.xxxx, r9.xxxx
mul r9.x, c56.zzzz, r9.xxxx
add r9.y, c32.xxxx, -r9.xxxx
mul r7.xyz, r7.xyzz, r9.yyyy
mul r10.xyz, c12.xyzz, r9.xxxx
add r7.xyz, r7.xyzz, r10.xyzz
max r7.xyz, c35.xxxx, r7.xyzz
min r7.xyz, c32.xxxx, r7.xyzz
mov r7.w, r6.wwww
mov o1, r7
mov r11, c35
mul r0, c34, v2
slti r1, r0, r11
add r2, r0, r1
mov o2, r2
mul r0, c34, v3
slti r1, r0, r11
add r2, r0, r1
mov o3, r2
end
ret
endmain:

