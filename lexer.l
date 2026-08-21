%{
#include <stdio.h>
#include <stdlib.h>
/* Importa os tokens gerados pelo Bison */
#include "parser.tab.h" 
%}

/* Evita a necessidade de linkar com a biblioteca do flex (-lfl) */
%option noyywrap

%%

[0-9]+      { 
                // Converte o texto em número e envia para o Bison via yylval
                yylval.num = atoi(yytext); 
                return NUM; 
            }
"+"         { return MAIS; }
[ \t]       { /* Ignora espaços em branco */ }
\n          { return FIM; }
.           { printf("Caractere inválido: %s\n", yytext); }

%%
