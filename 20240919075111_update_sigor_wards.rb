class UpdateSigorWards < ActiveRecord::Migration[7.0]
  def change
    constituency_id = Constituency.find_by(name: "Sigor")&.id
    county_id = County.find_by(name: "West pokot")&.id
    
    # A hash mapping of old ward names to new ward names
    ward_name_updates = {
      "Alale" => "Sekerr",
      "Kapchok" => "Masool",
      "Kasei" => "Lomut",
      "Kiwawa" => "Weiwei",
      # Add more mappings as needed
    }   
    # Iterate over the hash and update each ward's name
    ward_name_updates.each do |old_name, new_name|
    Ward.where(name: old_name, constituency_id: constituency_id, county_id: county_id).update_all(name: new_name)
    end
  end
end
