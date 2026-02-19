{% macro get_payment_types() %}
    {{ return(["credit_card", "boleto", "voucher", "debit_card"]) }}
{% endmacro %}