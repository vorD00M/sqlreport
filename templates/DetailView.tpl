{* SQLReport Detail View *}
<div class="container-fluid">
    <h3>{$RECORD->get('name')}</h3>
    <pre class="sql-view">{$RECORD->get('sql_query')}</pre>
    <button class="btn btn-success" id="executeQuery">Выполнить запрос</button>
    <div id="result"></div>
</div>
<script>
    $('#executeQuery').on('click', function(){
        $.post('index.php', {
            module: 'SQLReport',
            action: 'Execute',
            sql: '{$RECORD->get('sql_query')|escape:'javascript'}'
        }, function(data){
            var rows = JSON.parse(data);
            var html = '<table class="table table-bordered"><thead><tr>';
            if(rows.length){
                Object.keys(rows[0]).forEach(function(col){ html += '<th>'+col+'</th>'; });
                html += '</tr></thead><tbody>';
                rows.forEach(function(r){ html += '<tr>';
                    Object.values(r).forEach(function(v){ html += '<td>'+v+'</td>'; });
                    html += '</tr>'; });
                html += '</tbody></table>';
            } else {
                html = 'Нет данных';
            }
            $('#result').html(html);
        });
    });
</script>