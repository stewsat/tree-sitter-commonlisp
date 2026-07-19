/**
 * @file Common Lisp language
 * @author Yassin Achengli Benmouais
 * @copyright Stewsat
 * @license BSD
 */

/// <reference types="tree-sitter-cli/dsl" />
// @ts-check

const S = /[a-zA-Z0-9+\-*\/<=>!?@$%^&_~.]+/;

export default grammar({
  name: 'commonlisp',

  extras: $ => [/\s+/, $.comment, $.block_comment],

  word: $ => $.symbol,

  conflicts: $ => [],

  rules: {
    source_file: $ => repeat($._form),

    shebang: $ => token(seq('#!', /.*/)),

    _form: $ => choice(
      $.list,
      $.quoted_form,
      $.backquoted_form,
      $.unquoted_form,
      $.splicing_form,
      $.function_form,
      $.vector,
      $.bit_vector,
      $.readtime_eval,
      $.readtime_conditional,
      $.uninterned_symbol,
      $.reader_macro,
      $._atom,
    ),

    _atom: $ => choice(
      $.number,
      $.string,
      $.character,
      $.keyword,
      $.symbol,
    ),

    list: $ => seq('(', repeat($._form), ')'),

    quoted_form: $ => seq("'", $._form),

    backquoted_form: $ => seq('`', $._form),

    unquoted_form: $ => seq(',', $._form),

    splicing_form: $ => seq(',@', $._form),

    function_form: $ => seq("#'", $._form),

    vector: $ => seq('#(', repeat($._form), ')'),

    bit_vector: $ => token(seq('#*', /[01]+/)),

    readtime_eval: $ => seq('#.', $._form),

    readtime_conditional: $ => seq(
      choice('#+', '#-'),
      $._form,
      $._form,
    ),

    uninterned_symbol: $ => seq('#:', $.symbol),

    reader_macro: $ => seq('#', /[A-Za-z]/, $._form),

    number: $ => token(choice(
      /[+-]?(\d+\.\d*([esfdlESFDL][+-]?\d+)?|\d+[esfdlESFDL][+-]?\d+)/,
      /[+-]?\d+\/\d+/,
      /[+-]?#[xX][0-9a-fA-F]+/,
      /[+-]?#[bB][01]+/,
      /[+-]?#[oO][0-7]+/,
      /[+-]?#[2-9][0-9]?[rR][0-9a-zA-Z]+/,
      /[+-]?\d+/,
    )),

    string: $ => token(seq(
      '"',
      repeat(choice(
        /[^"\\\n]/,
        /\\./,
        /\n/,
      )),
      '"',
    )),

    character: $ => token(choice(
      /#\\[a-zA-Z]+/,
      /#\\./,
    )),

    keyword: $ => token(seq(':', S)),

    symbol: $ => token(choice(
      seq(S, '::', S),
      seq(S, ':', S),
      /\|[^|]*\|/,
      S,
    )),

    comment: $ => token(seq(';', /.*/)),

    block_comment: $ => token(seq(
      '#|',
      /[^|]*(?:\|[^#][^|]*)*/,
      '|#',
    )),
  },
});
