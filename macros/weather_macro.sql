{% macro function1(x) %}

case 
    when month ({{x}}) in (12,1,2)
    then 'Winter'
    when month({{x}}) in (3,4,5)
    then 'Spring'
    when month({{x}}) in (6,7,8)
    then 'Summer'
    else 'Autumn'
    end
{% endmacro %}

{% macro day_type(x) %}
case
    when dayname({{x}}) in ('Sat','Sun')
    then 'Weekend'
    else 'Businessday'
    end
{% endmacro %}