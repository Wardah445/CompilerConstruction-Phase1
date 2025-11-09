%{
	#include<stdio.h>
	int line_no = 1;
%}
%option noyywrap
%option yylineno

/* REGEX DEFINITIONS */
INTEGER      [-+]?[1-9][0-9]*|0
DECIMAL      [-+]?[0-9]*\.[0-9]+
ID           [a-zA-Z][a-zA-Z0-9]*
STRING       \"([^\\\"]|\\.)*\"
%%


"construct"     { printf("Line %d: KEYWORD->%s\n", yylineno, yytext); }
"declare"       { printf("Line %d: KEYWORD->%s\n", yylineno, yytext); }
"as"            { printf("Line %d: KEYWORD->%s\n", yylineno, yytext); }
"integer"       { printf("Line %d: KEYWORD->%s\n", yylineno, yytext); }
"decimal"       { printf("Line %d: KEYWORD->%s\n", yylineno, yytext); }
"takein"        { printf("Line %d: KEYWORD->%s\n", yylineno, yytext); }
"check"         { printf("Line %d: KEYWORD->%s\n", yylineno, yytext); }
"alter"         { printf("Line %d: KEYWORD->%s\n", yylineno, yytext); }
"repeat_cycle"  { printf("Line %d: KEYWORD->%s\n", yylineno, yytext); }
"repeat_until"  { printf("Line %d: KEYWORD->%s\n", yylineno, yytext); }
"times"         { printf("Line %d: KEYWORD->%s\n", yylineno, yytext); }
"display"       { printf("Line %d: KEYWORD->%s\n", yylineno, yytext); }
"reveal"        { printf("Line %d: KEYWORD->%s\n", yylineno, yytext); }
"seal"          { printf("Line %d: KEYWORD->%s\n", yylineno, yytext); }


{ID}             { printf("Line %d: IDENTIFIER->%s\n", yylineno, yytext); }
{INTEGER}        { printf("Line %d: INTEGER->%s\n", yylineno, yytext); }
{DECIMAL}        { printf("Line %d: DECIMAL->%s\n", yylineno, yytext); }
{STRING}         { printf("Line %d: STRING->%s\n", yylineno, yytext); }

"^="|">"|"#"|"-"|"+"|"="|"<"|"/"   { printf("Line %d: OPERATOR->%s\n", yylineno, yytext); }

"{"|"}"|"["|"]"|"("|")"|":"       { printf("Line %d: PUNCTUATION->%s\n", yylineno, yytext); }

[ \t\r]+         { /* ignore spaces/tabs */ }
\n               { line_no++; }

.                { printf("Line %d: ERROR->%s\n", yylineno, yytext); }
%%
int main()
{
        yylex();
	return 0;
}