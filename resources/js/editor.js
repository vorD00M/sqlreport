document.addEventListener('DOMContentLoaded', function () {
    var textarea = document.getElementById('sql_query');
    if (!textarea) return;


    var forbidden = /(INSERT|UPDATE|DELETE|TRUNCATE|CREATE|DROP|ALTER|REPLACE|CALL|EXEC|GRANT|REVOKE)/i;


    var editor = CodeMirror.fromTextArea(textarea, {
        mode: 'text/x-sql',
        lineNumbers: true,
        matchBrackets: true,
        indentWithTabs: true,
        smartIndent: true
    });


    function validateSQL() {
        var value = editor.getValue();
        var warning = document.getElementById('sql-warning');
        var saveBtn = document.getElementById('saveBtn');


        if (forbidden.test(value)) {
            warning.style.display = 'block';
            saveBtn.disabled = true;
        } else {
            warning.style.display = 'none';
            saveBtn.disabled = false;
        }
    }


    editor.on('change', validateSQL);
    validateSQL();
});