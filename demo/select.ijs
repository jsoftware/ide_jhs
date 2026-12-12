coclass'select'
coinsert'jhs'

HBS=: 0 : 0
jhclose''
jhdemo 'select demo to run'
'tab'  jhrad 'tab'; 0;'spec';'';'';'~'
'term' jhrad 'term';0;'spec';'';'';'~'
'xywh' jhrad 'xywh';1;'spec';'';'';'~'
jhbr
'pick'jhselect (populate'');1;1
'action'jhdiv''
)

CSS=: 0 : 0
#action{<PS_FONTCODE>} 

select,
::picker(select) {
  appearance: base-select;
}

option {
  padding: 4px 8px;
  color: red;
  min-height: unset;
}

)

populate=: 3 : 0
fs=. 1 dir '~addons/ide/jhs/demo/*.ijs'
n=. _4}.each }.each (fs i:each '/')}.each fs
c=. 1>.12-;#each n

r=. ''
for_j. i.#fs do.
 f=. ;j{fs
 t=. fread f
 i=. 1 i.~'jhdemo' E. t
 if. i=#t do.
  a=. 'jhdemo not found'
 else.
  a=. 4}.i}.t
  a=. }.(a i.'''')}.a
  a=. (a i.''''){.a
 end.
 r=. r,' ',(;j{n),(' '#~j{c),a,LF
end.
t=. deb each <;._2 r
i=. ;t i. each ' '
name=: i{.each t
text=: }.each i}.each t
)

ev_create=: {{ jhrcmds '' }}

ev_pick_change=: {{)v
'n tab term xywh'=. getvs'pick tab term xywh'
spec=. ((tab,term,xywh)i.'1'){::'tab';'';'10 10 700 700'
n=. ;(text i. <n){name
s=. 'load ''~addons/ide/jhs/demo/',n,'.ijs'''
do__ s
t=. 'sentences run:',LF,'   ',s,LF
s=. '''',n,';',spec,''' jhspage '''''
t=. 'set action *',t,'   ',s
a=. (n,';',spec) pagecmd ''
jhrcmds t;a
}}