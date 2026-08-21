%{
#include <stdio.h>
#include <stdlib.h>
int yylex(void);
void yyerror(const char *s);
%}

/* 2. Crie esta união para dizer que o compilador usa inteiros */
%union {
    int num;
}

/* 3. Associe o tipo <num> aos tokens e à regra expr */
%token <num> NUM
%token MAIS FIM
%type <num> expr

%%

calc:
    expr FIM { printf("Resultado: %d\n", $1); return 0; }
    ;

expr:
    NUM MAIS NUM { $$ = $1 + $3; }
    ;

%%

/* Função de erro obrigatória pelo Bison */
void yyerror(const char *s) {
    fprintf(stderr, "Erro sintático: %s\n", s);
}

int main(void) {
    printf("Digite uma soma (exemplo: 12+5) e aperte Enter:\n");
    yyparse();
    return 0;
}
