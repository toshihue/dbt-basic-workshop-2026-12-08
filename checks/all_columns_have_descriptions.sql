-- チェック: description が設定されていないカラムを検出する
-- 結果が 0 行なら成功、1 行以上なら失敗（検出されたモデルの unique_id とカラム名を表示）
select
    m.unique_id,
    c.column_name
from {{ info_schema('models') }} as m
-- モデルとそのカラムを結び付ける
inner join {{ info_schema('node_columns') }} as c
    on m.unique_id = c.node_unique_id
where m.enabled  -- 有効なモデルのみを対象にする
    and m.package_name = (
        -- このプロジェクト自身のモデルのみを対象にする（パッケージのモデルは除外）
        select project_name
        from {{ info_schema('project') }}
    )
    -- カラムの description が NULL、空文字、または空白のみ
    and trim(coalesce(c.description, '')) = ''
