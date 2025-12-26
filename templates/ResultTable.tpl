<table class="table table-bordered">
    <thead>
    <tr>
        {foreach from=$HEADERS item=h}
            <th>{$h}</th>
        {/foreach}
    </tr>
    </thead>
    <tbody>
    {foreach from=$ROWS item=row}
        <tr>
            {foreach from=$row item=cell}
                <td>{$cell}</td>
            {/foreach}
        </tr>
    {/foreach}
    </tbody>
</table>