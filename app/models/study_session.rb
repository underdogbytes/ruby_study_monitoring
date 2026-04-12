class StudySession < ApplicationRecord
  # Não permite registrar seção de estudo com 0 minutos ou tempo negativo:
  validates :minutes, numericality: { greater_than: 0 }

  # Exibe o tempo de forma amigável ao usuário:
  def formatted_time
    hours = minutes / 60
    rest = minutes % 60
    "#{hours}h #{rest}m"
  end
end
