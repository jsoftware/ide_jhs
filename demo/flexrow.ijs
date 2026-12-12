coclass'flexrow'
coinsert'jhs'

HBS=: 0 : 0
       jhclose''
       jhdemo 'flex - textarea beside div'
'hbs'  jhb  'HBS'
'css'   jhb  'CSS'
'silly' jhb 'silly'

jhflexa
 jhflexrowa NB. side by side
  'ta'jhtextarea''
  'tb'jhdiv'' 
 jhflexrowz
jhflexz

'footer'jhhn 3;'footer'
)

CSS=: 0 : 0
#ta{<PS_FONTCODE>;<PS_FLEX>;width:50%;}
#tb{<PS_FLEX>;width:50%;}
)

create=: {{)v
('set ta *','jhtextarea',LF,sillytext);'set tb *','<span style="color:blue;font-size:3rem;">jhdiv</span><br>',sillytext
}}

ev_create=: {{ jhrcmds create'' }}
ev_hbs_click=: {{ jhrcmds 'set ta *',HBS }}
ev_css_click=: {{ jhrcmds 'set tb *',CSS rplc LF;'<br>' }}
ev_silly_click=: {{ jhrcmds create'' }}
