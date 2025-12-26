<div id="sql_editor" style="height:320px;border:1px solid #ccc;"></div>

<textarea name="sql_query" id="sql_query" style="display:none;">
{$RECORD_MODEL->get('sql_query')}
</textarea>

<script src="modules/SQLReport/resources/vendor/ace/ace.js"></script>
<script src="modules/SQLReport/resources/vendor/ace/mode-sql.js"></script>
<script src="modules/SQLReport/resources/vendor/ace/theme-textmate.js"></script>

<script>
    var editor = ace.edit("sql_editor");
    editor.setTheme("ace/theme/textmate");
    editor.session.setMode("ace/mode/sql");
    editor.setOptions({
        fontSize: "13px",
        showPrintMargin: false,
        wrap: true
    });

    // initial value
    editor.session.setValue(
        document.getElementById('sql_query').value || ''
    );

    // sync before save
    document.querySelector('form').addEventListener('submit', function () {
        document.getElementById('sql_query').value = editor.getValue();
    });
</script>
