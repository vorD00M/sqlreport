<?php
class SQLReport_Save_Action extends Vtiger_Save_Action {
    protected function checkPermission(Vtiger_Request $request) {
        return true;
    }


    public function process(Vtiger_Request $request) {
        $sql = $request->get('sql_query');
        if (!$this->isSafeSQL($sql)) {
            throw new Exception('Обнаружена потенциально опасная команда');
        }
        parent::process($request);
    }


    protected function isSafeSQL($sql) {
        $forbidden = '/\b(INSERT|UPDATE|DELETE|TRUNCATE|CREATE|DROP|ALTER|REPLACE|CALL|EXEC|GRANT|REVOKE)\b/i';
        return !preg_match($forbidden, $sql);
    }
}