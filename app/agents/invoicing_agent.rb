class InvoicingAgent < ApplicationAgent
  before_action :set_invoice
  after_generation :save_invoice

  def parse_invoice
    prompt
  end

  def convert_to_currency
    params[:amount] ||= 0
    params[:from_currency] ||= "USD"
    params[:to_currency] ||= "EUR"

    CurrencyConverter.convert(
      amount: params[:amount],
      from_currency: params[:from_currency],
      to_currency: params[:to_currency]
    )
    prompt
  end

  private
  def set_invoice
    @invoice_pdf = InvoiceService.download_invoice(params[:invoice_url])
  end

  def save_invoice
    # Invoice.create!(
    #   content: generation_provider.response.message.content
    # )
  end
end
class CurrencyConverter
  def self.convert(amount:, from_currency:, to_currency:)
    # Placeholder for actual currency conversion logic
    # This could involve calling an external API or using a library
    # For now, we'll just return a dummy value
    {
      converted_amount: amount * 0.85, # Example conversion rate
      from_currency: from_currency,
      to_currency: to_currency
    }
  end
end
class InvoiceService
  def self.download_invoice(url)
    "Invoice
Invoice number BILAL-0002
Date of issue June 2, 2025
Polar Software, Inc.
548 Market St
PMB 61301
San Francisco, California 94104
United States
support@polar.sh
VAT: EU372061545
Bill to
Dependev SRL
Bucharest
Bucharest, s4 042067
Romania
RO47114451
Description Quantity Unit Price Amount
Logman - Rails log debugging made easier 1 $20.00 $20.00
Subtotal $20.00
VAT (0% Reverse Charge) $0.00
Total $20.00"
  end
end 
