coclass'menu'
coinsert'jhs'

HBS=: 0 : 0
jhmenu''

'menu0' jhmenugroup ''
        jhmenulink 'pages';'pages'
'p'    jhmenuitem  'projects';'p'
'help'  jhmenuitem 'help' 
'close' jhmenuitem 'close';'x'
jhmenugroupz''

'pages' jhmenugroup''
'e'   jhmenuitem 'explore';'e'
'f'  jhmenuitem 'find';'f'
jhmenugroupz''

jhdemo'menu creation' NB. header and src edit button
)

ev_create=: {{ jhrcmds '' }}

ev_p_click=: {{ jhrcmds 'alert *no event handler' }}

ev_e_click=: ev_f_click=: ev_p_click
