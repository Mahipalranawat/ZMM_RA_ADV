@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MM - PO tax amt'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZMM_ADV_PO_TAX1 
as select from I_PurOrdItmPricingElementAPI01 as a1 
{
   key a1.PurchaseOrder,
   a1.TransactionCurrency,
   @Semantics.amount.currencyCode: 'TransactionCurrency'
   sum( a1.ConditionAmount ) as TotalAmount   

}
where a1.ConditionInactiveReason <> 'W'
group by 
    a1.PurchaseOrder,
    a1.TransactionCurrency
 