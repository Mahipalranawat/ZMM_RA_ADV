@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MM - PO tax amt'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZMM_ADV_PO_TAX 
as select from ZMM_ADV_PO_TAX3 as a1 
   left outer join ZMM_ADV_PO_TAX1 as a2 on  a1.PurchaseOrder = a2.PurchaseOrder
{
   key a1.PurchaseOrder,
   a1.TransactionCurrency,
   @Semantics.amount.currencyCode: 'TransactionCurrency'
   a1.GrossAmount,   
   @Semantics.amount.currencyCode: 'TransactionCurrency'
   a2.TotalAmount,   
   (coalesce(cast(a2.TotalAmount as abap.dec( 13, 2 )) , 0) 
   - coalesce(cast(a1.GrossAmount as abap.dec( 13, 2 )), 0) ) as TaxAmount

}
 