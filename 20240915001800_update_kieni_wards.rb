class UpdateKieniWards < ActiveRecord::Migration[7.0]
  def change
    constituency_id = Constituency.find_by(name: "Kieni")&.id
    county_id = County.find_by(name: "Nyeri")&.id
      
    # Create new wards
    wards_to_create = [
      { name: "Kabaru", constituency_id: constituency_id, county_id: county_id },
      { name: "Gakawa", constituency_id: constituency_id, county_id: county_id }
    ]
      
    Ward.create(wards_to_create)
    ward_name_updates = {
      "Iriaini" => "Mweiga",
      "Karatina town" => "Naromoro/Kiamathaga",
      "Kirimukuyu" => "mwiyogo/endarasha",
      "Konyu" => "Mugunda",
      "Magutu" => "Gatarakwa",
      "Ruguru" => "Thegu river",
      # Add more mappings as needed
    }
        
    # Iterate over the hash and update each ward's name
    ward_name_updates.each do |old_name, new_name|
    Ward.where(name: old_name, constituency_id: constituency_id, county_id: county_id).update_all(name: new_name)
    end
  end
end
