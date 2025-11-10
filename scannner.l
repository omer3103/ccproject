%{
#include <stdio.h>
#include <string.h>

extern FILE *yyin;
int line_num = 1;

void print_tok(const char *type, const char *lexeme) {
    printf("Line %d: %s → %s\n", line_num, type, lexeme);
}

void count_newlines(const char *s) {
    for (; *s; ++s)
        if (*s == '\n') ++line_num;
}
%}

DIGIT       [0-9]
ID          [a-zA-Z_][a-zA-Z0-9_]*

%%

[\r\n]+                   { for (int i = 0; i < yyleng; i++) if (yytext[i]=='\n') line_num++; }
[ \t]+                     { }

"/*"(.|\n)*?"*/"           { count_newlines(yytext); }
"//".*                     { }

\"([^\\\"]|\\.)*\"         { count_newlines(yytext); print_tok("JAW", yytext); }
\'([^\\\'\n]|\\.)\'       { print_tok("CHAR", yytext); }


"detect"    { print_tok("KW_IF", yytext); }
"check"     { print_tok("KW_ELSE", yytext); }
"swim"      { print_tok("KW_FOR", yytext); }
"loop"      { print_tok("KW_WHILE", yytext); }
"surface"   { print_tok("KW_RETURN", yytext); }
"fin"       { print_tok("KW_FUNCTION", yytext); }
"teeth"     { print_tok("KW_INT", "teeth (integer type)"); }   
"flow"      { print_tok("KW_FLOAT", "flow (float type)"); }
"jaw"       { print_tok("KW_STRING", "jaw (string type)"); }
"truth"     { print_tok("KW_BOOL", "truth (boolean type)"); }
"deep"      { print_tok("KW_MAIN", yytext); }
"bite"      { print_tok("KW_CIN", yytext); }
"hide"      { print_tok("KW_COUT", yytext); }
"tide"      { print_tok("KW_CONST", yytext); }
"coral"     { print_tok("KW_CLASS", yytext); }

"chomp"      { print_tok("OP_ADD", yytext); }
"gnaw"       { print_tok("OP_SUB", yytext); }
"clash"      { print_tok("OP_MUL", yytext); }
"slice"      { print_tok("OP_DIV", yytext); }
"tag"        { print_tok("OP_ASSIGN", yytext); }
"hunt"       { print_tok("OP_COMPARE", yytext); }


"waveend"    { print_tok("PUN_SEMICOLON", yytext); }
"current"    { print_tok("PUN_BEGIN", yytext); }
"eff"        { print_tok("PUN_END", yytext); }
"gape"       { print_tok("PUN_PAREN", yytext); }
"nest"       { print_tok("PUN_BRACKET", yytext); }


{DIGIT}+"."{DIGIT}+        { print_tok("FLOW", yytext); }       /* float literal */
{DIGIT}+                    { print_tok("NUMBER", yytext); }    /* integer literal */

{ID}         { print_tok("IDENTIFIER", yytext); }
"@"{ID}      { printf("Line %d: ERROR → %s (invalid identifier)\n", line_num, yytext); }
.            { printf("Line %d: ERROR → %s (invalid token)\n", line_num, yytext); }

%%

int yywrap(void) { return 1; }

int main(int argc, char **argv) {
    if (argc < 2) {
        fprintf(stderr, "Usage: %s source.shark\n", argv[0]);
        return 1;
    }
    FILE *f = fopen(argv[1], "r");
    if (!f) { perror("fopen"); return 1; }
    yyin = f;
    yylex();
    fclose(f);
    return 0;
}

