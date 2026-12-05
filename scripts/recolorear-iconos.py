#!/usr/bin/env python3
# Uso: recolorear-iconos.py Colorful-Dark-Icons_descomprimido
# Crea ~/.local/share/icons/Colorful-Dark-Red. Tema original: https://www.gnome-look.org/p/2091068
import os,shutil,sys,re
SRC=os.path.abspath(sys.argv[1]); DST=os.path.expanduser('~/.local/share/icons/Colorful-Dark-Red')
shutil.copytree(SRC,DST,symlinks=True)
for root,dirs,files in os.walk(DST):
    for f in dirs+files:
        p=os.path.join(root,f)
        if os.path.islink(p) and (not os.path.exists(p) or not os.path.realpath(p).startswith(os.path.realpath(DST)+os.sep)):
            os.remove(p)
i=os.path.join(DST,'index.theme'); t=open(i,encoding='utf-8').read()
t=re.sub(r'(?m)^(Name(\[[^]]*\])?)=.*',r'\1=Colorful-Dark-Red',t)
t=re.sub(r'(?m)^Inherits=.*','Inherits=Yaru-red,Adwaita,hicolor',t)
open(i,'w',encoding='utf-8').write(t)
sys.argv[1]=DST
import re,sys,os,colorsys
NAMED={'blue':'0000ff','green':'008000','yellow':'ffff00','cyan':'00ffff','magenta':'ff00ff','orange':'ffa500','purple':'800080','lime':'00ff00','aqua':'00ffff'}
def conv(r,g,b):
    h,l,s=colorsys.rgb_to_hls(r/255,g/255,b/255)
    if s<0.18 or max(r,g,b)-min(r,g,b)<30: return None
    # luminancia percibida -> luz del rojo, para conservar sombras
    y=(0.299*r+0.587*g+0.114*b)/255
    l2=min(0.72,max(0.15,0.25+y*0.4))
    return tuple(round(c*255) for c in colorsys.hls_to_rgb(0,l2,max(s,0.75)))
def hx(m):
    v=m.group(1)
    full=''.join(c*2 for c in v) if len(v) in (3,4) else v
    c=conv(*(int(full[i:i+2],16) for i in (0,2,4)))
    return m.group(0) if c is None else '#%02x%02x%02x'%c+full[6:]
def rgb(m):
    c=conv(*(int(m.group(i)) for i in (2,3,4)))
    return m.group(0) if c is None else f'{m.group(1)}{c[0]},{c[1]},{c[2]}'
n=0
for root,_,files in os.walk(sys.argv[1]):
    for f in files:
        p=os.path.join(root,f)
        if not f.endswith('.svg') or os.path.islink(p): continue
        s=open(p,encoding='utf-8',errors='surrogateescape').read()
        t=re.sub(r'(?<!url\()(?<!href=")#([0-9a-fA-F]{8}|[0-9a-fA-F]{6}|[0-9a-fA-F]{3})(?![0-9a-zA-Z_-])',hx,s)
        t=re.sub(r'(rgba?\()\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)',rgb,t)
        t=re.sub(r'((?:fill|stroke|stop-color|color)\s*[:=]\s*"?)(%s)\b'%'|'.join(NAMED),lambda m:m.group(1)+'#%02x%02x%02x'%conv(*(int(NAMED[m.group(2)][i:i+2],16) for i in (0,2,4))),t)
        if t!=s: open(p,'w',encoding='utf-8',errors='surrogateescape').write(t); n+=1
print('svg recoloreados',n)
