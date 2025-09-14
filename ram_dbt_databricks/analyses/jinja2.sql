{% set apples =["fuji", "gala", "honeycrisp","pink lady", "red delicious"] %}

{% for i in apples %}

  {%if i == "honeycrisp"%}

      {%- set i = "Honeycrisp - My Favorite" -%}

          {{i}}
	  
  {% else %}
  
          {{i}}
		  
  {%endif%}

{% endfor %}