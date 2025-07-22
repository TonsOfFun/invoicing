# Preview all agent views/prompts templates at http://localhost:3000/active_agent/agents/invoicing_agent
class InvoicingAgentPreview < ActiveAgent::Preview
  # Preview this email at http://localhost:3000/active_agent/agents/invoicing_agent/convert_to_currency
  def convert_to_currency
    InvoicingAgent.convert_to_currency
  end
end
