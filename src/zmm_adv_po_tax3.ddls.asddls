@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MM - PO tax amt'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZMM_ADV_PO_TAX3 
as select from I_PurOrdItmPricingElementAPI01 as a1 
{
   key a1.PurchaseOrder,
   a1.TransactionCurrency,
   @Semantics.amount.currencyCode: 'TransactionCurrency'
   sum( a1.ConditionAmount ) as GrossAmount   
}
where a1.ConditionInactiveReason <> 'W'
  and a1.ConditionType <> 'TTX1'
group by 
    a1.PurchaseOrder,
    a1.TransactionCurrency
