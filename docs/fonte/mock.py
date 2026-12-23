# Gera as telas de exemplo do PDF. Uso: python3 mock.py caminho/PressStart2P-Regular.ttf
import sys, random
from PIL import Image, ImageDraw, ImageFont
L,D=(176,175,166),(48,47,38)
F=ImageFont.truetype(sys.argv[1],8)
T=8
def px(im,x,y,art,c=D):
    for j,r in enumerate(art):
        for i,ch in enumerate(r):
            if ch=='#' and 0<=x+i<im.width and 0<=y+j<im.height: im.putpixel((x+i,y+j),c)
def text(im,x,y,s,c):
    m=Image.new('1',im.size,0); ImageDraw.Draw(m).text((x,y),s,font=F,fill=1); im.paste(c,mask=m)
GR=["........","..#...#.",".#.#.#..",".#.#.#..","..##.#..","..#..#..","........","........"]
KID=["..####..",".######.",".#.##.#.",".######.","..####..",".######.","..####..","..#..#.."]
HE=[".##.##..","#######.","#######.",".#####..","..###...","...#....","........","........"]
HO=[".##.##..","#..#..#.","#.....#.",".#...#..","..#.#...","...#....","........","........"]
HH=[".##.##..","####..#.","####..#.",".###.#..","..###...","...#....","........","........"]
ST=["........",".....##.","....#.#.","...#.#..","..#.#...",".#.#....",".##.....","........"]
KEY=["..###...",".#...#..",".#...#..","..###...","...#....","...##...","...#....","...##..."]
SW=["......#.",".....#..","....#...","#..#....",".##.....",".##.....","#..#....","........"]
FACE=["......############......","....##............##....","...#................#...","..#..##############..#..","..#.#..............#.#..",".#.#................#.#.",".#.#................#.#.",".##..####......####..##.",".#....................#.",".#.....##......##.....#.",".#.....##......##.....#.",".#....................#.",".#..........#.........#.",".#..........##........#.","..#..................#..","..#....########......#..","...#..##########....#...","...#.############..##...","....##############.#....",".....#############......","......###########.......",".......#########........",".........#####..........","........................"]
def tree(im,x,y):
    for j in range(40):
        for t in (13,18):
            if j>1: px(im,x+t,y+j,["#"])
    for k in range(0,30,5):
        n=min(12,4+k//2)
        for i in range(n):
            px(im,x+13-i,y+2+k+i//1 if False else y+2+k+i*2//3,["#"]); px(im,x+18+i,y+2+k+i*2//3,["#"])
    px(im,x+14,y,["####"])
def hud(im):
    d=ImageDraw.Draw(im); d.rectangle((0,104,199,119),fill=D); d.line((0,105,199,105),fill=L)
    for i,h in enumerate((HE,HE,HE,HH,HO)): px(im,4+i*9,110,h,L)
    px(im,72,109,SW,L); d.line((134,106,134,119),fill=L)
    px(im,139,109,ST,L); text(im,148,109,"5",L); px(im,168,109,KEY,L); text(im,178,109,"0",L)
def forest():
    random.seed(4); im=Image.new('RGB',(200,120),L)
    for x in range(25):
        for y in range(13):
            e=min(x,24-x)
            if (e<2 or (e==2 and y%3) or y==0 and not 9<x<15): px(im,x*T,y*T,GR)
            c=11+ (y//4)
            if c<=x<c+3:
                for _ in range(5): px(im,x*T+random.randrange(8),y*T+random.randrange(8),["#"])
    tree(im,24,8); tree(im,144,40); tree(im,40,56)
    px(im,128,24,ST); px(im,88,72,GR); px(im,104,72,KID); hud(im); return im
def box(d,x,y,w,h):
    d.rectangle((x,y,x+w-1,y+h-1),fill=D); d.rectangle((x+2,y+2,x+w-3,y+h-3),outline=L); d.rectangle((x+3,y+3,x+w-4,y+h-4),outline=L)
def dialog():
    im=forest(); d=ImageDraw.Draw(im); box(d,24,4,152,48)
    for i,s in enumerate(["Have you seen my","dog? He always","follows the","stumps..."]): text(im,32,12+i*8,s,L)
    d.polygon([(162,46),(168,46),(165,49)],fill=L); box(d,24,52,40,40); px(im,32,60,FACE,L); return im
def tunnel():
    im=Image.new('RGB',(200,120),D); d=ImageDraw.Draw(im)
    w=[(2,3,20,1),(8,3,1,7),(8,9,11,1),(18,3,1,9),(12,5,1,5),(12,5,4,1),(3,3,1,8)]
    for a,b,c,e in w: d.rectangle((a*T,b*T,(a+c)*T-1,(b+e)*T-1),fill=L)
    px(im,10*T,9*T,KID); src=im.copy(); cx,cy=10,9
    for x in range(200):
        for y in range(104):
            r=((x//T-cx)**2+(y//T-cy)**2)**.5
            if r>4.5 or (r>2.3 and (x+y)%2): im.putpixel((x,y),D)
    hud(im); return im
def grid():
    im=forest().resize((1000,600),0); d=ImageDraw.Draw(im)
    for x in range(26): d.line((x*40,0,x*40,600),fill=(200,90,60))
    for y in range(16): d.line((0,y*40,1000,y*40),fill=(200,90,60))
    return im
dialog().resize((1000,600),0).save('tela-dialogo.png'); tunnel().resize((1000,600),0).save('tela-tunel.png'); grid().save('tela-grade.png')
