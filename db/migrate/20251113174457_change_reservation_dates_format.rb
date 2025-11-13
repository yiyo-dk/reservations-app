class ChangeReservationDatesFormat < ActiveRecord::Migration[7.1]
  def up
    # Para la tabla reservations
    rename_column :reservations, :start_date, :date
    
    # Agregar nueva columna time y copiar datos (usaremos hora por defecto 00:00)
    add_column :reservations, :time, :time
    execute "UPDATE reservations SET time = '00:00:00'"
    
    # Eliminar la columna end_date ya que no la necesitamos
    remove_column :reservations, :end_date
    
    # Para la tabla histories
    rename_column :histories, :start_date, :date
    
    # Agregar nueva columna time y copiar datos
    add_column :histories, :time, :time
    execute "UPDATE histories SET time = '00:00:00'"
    
    # Eliminar la columna end_date
    remove_column :histories, :end_date
  end

  def down
    # Revertir cambios en reservations
    add_column :reservations, :end_date, :date
    remove_column :reservations, :time
    rename_column :reservations, :date, :start_date
    
    # Revertir cambios en histories
    add_column :histories, :end_date, :date
    remove_column :histories, :time
    rename_column :histories, :date, :start_date
  end
end
