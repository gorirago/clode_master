# ファイル編集後に実行されるフックのサンプル
# settings.json の hooks.PostToolUse から呼び出されます。
# 標準入力にツール実行の情報（JSON）が渡されます。

$inputJson = [Console]::In.ReadToEnd()

try {
    $data = $inputJson | ConvertFrom-Json
    $filePath = $data.tool_input.file_path
    # ここに処理を書きます（例：フォーマッターの実行、ログ出力など）
    [Console]::Error.WriteLine("[after-edit] 編集されたファイル: $filePath")
} catch {
    # 入力が JSON でない場合は何もしない
}

exit 0  # 0 = 正常終了（Claude の処理を止めない）
