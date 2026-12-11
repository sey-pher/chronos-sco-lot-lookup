Include %occStatus

/// Read-only IPM component for a populated SCO SC namespace.
Class Chronos.SCO.Toolkit.LotLookup Extends %RegisteredObject
{

ClassMethod Next(product As %String, location As %String = "LOC-WARE-001", asOf As %String = "2026-12-11") As %DynamicObject
{
    If asOf'?4N1"-"2N1"-"2N Throw ##class(%Exception.General).%New("INVALID_DATE")
    Set day=$ZDATEH(asOf,3)
    If $ZDATE(day,3)'=asOf Throw ##class(%Exception.General).%New("INVALID_DATE")
    Set first=$ZDATE(day+22,3)
    Set stmt=##class(%SQL.Statement).%New(1)
    Set sql="SELECT TOP 1 uid AS LotId, quantity AS LotQuantity FROM SC_Data.ProductInventory "
    Set sql=sql_"WHERE UPPER(productId)=? AND UPPER(siteLocationId)=? AND UPPER(quantityUom)='EACH' "
    Set sql=sql_"AND quantity BETWEEN 1 AND 9007199254740991 AND quantity=FLOOR(quantity) "
    Set sql=sql_"AND expirationDate>=CAST(? AS DATE) ORDER BY expirationDate,uid"
    Set sc=stmt.%Prepare(sql,1)
    $$$ThrowOnError(sc)
    Set rows=stmt.%Execute($ZConvert(product,"U"),$ZConvert(location,"U"),first)
    Set body={"lot":null}
    If rows.%Next() {
        Set lot={},lot.id=rows.LotId
        Do lot.%Set("quantity",rows.LotQuantity,"number")
        Set body.lot=lot
    }
    If rows.%SQLCODE<0 Throw ##class(%Exception.General).%New("INVENTORY_QUERY_FAILED")
    Return body
}

}
