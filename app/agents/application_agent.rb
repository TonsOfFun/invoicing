class ApplicationAgent < ActiveAgent::Base
  layout 'agent'
  before_action :set_company_name
  
  generate_with :ollama, 
    model: "gemma3:latest"

  private
  def set_company_name
    @company_name = "Your Company Name" # Replace with actual company name logic
  end
end
