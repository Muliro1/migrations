class UpdateKibweziAgain < ActiveRecord::Migration[7.0]
  def change
    county = County.find_by(name: "Makueni")
    county_id = county.id

    constituency = Constituency.find_by(name: "Kibwezi east")
    constituency_id = constituency.id

    ward_name_updates = {
      "Murungaru" => "Masongaleni",
      "Njabini/kiburu" => "Mtito andei",
      "North kinangop" => "Thange",
      "Nyakio" => "Ivingoni/nzambani",
      # Add more mappings as needed
    }
        
    # Iterate over the hash and update each ward's name
    ward_name_updates.each do |old_name, new_name|
    Ward.where(name: old_name, constituency_id: constituency_id, county_id: county_id).update_all(name: new_name)
    end
  end
end
