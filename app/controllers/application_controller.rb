class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern


  def process_invoice
    InvoicingAgent.with(invoice_url: params[:invoice_url]).parse_invoice.generate_later
    render json: { message: "Invoice processed successfully" }, status: :ok
  end
end
