select
    m.unique_id,
    c.column_name
from {{ info_schema('models') }} as m
inner join {{ info_schema('node_columns') }} as c
    on m.unique_id = c.node_unique_id
where m.enabled
    and m.package_name = (
        select project_name
        from {{ info_schema('project') }}
    )
    and trim(coalesce(c.description, '')) = ''
