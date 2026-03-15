class Produto < ApplicationRecord
  # Validações
  validates :nome, presence: { message: "não pode ficar em branco" }
  validates :nome, format: { 
    with: /\A[A-Za-zÀ-ÖØ-öø-ÿ\s]+\z/,
    message: "deve conter apenas letras. Números e caracteres especiais não são permitidos"
  }
  
  validates :preco, presence: { message: "não pode ficar em branco" }
  validates :preco, numericality: { 
    greater_than_or_equal_to: 0, 
    message: "deve ser um número maior ou igual a zero" 
  }
  
  validates :quantidade, presence: { message: "não pode ficar em branco" }
  validates :quantidade, numericality: { 
    only_integer: true, 
    greater_than_or_equal_to: 0, 
    message: "deve ser um número inteiro maior ou igual a zero" 
  }
  
  # Callbacks (opcional)
  before_save :capitalizar_nome
  
  private
  
  def capitalizar_nome
    self.nome = nome.split.map(&:capitalize).join(' ') if nome.present?
  end
end
