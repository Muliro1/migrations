class UpdateRuiruWards < ActiveRecord::Migration[7.0]
  def change
    constituency_id = Constituency.find_by(name: "Ruiru")&.id
    county_id = County.find_by(name: "Kiambu")&.id
      
    # Create new wards
    wards_to_create = [
      { name: "Kiuu", constituency_id: constituency_id, county_id: county_id },
      { name: "Mwiki", constituency_id: constituency_id, county_id: county_id },
      { name: "Mwihoko", constituency_id: constituency_id, county_id: county_id }
    ]
      

    ward_name_updates = {
      "Githiga" => "Gitothua",
      "Githunguri" => "Biashara",
      "Ikinu" => "Gatongora",
      "Komothai" => "Kahawa sukari",
      "Ngewa" => "Kahawa wendani",
      # Add more mappings as needed
    }
        
    # Iterate over the hash and update each ward's name
    ward_name_updates.each do |old_name, new_name|
    Ward.where(name: old_name, constituency_id: constituency_id, county_id: county_id).update_all(name: new_name)
    end
  end
end
