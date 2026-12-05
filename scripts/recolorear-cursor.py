#!/usr/bin/env python3
# Uso: recolorear-cursor.py CARPETA_DEL_TEMA  (modifica la carpeta: usa una copia)
import struct,glob,os,sys
n=0
for p in glob.glob(sys.argv[1]+'/cursors/*'):
    if os.path.islink(p): continue
    d=bytearray(open(p,'rb').read()); assert d[:4]==b'Xcur'
    for i in range(struct.unpack_from('<I',d,12)[0]):
        t,sub,pos=struct.unpack_from('<III',d,16+12*i)
        if t!=0xfffd0002: continue
        w,h=struct.unpack_from('<II',d,pos+16)
        for o in range(pos+36,pos+36+w*h*4,4):
            v=max(d[o],d[o+1],d[o+2]); d[o]=d[o+1]=0; d[o+2]=v
    open(p,'wb').write(d); n+=1
print('recoloreados',n)
