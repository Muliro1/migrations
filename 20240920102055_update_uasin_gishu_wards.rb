class UpdateUasinGishuWards < ActiveRecord::Migration[7.0]
  def change
    
    county_id = County.find_by(name: "Uasin gishu")&.id
    constituency_id_1 = Constituency.find_by(name: "Soy")&.id
    constituency_id_2 = Constituency.find_by(name: "Turbo")&.id
    constituency_id_3 = Constituency.find_by(name: "Moiben")&.id
    constituency_id_4 = Constituency.find_by(name: "Ainabkoi")&.id
    constituency_id_5 = Constituency.find_by(name: "Kapseret")&.id
    constituency_id_6 = Constituency.find_by(name: "Kesses")&.id
    
    # A hash mapping of old ward names to new ward names
    ward_name_updates_1 = {
      "Huruma" => "Moi's bridge",
      "Kamagut" => "Kapkures",
      "Kapsaos" => "Ziwa",
      "Kiplimbo" => "Segero/barsombe",
      "Ngenyilel" => "Kipsomba",
      "Tapsagoi" => "Soy",
      "Kuinet" => "Kuinet/Kapsuswa"      # Add more mappings as needed
    }   

    ward_name_updates_2 = {
      "Karuna/meibeki" => "Ngenyilel",
      "Kimumu" => "Tapsagoi",
      "Moiben" => "Kamagut",
      "Sergoit" => "Kiplombe",
      "Tembello" => "Huruma",     # Add more mappings as needed
    } 

    ward_name_updates_3 = {
      "Ainabkoi/olare" => "Moi's bridge",
      "Kapsoya" => "sergoit",
      "Kaptagat" => "Karuna/meibeki",      # Add more mappings as needed
    } 

    ward_name_updates_4 = {
      "Kipkenyo" => "Kapsoya",
      "Langas" => "Kaptagat",
      "Megun" => "Ainabkoi/olare",      # Add more mappings as needed
    } 

    ward_name_updates_5 = {
      "Cheptiret/kipchamo" => "Simat/kapseret",
      "Racecourse" => "Kipkenyo",
      "Tarakwa" => "Ngeria",
      "Tulwet" => "Chuiyat",
      "Ngenyilel" => "Kipsomba",
      "Tapsagoi" => "Soy",
      "Kuinet" => "Kuinet/Kapsuswa"      # Add more mappings as needed
    } 

    ward_name_updates_6 = {
      "Embobut/embulot" => "Racecourse",
      "Endo" => "Cheptiret/kipchamo",
      "Kapyego" => "Tulwet/Chuiyat",
      "Sambirir" => "Tarakwa",      # Add more mappings as needed
    } 
    # Iterate over the hash and update each ward's name
    ward_name_updates_1.each do |old_name, new_name|
      Ward.where(name: old_name, constituency_id: constituency_id_1, county_id: county_id)&.update_all(name: new_name)
    end

    ward_name_updates_2.each do |old_name, new_name|
      Ward.where(name: old_name, constituency_id: constituency_id_2, county_id: county_id)&.update_all(name: new_name)
    end

    ward_name_updates_3.each do |old_name, new_name|
      Ward.where(name: old_name, constituency_id: constituency_id_3, county_id: county_id)&.update_all(name: new_name)
    end

    ward_name_updates_4.each do |old_name, new_name|
      Ward.where(name: old_name, constituency_id: constituency_id_4, county_id: county_id)&.update_all(name: new_name)
    end

    ward_name_updates_5.each do |old_name, new_name|
      Ward.where(name: old_name, constituency_id: constituency_id_5, county_id: county_id)&.update_all(name: new_name)
    end

    ward_name_updates_6.each do |old_name, new_name|
      Ward.where(name: old_name, constituency_id: constituency_id_6, county_id: county_id)&.update_all(name: new_name)
    end

    Ward.create(name: "Moiben", constituency_id: constituency_id_3, county_id: county_id)
    Ward.create(name: "Kimumu", constituency_id: constituency_id_3, county_id: county_id)
    Ward.create(name: "Langas", constituency_id: constituency_id_5, county_id: county_id)
  end
end
