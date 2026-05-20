class UpdateThikaWards < ActiveRecord::Migration[7.0]
  def change
    constituency_id = Constituency.find_by(name: "Thika town")&.id
    county_id = County.find_by(name: "Kiambu")&.id
      

    ward_name_updates = {
      "Biashara" => "Township",
      "Gatongora" => "Kamenu",
      "Gitothua" => "Hospital",
      "Kahawa sukari" => "Gatuanyaga",
      "Kahawa wendani" => "Ngoliba",
      # Add more mappings as needed
    }
        
    # Iterate over the hash and update each ward's name
    ward_name_updates.each do |old_name, new_name|
    Ward.where(name: old_name, constituency_id: constituency_id, county_id: county_id).update_all(name: new_name)
    end
  end
end
