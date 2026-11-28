# angelscript grammar reference: https://www.angelcode.com/angelscript/sdk/docs/manual/doc_script_bnf.html
# some changes needed to be made as the official reference is not perfect

@{%

const moo = require("moo")

const lexer = moo.compile({
    // TODO comments
    docstring: {
        match:      /"""[^]*"""/,
        lineBreaks: true,
        value:      v => v.slice(3, -3)
    },
    dqstring: {
        match: /"(?:[^\n\\"]|\\(?:\n|[0\\"nrt]|[ux][0-9A-Fa-f]{4}|U[0-9A-Fa-f]{8}))*"/,
        value: v => v.slice(1, -1)
    },
    sqstring: {
        match: /'(?:[^\n\\']|\\(?:\n|[0\\'nrt]|[ux][0-9A-Fa-f]{4}|U[0-9A-Fa-f]{8}))*'/,
        value: v => v.slice(1, -1)
    },
    identifier: {
        match: /[A-Z_a-z][0-9A-Z_a-z]*/,
        type: moo.keywords({
            kw_abstract:   "abstract",
            kw_and:        "and",
            kw_auto:       "auto",
            kw_bool:       "bool",
            kw_break:      "break",
            kw_case:       "case",
            kw_cast:       "cast",
            kw_catch:      "catch",
            kw_class:      "class",
            kw_const:      "const",
            kw_continue:   "continue",
            kw_default:    "default",
            kw_delete:     "delete",
            kw_do:         "do",
            kw_double:     "double",
            kw_else:       "else",
            kw_enum:       "enum",
            kw_explicit:   "explicit",
            kw_external:   "external",
            kw_false:      "false",
            kw_final:      "final",
            kw_float:      "float",
            kw_for:        "for",
            kw_foreach:    "foreach",
            kw_from:       "from",
            kw_funcdef:    "funcdef",
            kw_function:   "function",
            kw_get:        "get",
            kw_if:         "if",
            kw_import:     "import",
            kw_in:         "in",
            kw_inout:      "inout",
            kw_int:        "int",
            kw_int8:       "int8",
            kw_int16:      "int16",
            kw_int32:      "int32",
            kw_int64:      "int64",
            kw_interface:  "interface",
            kw_is:         "is",
            kw_mixin:      "mixin",
            kw_namespace:  "namespace",
            kw_not:        "not",
            kw_null:       "null",
            kw_or:         "or",
            kw_out:        "out",
            kw_override:   "override",
            kw_private:    "private",
            kw_property:   "property",
            kw_protected:  "protected",
            kw_return:     "return",
            kw_set:        "set",
            kw_shared:     "shared",
            kw_super:      "super",
            kw_switch:     "switch",
            kw_this:       "this",
            kw_true:       "true",
            kw_try:        "try",
            kw_typedef:    "typedef",
            kw_uint:       "uint",
            kw_uint8:      "uint8",
            kw_uint16:     "uint16",
            kw_uint32:     "uint32",
            kw_uint64:     "uint64",
            kw_using:      "using",
            kw_void:       "void",
            kw_while:      "while",
            kw_xor:        "xor",
        })
    },
    num_scientific: {
        match: /(?:[0-9](?:'?[0-9])*|[0-9](?:'?[0-9])*\.(?:[0-9](?:'?[0-9])*)?|[0-9]*\.[0-9](?:'?[0-9])*)[Ee](?:[+-]?[0-9](?:'?[0-9])*)?/,
        value: v => {
            if (v.endsWith("E") || v.endsWith("e")) {
                v += "0"  // AS implicitly adds a 0 exponent, JS doesn't
            }
            return Number(v.replaceAll("'", ""))
        }
    },
    num_float: {
        match: /(?:[0-9](?:'?[0-9])*\.(?:[0-9](?:'?[0-9])*)?|[0-9]*\.[0-9](?:'?[0-9])*)[df]?/,
        value: v => parseFloat(v.replaceAll("'", ""))
    },
    num_hexadecimal: {
        match: /0[Xx][0-9A-Fa-f](?:'?[0-9A-Fa-f])*/,
        value: v => parseInt(v.replaceAll("'", ""), 16)  // don't need to replace 0[Xx]
    },
    num_octal: {
        match: /0[Oo][0-7](?:'?[0-7])*/,
        value: v => parseInt(v.replace("O", "").replace("o", "").replaceAll("'", ""), 8)
    },
    num_binary: {
        match: /0[Bb][01](?:'?[01])*/,
        value: v => parseInt(v.replace("0B", "").replace("0b", "").replaceAll("'", ""), 2)
    },
    num_integer: {
        match: /(?:0[Dd])?[0-9](?:'?[0-9])*/,
        value: v => parseInt(v.replace("0D", "").replace("0d", "").replaceAll("'", ""))
    },
    lbrace:      "{",
    rbrace:      "}",
    lbracket:    "[",
    rbracket:    "]",
    lparen:      "(",
    rparen:      ")",
    increment:   "++",
    pluseq:      "+=",
    plus:        "+",
    decrement:   "--",
    minuseq:     "-=",
    dash:        "-",
    poweq:       "**=",
    pow:         "**",
    timeseq:     "*=",
    star:        "*",
    diveq:       "/=",
    slash:       "/",
    modeq:       "%=",
    percent:     "%",
    lshifteq:    "<<=",
    // lshift:      "<<",
    lte:         "<=",
    larrow:      "<",
    rlogshifteq: ">>>=",
    // rlogshift:   ">>>",
    rshifteq:    ">>=",
    // rshift:      ">>",
    gte:         ">=",
    rarrow:      ">",
    and:         "&&",
    andeq:       "&=",
    amp:         "&",
    or:          "||",
    oreq:        "|=",
    bar:         "|",
    xor:         "^^",
    xoreq:       "^=",
    carrot:      "^",
    eq:          "==",
    neq:         "!=",
    assign:      "=",
    scope:       "::",
    colon:       ":",
    semi:        ";",
    comma:       ",",
    ellipses:    "...",
    dot:         ".",
    question:    "?",
    bang:        "!",
    at:          "@",
    tilde:       "~",
    whitespace: {
        match: /\s+/,
        lineBreaks: true
    }
})

function token(d) {
    return {
        token_type: d.type,
        value:      d.value !== d.text ? d.value : undefined,
        text:       d.text,
        offset:     d.offset,
        line:       d.line,
        col:        d.col,
    }
}

%}

@lexer lexer

script -> _ ( ( import | enum | typedef | class | mixin | interface | funcdef | virt_prop | var | func | namespace | using | %semi ) _ ):* {% d => {
    return {
        parse_type: "script",
        children:   d[1] ? d[1].map(v => v[0][0]) : []
    }
} %}

import -> %kw_import _ type _ ( %amp _ ):? id _ param_list _ ( func_attr _ ):? %kw_from _ %string _ %semi {% d => {
    return {
        parse_type: "import",
        type:       d[2],
        ref:        !!d[4],
        name:       d[5],
        params:     d[7],
        attr:       d[9],
        module:     d[12]
    }
} %}

using -> %kw_using _ %kw_namespace _ id _ ( %scope _ id _ ):* %semi {% d => {
    ret = {
        parse_type: "using",
        ids:        [ d[4] ]
    }
    if (d[6]) {
        ret.ids.push(...d[6].map(v => v[2]))
    }
    return ret
} %}

namespace -> %kw_namespace _ id _ ( %scope _ id _ ):* %lbrace script %rbrace {% d => {
    ret = {
        parse_type: "namespace",
        ids:        [ d[2] ],
        script:     d[6]
    }
    if (d[4]) {
        ret.ids.push(...d[4].map(v => v[2]))
    }
    return ret
} %}

enum -> ( ( %kw_shared | %kw_external ) _ ):* %kw_enum _ id _ ( %colon _ int_type _ ):? %semi {% d => {
    return {
        parse_type: "enum",
        mods:       d[0] ? d[0].map(v => token(v[0][0])) : [],
        name:       d[3],
        type:       d[5] ? token(d[5][2]) : null
    }
} %}
enum -> ( ( %kw_shared | %kw_external ) _ ):* %kw_enum _ id _ ( %colon _ int_type _ ):? %lbrace _ id _ ( %assign _ expr _ ):? ( %comma _ id _ ( %assign _ expr _ ):? ):* %rbrace {% d => {
    ret = {
        parse_type: "enum",
        mods:       d[0] ? d[0].map(v => token(v[0][0])) : [],
        name:       d[3],
        type:       d[5] ? token(d[5][2]) : null,
        children:   [ {
            key:   d[8],
            value: d[10] ? d[10][2] : null
        } ]
    }
    if (d[11]) {
        ret.children.push(...d[11].map(v => {
            return {
                key:   v[2],
                value: v[4] ? v[4][2] : null
            }
        }))
    }
    return ret
} %}

funcdef -> ( ( %kw_external | %kw_shared ) _ ):* %kw_funcdef _ type _ ( %amp _ ):? id _ param_list _ %semi {% d => {
    return {
        parse_type: "funcdef",
        mods:       d[0] ? d[0].map(v => token(v[0][0])) : [],
        type:       d[3],
        ref:        !!d[5],
        name:       d[6],
        params:     d[8]
    }
} %}

func -> ( ( %kw_shared | %kw_external ) _ ):* ( ( %kw_private | %kw_protected ) _ ):? ( ( type ( _ %amp ):? | %tilde ) _ ):? id _ param_list _ ( %kw_const _ ):? ( func_attr _ ):? ( %semi | stat_block ) {% d => {
    return {
        parse_type: "func",
        mods:       d[0] ? d[0].map(v => token(v[0][0])) : [],
        vis:        d[1] ? token(d[1][0][0]) : null,
        type:       d[2] ?? null,
        name:       d[3],
        params:     d[5],
        const:      !!d[7],
        attr:       d[8] ? d[8][0] : null,
        stmt:       d[9][0]
    }
} %}

virt_prop -> ( ( %kw_private | %kw_protected ) _ ):? type _ ( %amp _ ):? id _ %lbrace _ ( ( %kw_get | %kw_set ) _ ( %kw_const _ ):? ( func_attr _ ):? ( stat_block | %semi ) _ ):* %rbrace {% d => {
    ret = {
        parse_type: "virt_prop",
        vis:        d[0] ? token(d[0][0][0]) : null,
        type:       d[1],
        ref:        !!d[3],
        name:       d[4],
        children:   []
    }
    if (d[8]) {
        ret.children.push(...d[8].map(v => {
            return {
                prop_type: token(v[0][0]),
                const:     !!v[2],
                attr:      v[3] ? v[3][0] : null,
                stmt:      v[4][0]
            }
        }))
    }
    return ret
} %}

interface -> ( ( %kw_external | %kw_shared ) _ ):* %kw_interface _ id _ %semi {% d => {
    return {
        parse_type: "interface",
        mods:       d[0] ? d[0].map(v => token(v[0][0])) : [],
        name:       d[3]
    }
} %}
interface -> ( ( %kw_external | %kw_shared ) _ ):* %kw_interface _ id _ ( inheritance _ ):? %lbrace _ ( ( virt_prop | interface_method ) _ ):* %rbrace {% d => {
    return {
        parse_type:  "interface",
        mods:        d[0] ? d[0].map(v => token(v[0][0])) : [],
        name:        d[3],
        inheritance: d[5] ? d[5][0] : null,
        children:    d[8] ? d[8].map(v => v[0][0]) : []
    }
} %}

inheritance -> %colon _ id ( _ %comma _ id ):* {% d => {
    ret = {
        parse_type: "inheritance",
        children:   [ d[2] ]
    }
    if (d[3]) {
        ret.children.push(...d[3].map(v => v[3]))
    }
    return ret
} %}

mixin -> %kw_mixin _ class {% d => {
    d[2].mods.splice(0, 0, token(d[0]))
    return d[2]
} %}

class -> ( ( %kw_shared | %kw_abstract | %kw_final | %kw_external ) _ ):* %kw_class _ id _ %semi {% d => {
    return {
        parse_type: "class",
        mods:       d[0] ? d[0].map(v => token(v[0][0])) : [],
        name:       d[3]
    }
} %}
class -> ( ( %kw_shared | %kw_abstract | %kw_final | %kw_external ) _ ):* %kw_class _ id _ ( inheritance _ ):? %lbrace _ ( ( virt_prop | func | var | funcdef ) _ ):* %rbrace {% d => {
    return {
        parse_type:  "class",
        mods:        d[0] ? d[0].map(v => token(v[0][0])) : [],
        name:        d[3],
        inheritance: d[5] ? d[5][0] : null,
        children:    d[8] ? d[8].map(v => v[0][0]) : []
    }
} %}

var -> ( ( %kw_private | %kw_protected ) _ ):? type _ var_assign _ ( %comma _ var_assign _ ):* %semi {% d => {
    ret = {
        parse_type: "var",
        mod:        d[0] ? d[0][0][0] : null,
        type:       d[1],
        children:   [ d[3] ]
    }
    if (d[5]) {
        ret.children.push(...d[5].map(v => v[2]))
    }
    return ret
} %}

var_assign -> id ( _ ( ( %assign _ ( init_list | expr ) ) | arg_list ) ):? {% d => {
    ret = {
        parse_type: "var_assign",
        key:        d[0],
        value:      null
    }
    if (d[1]) {
        if (Array.isArray(d[1][1][0])) {
            ret.value = d[1][1][0][2][0]
        } else {
            ret.value = d[1][1][0]
        }
    }
    return ret
} %}

typedef -> %kw_typedef _ prim_type _ id _ %semi {% d => {
    return {
        parse_type: "typedef",
        old:        token(d[2]),
        new:        d[4]
    }
} %}

interface_method -> type _ ( %amp _ ):? id _ param_list _ ( %kw_const _ ):? %semi {% d => {
    return {
        parse_type: "interface_method",
        type:       d[0],
        ref:        !!d[2],
        name:       d[3],
        params:     d[5],
        const:      !!d[7]
    }
} %}

stat_block -> %lbrace _ ( ( var | statement | using ) _ ):* %rbrace {% d => {
    return {
        parse_type: "stat_block",
        children:   d[2] ? d[2].map(v => v[0][0]) : []
    }
} %}

param_list -> %lparen _ ( ( %kw_void | param_list_inner ) _ ):? %rparen {% d => {
    ret = {
        parse_type: "param_list",
        children:   []
    }
    if (d[2]) {
        if (d[2][0][0].hasOwnProperty("children")) {
            ret.children = d[2][0][0].children
        } else {
            ret.children.push(token(d[2][0][0]))
        }
    }
    return ret
} %}

param_list_inner -> param_list_item ( _ %comma _ param_list_item ):* {% d => {
    ret = {
        parse_type: "param_list_inner",
        children:   [ d[0] ]
    }
    if (d[1]) {
        ret.children.push(...d[1].map(v => v[3]))
    }
    return ret
} %}

param_list_item -> type _ ( type_mod _ ):? ( %ellipses | %identifier ( _ %assign _ expr ):? ) {% d => {
    return {
        parse_type: "param_list_item",
        type:       d[0],
        type_mod:   d[2] ? d[2][0] : null,
        key:        token(d[3][0]),
        value:      d[3].length === 2 && d[3][1] ? d[3][1][3] : null
    }
} %}

type_mod -> %amp ( _ ( %kw_in | %kw_out | %kw_inout ) ):? {% d => {
    ret = {
        parse_type: "type_mod",
        children:   [ token(d[0]) ]
    }
    if (d.length > 1 && d[1]) {
        ret.children.push(token(d[1][1][0]))
    }
    return ret
} %}

type -> ( %kw_const _ ):? ( scope _ ):? data_type ( _ templ_type_list ):? ( _ %lbracket ( _ %rbracket ) | _ %at ( _ %kw_const ):? ):* {% d => {
    return {
        parse_type: "type",
        const:      d[0] ? token(d[0][0]) : null,
        scope:      d[1] ? d[1][0] : null,
        name:       d[2],
        template:   d[3] ? d[3][1] : null,
        mods:       d[4].map(v => [
            token(v[1]),
            v[2] ? token(v[2][1]) : null
        ])
    }
} %}

templ_type_list -> %larrow _ type _ ( %comma _ type _ ):* %rarrow {% d => {
    ret = {
        parse_type: "templ_type_list",
        children:   [ d[2] ]
    }
    if (d[4]) {
        ret.children.push(...d[4].map(v => v[2]))
    }
    return ret
} %}

init_list -> %lbrace _ ( ( init_list_item _ %comma _ ):* init_list_item _ ( %comma _ ):? ):? %rbrace {% d => {
    ret = {
        parse_type: "init_list",
        children:   []
    }
    if (d[2]) {
        if (d[2][0]) {
            ret.children.push(...d[2][0].map(v => v[0]))
        }
        ret.children.push(d[2][1])
    }
    return ret
} %}

init_list_item -> (
    assign
    | init_list
) {% d => d[0][0] %}

scope -> ( %scope _ ):? id _ ( %scope _ id _ ):* ( templ_type_list _ ):? %scope {% d => {
    ret = {
        parse_type: "scope",
        global:     !!d[0],
        children:   [ d[1] ],
        template:   d[4] ? d[4][0] : []
    }
    if (d[3]) {
        ret.children.push(...d[3].map(v => v[2]))
    }
    return ret
} %}

data_type -> (
    %identifier
    | prim_type
    # | %question
    | %kw_auto
    | %kw_void
) {% d => token(d[0][0]) %}

prim_type -> (
    int_type
    | %kw_float
    | %kw_double
    | %kw_bool
) {% d => d[0][0] %}

int_type -> (
    %kw_int
    | %kw_int8
    | %kw_int16
    | %kw_int32
    | %kw_int64
    | %kw_uint
    | %kw_uint8
    | %kw_uint16
    | %kw_uint32
    | %kw_uint64
) {% d => d[0][0] %}

func_attr -> func_attr_kw ( _ func_attr_kw ):* {% d => {
    ret = {
        parse_type: "func_attr",
        children:   [ d[0] ]
    }
    if (d[1]) {
        ret.children.push(...d[1].map(v => v[1]))
    }
    return ret
} %}

func_attr_kw -> (
    %kw_override
    | %kw_final
    | %kw_explicit
    | %kw_property
    | %kw_delete
) {% d => token(d[0][0]) %}

statement -> (
    if
    | for
    | foreach
    | while
    | return
    | stat_block
    | break
    | continue
    | do_while
    | switch
    | expr_stat
    | try
) {% d => d[0][0] %}

expr_stat -> ( assign _ ):? %semi {% d => {
    return {
        parse_type: "expr_stat",
        expr:       d[0] ? d[0][0] : null
    }
} %}

switch -> %kw_switch _ %lparen _ assign _ %rparen _ %lbrace _ ( case _ ):* %rbrace {% d => {
    return {
        parse_type: "switch",
        switch:     d[4],
        children:   d[10] ? d[10].map(v => v[0]) : []
    }
} %}

if -> %kw_if _ %lparen _ assign _ %rparen _ statement ( _ %kw_else _ statement ):? {% d => {
    return {
        parse_type: "if",
        if:         d[4],
        stmt:       d[8],
        else:       d[9] ? d[9][3] : null
    }
} %}

try -> %kw_try _ stat_block _ %kw_catch _ stat_block {% d => {
    return {
        parse_type: "try",
        try:        d[2],
        catch:      d[6]
    }
} %}

for -> %kw_for _ %lparen _ ( var | expr_stat ) _ expr_stat _ ( assign _ ( %comma _ assign _ ):* ):? %rparen _ statement {% d => {
    ret = {
        parse_type: "for",
        init:       d[4][0],
        pre:        d[6],
        post:       [],
        stmt:       d[11]
    }
    if (d[8]) {
        ret.post.push(d[8][0])
        if (d[8][2]) {
            ret.post.push(...d[8][2].map(v => v[2]))
        }
    }
    return ret
} %}

foreach -> %kw_foreach _ %lparen _ type _ id _ ( %comma _ type _ id _ ):* %colon _ assign _ %rparen _ statement {% d => {
    ret = {
        parse_type: "foreach",
        vars:       [ [
            d[4],
            d[6]
        ] ],
        arr:        d[11],
        stmt:       d[15]
    }
    if (d[8]) {
        ret.vars.push(...d[8].map(v => {
            return [
                v[2],
                v[4]
            ]
        }))
    }
    return ret
} %}

while -> %kw_while _ %lparen _ assign _ %rparen _ statement {% d => {
    return {
        parse_type: "while",
        while:      d[4],
        stmt:       d[8]
    }
} %}

do_while -> %kw_do _ statement _ %kw_while _ %lparen _ assign _ %rparen _ %semi {% d => {
    return {
        parse_type: "do_while",
        do:         d[2],
        while:      d[8]
    }
} %}

return -> %kw_return _ ( assign _ ):? %semi {% d => {
    return {
        parse_type: "return",
        return:     d[2] ? d[2][0] : null
    }
} %}

break -> %kw_break _ %semi {% d => token(d[0]) %}

continue -> %kw_continue _ %semi {% d => token(d[0]) %}

expr -> expr_term ( _ expr_op _ expr_term ):* {% d => {
    return {
        parse_type: "expr",
        term:       d[0],
        terms:      d[1] ? d[1].map(v => {
            return {
                op:   v[1],
                term: v[3]
            }
        }) : []
    }
} %}

case -> ( %kw_case _ expr | %kw_default ) _ %colon ( _ statement ):* {% d => {
    return {
        parse_type: "case",
        label:      d[0],
        children:   d[3] ? d[3].map(v => v[1]) : []
    }
} %}

# first group is ignored, I don't understand this
# something like "int = { }" is valid under this rule - why?
expr_term -> ( type _ %assign _ ):? init_list {% d => {
    return {
        parse_type: "expr_term",
        pre:        [],
        value:      d[1],
        post:       []
    }
} %}
expr_term -> ( expr_pre_op _ ):* expr_value ( _ expr_post_op ):* {% d => {
    return {
        parse_type: "expr_term",
        pre:        d[0] ? d[0].map(v => v[0]) : [],
        value:      d[1],
        post:       d[2] ? d[2].map(v => v[1]) : []
    }
} %}

expr_value -> %kw_void {% d => token(d[0]) %}
expr_value -> %lparen _ assign _ %rparen {% d => d[2] %}
expr_value -> (
    construct_call
    | func_call
    | var_access
    | cast
    | literal
    | lambda
) {% d => d[0][0] %}

construct_call -> type _ arg_list {% d => {
    return {
        parse_type: "construct_call",
        type:       d[0],
        children:   d[2]
    }
} %}

expr_pre_op -> (
    %dash
    | %plus
    | %bang
    | %increment
    | %decrement
    | %tilde
    | %at
) {% d => token(d[0][0]) %}

expr_post_op -> arg_list {% d => {
    return {
        parse_type: "expr_post_op",
        sub_type:   "fn1",
        children:   d[0].children
    }
} %}
expr_post_op -> %dot _ ( func_call | id ) {% d => {
    return {
        parse_type: "expr_post_op",
        sub_type:   "dot",
        children:   [ d[2][0] ]
    }
} %}
expr_post_op -> ( %increment | %decrement ) {% d => {
    return {
        parse_type: "expr_post_op",
        sub_type:   "inc",
        children:   [ token(d[0][0]) ]
    }
} %}
expr_post_op -> %lbracket _ ( arg_list_inner _ ):? %rbracket {% d => {
    return {
        parse_type: "expr_post_op",
        sub_type:   "fn2",
        children:   d[2] ? d[2][0].children : []
    }
} %}

cast -> %kw_cast _ %larrow _ type _ %rarrow _ %lparen _ assign _ %rparen {% d => {
    return {
        parse_type: "cast",
        type:       d[4],
        expr:       d[10]
    }
} %}

lambda -> %kw_function _ %lparen _ ( lambda_item _ ( %comma _ lambda_item _ ):* ):? %rparen _ stat_block {% d => {
    ret = {
        parse_type: "lambda",
        children:   [],
        stmt:       d[7]
    }
    if (d[4]) {
        ret.children.push(d[4][0])
        if (d[4][2]) {
            ret.children.push(...d[4][2].map(v => v[2]))
        }
    }
    return ret
} %}

lambda_item -> ( type _ type_mod _ ):? id:? {% d => {
    return {
        parse_type: "lambda_item",
        type:       d[0] ? d[0][0] : null,
        type_mod:   d[0] ? d[0][2] : null,
        id:         d[1] ??          null
    }
} %}

func_call -> ( scope _ ):? id _ ( templ_type_list _ ):? arg_list {% d => {
    return {
        parse_type: "func_call",
        scope:      d[0] ? d[0][0] : null,
        name:       d[1],
        template:   d[3] ? d[3][0] : null,
        args:       d[4]
    }
} %}

var_access -> ( scope _ ):? id {% d => {
    return {
        parse_type: "var_access",
        scope:      d[0] ? d[0][0] : null,
        var:        d[1]
    }
} %}

arg_list -> %lparen _ ( arg_list_inner _ ):? %rparen {% d => {
    return {
        parse_type: "arg_list",
        children:   d[2] ? d[2][0].children : []
    }
} %}

arg_list_inner -> ( id _ %colon _ ):? assign ( _ %comma _ ( id _ %colon _ ):? assign ):* {% d => {
    ret = {
        parse_type: "arg_list_inner",
        children:   [ {
            key:   d[0] ? d[0][0] : null,
            value: d[1]
        } ]
    }
    if (d[2]) {
        ret.children.push(...d[2].map(v => {
            return {
                key:   v[3] ? v[3][0] : null,
                value: v[4]
            }
        }))
    }
    return ret
} %}

assign -> condition ( _ assign_op _ assign ):? {% d => {
    return {
        parse_type: "assign",
        condition:  d[0],
        assign:     d[1] ? d[1][3] : null
    }
} %}

condition -> expr ( _ %question _ assign _ %colon _ assign ):? {% d => {
    return {
        parse_type:   "condition",
        expr:         d[0],
        assign_true:  d[1] ? d[1][3] : null,
        assign_false: d[1] ? d[1][7] : null
    }
} %}

expr_op -> (  # TODO op order
    math_op
    | comp_op
    | logic_op
    | bit_op
) {% d => d[0][0] %}

math_op -> (
    %plus
    | %dash
    | %star
    | %slash
    | %percent
    | %pow
) {% d => token(d[0][0]) %}

comp_op -> (
    %eq
    | %neq
    | %larrow
    | %lte
    | %rarrow
    | %gte
    | %kw_is
    | %bang %kw_is
) {% d => token(d[0][0]) %}

logic_op -> (
    %and
    | %or
    | %xor
    | %kw_and
    | %kw_or
    | %kw_xor
) {% d => token(d[0][0]) %}

bit_op -> (
    %amp
    | %bar
    | %carrot
    # | %lshift
    # | %rshift
    # | %rlogshift
) {% d => token(d[0][0]) %}

assign_op -> (
    %assign
    | %pluseq
    | %minuseq
    | %timeseq
    | %diveq
    | %oreq
    | %andeq
    | %xoreq
    | %modeq
    | %poweq
    | %lshifteq
    | %rshifteq
    | %rlogshifteq
) {% d => token(d[0][0]) %}

id -> %identifier {% d => token(d[0]) %}

literal -> number   {% id %}
literal -> string   {% id %}
literal -> boolean  {% d => { d[0].value = d[0].text === "true"; return token(d[0]) } %}
literal -> %kw_null {% d => { d[0].value = null;                 return token(d[0]) } %}

number -> (
    %num_scientific
    | %num_float
    | %num_hexadecimal
    | %num_octal
    | %num_binary
    | %num_integer
) {% d => token(d[0][0]) %}

string -> string ( _ string ):+ {% d => {
    return {
        parse_type: "string",
        children:   [ d[0] ].concat(...d[1].map(v => v[1]))
    }
} %}
string -> (
    %sqstring
    | %dqstring
    | %docstring
) {% d => token(d[0][0]) %}

boolean -> (
    %kw_false
    | %kw_true
) {% d => token(d[0][0]) %}

_ -> %whitespace:*
