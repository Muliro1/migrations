class UpdateKandaraWards < ActiveRecord::Migration[7.0]
  def change
    constituency_id = Constituency.find_by(name: "Kandara")&.id
    county_id = County.find_by(name: "Murang'a")&.id     
    
    ward_name_updates = {
      "Gatanga" => "Ng'araria",
      "Ithanga" => "Muruka",
      "Kakuzi/mitubiri" => "Kagundu-ini",
      "Kariara" => "Gaichanjiru",
      "Kihumbu-ini" => "ithiru",
      "Mugumo-ini" => "Ruchu",
      # Add more mappings as needed
    }
        
    # Iterate over the hash and update each ward's name
    ward_name_updates.each do |old_name, new_name|
    Ward.where(name: old_name, constituency_id: constituency_id, county_id: county_id).update_all(name: new_name)
    end


  end
end
