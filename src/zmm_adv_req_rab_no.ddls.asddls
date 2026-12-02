@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MM - ADV Req RAB No'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZMM_ADV_REQ_RAB_NO 
as select distinct from zmmt_scp_rab_ad1 as a1 
{
   a1.ebeln as ebeln,
   a1.adv_type 
}
union
select distinct from ZMM_PAY_ABS_OLD_DATA as a2
 
{
   a2.Ebeln as ebeln,
   a2.FieldName as adv_type 
}where
     a2.FieldName = 'ADMO'
  or a2.FieldName = 'ADMT'
  or a2.FieldName = 'ADWD'
