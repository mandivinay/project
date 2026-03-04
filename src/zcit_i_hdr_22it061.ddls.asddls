@EndUserText.label: 'Bill Header Root 22IT061'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZCIT_I_HDR_22IT061
  as select from ZCIT_HDR_22IT061
  composition [0..*] of ZCIT_I_ITM_22IT061 as _Item
{
  key bill_uuid,
      bill_no,
      cust_name,
      bill_date,
      @Semantics.amount.currencyCode: 'currency'
      total_amt,
      currency,
      pay_status,
      _Item
}
