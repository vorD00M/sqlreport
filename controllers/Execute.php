<?php
class SQLReport_Execute_Action extends Vtiger_Action_Controller {
    public function process(Vtiger_Request $request) {
        global $adb;
        $sql = $request->get('sql');
        $query = "SELECT * FROM ($sql) t LIMIT 1000";
        $result = $adb->pquery($query, []);
        $rows = [];
        while ($row = $adb->fetch_array($result)) {
            $rows[] = $row;
        }
        echo json_encode($rows);
    }
}