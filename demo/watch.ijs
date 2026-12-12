coclass'watch'
coinsert'jhs'

HBS=: 0 : 0
jhclose''
jhdemo 'watch an expression'
'run'jhb'run'
'sentence'jhtext'<SENTENCE>';30
jhflex 'display'jhdiv''
)

CSS=: 0 : 0
#sentence,#display{<PS_FONTCODE>}
#display{<PS_FLEX>}   
)

ev_create=: 3 : 0
t=. (''-:y){::y;<'+\".''?>:i.2 3''' NB. y or default
'jhspage y must be string' assert 2=3!:0 t
jhrcmds ('set sentence *',t);'set display *',calc t
)

calc=: 3 : 0
try. r=. ":do__ y catch. r=. 13!:12'' end. 
if. 2=$$r do. r=. ,r,.LF end.
utf8_from_jboxdraw jhtmlfroma fmt0 r
)

ev_run_click=: {{ 
jhrcmds 'set display *',calc getv'sentence' }}

ev_sentence_enter=: ev_run_click
