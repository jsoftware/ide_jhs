coclass'flexcol'
coinsert'jhs'

HBS=: 0 : 0
       jhclose''
       jhdemo 'flex - textarea above div'
'hbs'  jhb  'HBS'
'css'   jhb  'CSS'
'silly' jhb 'silly'

jhflexa NB. base div close - flex active
'tatitle'jhh1'textarea'
'ta'jhtextarea'';10;10
jhflexz NB. reopen main div

'hr'jhline''

jhflexa
'tbtitle'jhh1'jhdiv'
'tb'jhdiv''
jhflexz

'footer'jhhn 3;'footer'
)

CSS=: 0 : 0
#ta{<PS_FONTCODE>;<PS_FLEX>;height:50%;}
#tb{<PS_FLEX>;width:height:50%;}
)

create=: {{)v
('set ta *','jhtextarea',LF,sillytext);'set tb *','<span style="color:blue;font-size:3rem;">jhdiv</span><br>',sillytext
}}

ev_create=: {{ jhrcmds create'' }}
ev_hbs_click=: {{ jhrcmds 'set ta *',HBS }}
ev_css_click=: {{ jhrcmds 'set tb *',CSS rplc LF;'<br>' }}
ev_silly_click=: {{ jhrcmds create'' }}
