# SPDX-License-Identifier: AGPL-3.0-or-later
"""Repeated blocks are always encapsulated (rule 22): in a step of a test, every watch block (from its `r <test>_<step>_begin` to its outlet)
becomes `p watch_<value>`, and the minimum and maximum watch of one subject become `p partial_<n>`. Only the structure changes; no cord is
added or removed beyond the ones that now go through the new subpatchers' ports."""
import copy
import json
import re
import sys

import layout_style as L
from encapsulate_fixture import make_sub
#: the ids of the boxes of one watch block: r (the begin message), zr, zv (the reset value), h (the holder), c (the check), numbered by block and row
PAT=re.compile(r'^(zr|zv|r|h|c)(\d+)_(\d+)$')


def encapsulate_watch_blocks(step):
    """Wraps every watch block of a step in a subpatcher; returns the number of blocks, 0 if there are fewer than two, -1 if a block does not have one cord in and one out."""
    by={e['box']['id']:e['box'] for e in step['boxes']}
    groups={}
    for i in by:
        m=PAT.match(i)
        if m: groups.setdefault(int(m.group(2)),[]).append(i)
    if len(groups)<2: return 0
    new_boxes=[]; consumed=set(); new_lines=[]; lines=[l['patchline'] for l in step['lines']]
    for k,ids in sorted(groups.items()):
        S=set(ids)
        rbox=next(by[i] for i in ids if PAT.match(i).group(1)=='r')
        name='watch_'+re.sub(r'[^a-z0-9_]','_',rbox['text'].split(' ',1)[1].lower())
        inn=[p for p in lines if p['destination'][0] in S and p['source'][0] not in S]
        out=[p for p in lines if p['source'][0] in S and p['destination'][0] not in S]
        if len(inn)!=1 or len(out)!=1: return -1
        sub=make_sub(step,[{'box':copy.deepcopy(by[i])} for i in ids],[{'patchline':copy.deepcopy(p)} for p in lines if p['source'][0] in S and p['destination'][0] in S])
        sub['boxes'].append({'box':{'id':'in','maxclass':'inlet','numinlets':0,'numoutlets':1,'outlettype':[''],'patching_rect':[20,20,30,30],'index':1,'comment':''}})
        sub['boxes'].append({'box':{'id':'out','maxclass':'outlet','numinlets':1,'numoutlets':0,'patching_rect':[20,200,30,30],'index':1,'comment':''}})
        sub['lines'].append({'patchline':{'source':['in',0],'destination':[inn[0]['destination'][0],inn[0]['destination'][1]]}})
        sub['lines'].append({'patchline':{'source':[out[0]['source'][0],out[0]['source'][1]],'destination':['out',0]}})
        sub['rect']=[100.0,100.0,600.0,500.0]
        L.layout_one(sub,[],name)
        rs=[e['box']['patching_rect'] for e in sub['boxes']]
        sub['rect']=[100.0,100.0,min(1200.0,max(r[0]+r[2] for r in rs)+20),min(800.0,max(r[1]+r[3] for r in rs)+20)]
        nb={'id':'p_'+name,'maxclass':'newobj','text':'p '+name,'numinlets':1,'numoutlets':1,'outlettype':[''],'patching_rect':[by[ids[0]]['patching_rect'][0],by[ids[0]]['patching_rect'][1],len('p '+name)*6.6+8,22.0],'patcher':sub}
        new_boxes.append({'box':nb}); consumed|=S
        new_lines.append({'patchline':{**inn[0],'destination':['p_'+name,0]}})
        new_lines.append({'patchline':{**out[0],'source':['p_'+name,0]}})
    keep=[e for e in step['boxes'] if e['box']['id'] not in consumed]
    step['boxes']=keep+new_boxes
    step['lines']=[l for l in step['lines'] if l['patchline']['source'][0] not in consumed and l['patchline']['destination'][0] not in consumed]+new_lines
    return len(groups)





def group_pairs(step):
    """Groups the `p watch_<subject>_min` and `_max` pair of each subject in `p partial_<n>`; returns the number of groups (0 if fewer than two)."""
    by={e['box']['id']:e for e in step['boxes']}
    groups={}
    for i,e in by.items():
        m=re.match(r'^p_watch_(.+)_(min|max)$',i)
        if m: groups.setdefault(m.group(1),{})[m.group(2)]=i
    groups={k:v for k,v in groups.items() if len(v)==2}
    if len(groups)<2: return 0
    lines=[l['patchline'] for l in step['lines']]
    drop=set(); add=[]; consumed=set(); newbox=[]
    for k,v in groups.items():
        ids=[v['min'],v['max']]; S=set(ids)
        ins=[p for p in lines if p['destination'][0] in S]
        outs=[p for p in lines if p['source'][0] in S]
        if len(ins)!=2 or len(outs)!=2: return -1
        sub={'fileversion':1,'appversion':{},'classnamespace':'box','rect':[100.0,100.0,600.0,400.0],'boxes':[],'lines':[]}
        for e in step['boxes']:
            if e['box']['id'] in S: sub['boxes'].append(copy.deepcopy(e))
        for n,i in enumerate(ins):
            sub['boxes'].append({'box':{'id':f'in{n}','maxclass':'inlet','numinlets':0,'numoutlets':1,'outlettype':[''],'patching_rect':[20+n*130,20,30,30],'index':n+1,'comment':''}})
            sub['lines'].append({'patchline':{'source':[f'in{n}',0],'destination':[i['destination'][0],i['destination'][1]]}})
        for n,o in enumerate(outs):
            sub['boxes'].append({'box':{'id':f'out{n}','maxclass':'outlet','numinlets':1,'numoutlets':0,'patching_rect':[20+n*130,200,30,30],'index':n+1,'comment':''}})
            sub['lines'].append({'patchline':{'source':[o['source'][0],o['source'][1]],'destination':[f'out{n}',0]}})
        L.layout_one(sub,[],k)
        rs=[e['box']['patching_rect'] for e in sub['boxes']]
        sub['rect']=[100.0,100.0,min(1200.0,max(r[0]+r[2] for r in rs)+20),min(800.0,max(r[1]+r[3] for r in rs)+20)]
        name='partial_'+k.lstrip('p') if re.match(r'p\d+$',k) else 'watch_'+k
        txt='p '+name
        nid='p_'+name
        old=by[ids[0]]['box']['patching_rect']
        newbox.append({'box':{'id':nid,'maxclass':'newobj','text':txt,'numinlets':2,'numoutlets':2,'outlettype':['',''],'patching_rect':[old[0],old[1],len(txt)*6.6+8,22.0],'patcher':sub}})
        consumed|=S
        for n,i in enumerate(ins): add.append({'patchline':{**i,'destination':[nid,n]}})
        for n,o in enumerate(outs): add.append({'patchline':{**o,'source':[nid,n]}})
    step['boxes']=[e for e in step['boxes'] if e['box']['id'] not in consumed]+newbox
    step['lines']=[l for l in step['lines'] if l['patchline']['source'][0] not in consumed and l['patchline']['destination'][0] not in consumed]+add
    return len(groups)
