class UpdateMakueniWards < ActiveRecord::Migration[7.0]
  def change
    constituency_id = Constituency.find_by(name: "Makueni")&.id
    county_id = County.find_by(name: "Makueni")&.id
    
    # A hash mapping of old ward names to new ward names
    ward_name_updates = {
      "Emali/mulala" => "Wote",
      "Kikumbulyu north" => "Muvau/Kikuumini",
      "Kikumbulyu south" => "Mavindini",
      "Makindu" => "Kitise/kithuki",
      "Nguu/masumba" => "Kathonzweni",
      "Nguumo" => "Mbitini",
      # Add more mappings as needed
    }
        
    # Iterate over the hash and update each ward's name
    ward_name_updates.each do |old_name, new_name|
    Ward.where(name: old_name, constituency_id: constituency_id, county_id: county_id).update_all(name: new_name)
    end
    Ward.create(name: "Nzaui/kilili/kalamba", constituency_id: constituency_id, county_id: county_id)
  end
end
