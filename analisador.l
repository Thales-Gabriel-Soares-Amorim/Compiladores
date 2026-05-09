%option noyywrap nodefault yylineno caseless

%{
#include <stdio.h>
%}

/* Definições de Expressões Regulares baseadas na sua regra */
DIGITO      [0-9]
LETRA       [a-zA-Z]
ID          {LETRA}({LETRA}|{DIGITO})*
NUM         {DIGITO}+(\.{DIGITO}+)?([Ee][+-]?{DIGITO}+)?

%%

"{"[^}]*"}"          { /* ignora comentarios */ }

    /* Palavras-Chave (Negrito na sua gramática) */
"program"|"var"|"procedure"|"begin"|"end"|"if"|"then"|"else"|"while"|"do"|"integer"|"real"|"not"          { printf("PALAVRA-CHAVE: %s\n", yytext); }

    /* Operadores Atribuicao */
":="                { printf("ASSIGNOP: %s\n", yytext); }

    /* Operadores Relacionais (relops) */
"="|">"|"<"|">="|"<="|"<>" { printf("RELOP: %s\n", yytext); }

    /* Operadores Aditivos (addops) */
"+"|"-"|"or"        { printf("ADDOP: %s\n", yytext); }

    /* Operadores Multiplicativos (mulops) */
"*"|"/"|"div"|"mod"|"and"   { printf("MULOP: %s\n", yytext); }

    /* Identificadores e Números */
{ID}                { printf("IDENTIFICADOR: %s\n", yytext); }
{NUM}               { printf("NUMERO: %s\n", yytext); }

    /* Símbolos de Pontuação */
";"                 { printf("PONTO_VIRGULA: %s\n", yytext); }
":"                 { printf("DOIS_PONTOS: %s\n", yytext); }
","                 { printf("VIRGULA: %s\n", yytext); }
"."                 { printf("PONTO_FINAL: %s\n", yytext); }
"("                 { printf("ABRE_PARENTESE: %s\n", yytext); }
")"                 { printf("FECHA_PARENTESE: %s\n", yytext); }

[ \t\r\n]+          { /* ignora espaços, tabs e quebras de linha */ }

.                   { printf("ERRO LEXICO: caractere '%s' invalido na linha %d\n", yytext, yylineno); }

%%

/* Função principal integrada ao arquivo do Flex */
int main(int argc, char **argv) {
    if(argc > 1) {
        if(!(yyin = fopen(argv[1], "r"))) {
            perror(argv[1]);
            return 1;
        }
    }
    
    yylex();
    return 0;
}