-- チェック: description が設定されていないモデルを検出する
-- 結果が 0 行なら成功、1 行以上なら失敗（検出されたモデルの unique_id を表示）
select
    unique_id
from {{ info_schema('models') }}
where enabled  -- 有効なモデルのみを対象にする
    and package_name = (
        -- このプロジェクト自身のモデルのみを対象にする（パッケージのモデルは除外）
        select project_name
        from {{ info_schema('project') }}
    )
    -- description が NULL、空文字、または空白のみのモデル
    and trim(coalesce(description, '')) = ''
