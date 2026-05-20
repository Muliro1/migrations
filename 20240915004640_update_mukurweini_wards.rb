class UpdateMukurweiniWards < ActiveRecord::Migration[7.0]
  def change
    constituency_id = Constituency.find_by(name: "Mukurweini")&.id
    county_id = County.find_by(name: "Nyeri")&.id
      
    ward_name_updates = {
      "Gatitu/muruguru" => "Gikondi",
      "Kamakwa/mukaro" => "Rugi",
      "Kiganjo/mathari" => "Mukurwe-ini west",
      "Ruring'u" => "Mukurwe-ini central",
      # Add more mappings as needed
    }
        
    # Iterate over the hash and update each ward's name
    ward_name_updates.each do |old_name, new_name|
    Ward.where(name: old_name, constituency_id: constituency_id, county_id: county_id).update_all(name: new_name)
    end
  end
end
