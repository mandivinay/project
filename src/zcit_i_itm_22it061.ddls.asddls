@AbapCatalog.viewEnhancementCategory: [#NONE]
@EndUserText.label: 'Bill Item Child 22IT061'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZCIT_I_ITM_22IT061
  as select from ZCIT_ITM_22IT061
  association to parent ZCIT_I_HDR_22IT061 as _Header
    on $projection.bill_uuid = _Header.bill_uuid
{
  key item_uuid,
      bill_uuid,
      item_pos,
      product_id,
      qty,
      @Semantics.amount.currencyCode: 'currency'
      unit_price,
      @Semantics.amount.currencyCode: 'currency'
      subtotal,
      currency,
      _Header
}
