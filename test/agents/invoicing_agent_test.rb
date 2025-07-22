require "test_helper"

class InvoicingAgentTest < ActiveAgent::TestCase
  test "convert_to_currency" do
    agent = InvoicingAgent.convert_to_currency
    assert_equal "Convert to currency", agent.prompt_context
  end
end
