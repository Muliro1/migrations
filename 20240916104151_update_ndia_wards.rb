class UpdateNdiaWards < ActiveRecord::Migration[7.0]
  def change
    constituency_id = Constituency.find_by(name: "Ndia")&.id
    county_id = County.find_by(name: "Kirinyaga")&.id

    ward_name_updates = {
      "Inoi" => "Mukure",
      "Kanyekini" => "Kiine",
      "Kerugoya" => "Kariti",
      # Add more mappings as needed
    }
        
    # Iterate over the hash and update each ward's name
    ward_name_updates.each do |old_name, new_name|
    Ward.where(name: old_name, constituency_id: constituency_id, county_id: county_id).update_all(name: new_name)
    end
  end
end
