class AddGradesToSubjects < ActiveRecord::Migration[7.1]
  def change
    # Notas oficiais
    add_column :subjects, :grade_1,    :decimal, precision: 4, scale: 2
    add_column :subjects, :grade_2,    :decimal, precision: 4, scale: 2
    add_column :subjects, :grade_3,    :decimal, precision: 4, scale: 2
    add_column :subjects, :final_exam, :decimal, precision: 4, scale: 2

    # Créditos da disciplina — define qual fórmula usar (2 créditos = 30h, ou mais)
    add_column :subjects, :credits, :integer
  end
end
