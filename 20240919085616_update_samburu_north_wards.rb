class UpdateSamburuNorthWards < ActiveRecord::Migration[7.0]
  def change
    constituency_id = Constituency.find_by(name: "Samburu north")&.id
    county_id = County.find_by(name: "Samburu")&.id
    
    # A hash mapping of old ward names to new ward names
    ward_name_updates = {
      "Wamba north" => "El-barta",
      "Wamba west" =>"Nachola",
      "Wamba east" => "Ndoto",
      "Waso" => "Nyiro",
      # Add more mappings as needed
    }   
    # Iterate over the hash and update each ward's name
    ward_name_updates.each do |old_name, new_name|
    Ward.where(name: old_name, constituency_id: constituency_id, county_id: county_id).update_all(name: new_name)
    end
    Ward.create(name: "Angata nanyokie", constituency_id: constituency_id, county_id: county_id)
    Ward.create(name: "Baawa", constituency_id: constituency_id, county_id: county_id)
  end
end
