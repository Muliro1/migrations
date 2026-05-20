class UpdateKabeteWards < ActiveRecord::Migration[7.0]
  def change
    constituency_id = Constituency.find_by(name: "Kabete")&.id
    county_id = County.find_by(name: "Kiambu")&.id

    ward_name_updates = {
      "Karai" => "Gitaru",
      "Kikuyu" => "Muguga",
      "Kinoo" => "nyadhuna",
      "Nachu" => "Kabete",
      "Sigona" => "Uthiru",
      # Add more mappings as needed
    }
        
    # Iterate over the hash and update each ward's name
    ward_name_updates.each do |old_name, new_name|
    Ward.where(name: old_name, constituency_id: constituency_id, county_id: county_id).update_all(name: new_name)
    end
  end
end
