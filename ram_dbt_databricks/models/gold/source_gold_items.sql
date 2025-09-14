with deduped_query as
(

select 
    *,
    row_number() over (partition by id order by updatedate desc) as dedup
from 
    {{ source('source', 'items') }}

)

select
    id,item_name,category,updatedate

from 
    deduped_query
where 
    dedup = 1

