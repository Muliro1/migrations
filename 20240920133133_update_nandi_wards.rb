class UpdateNandiWards < ActiveRecord::Migration[7.0]
  def change
    county_id = County.find_by(name: "Nandi")&.id
    constituency_id_1 = Constituency.find_by(name: "Tinderet")&.id
    constituency_id_2 = Constituency.find_by(name: "Aldai")&.id
    constituency_id_3 = Constituency.find_by(name: "Nandi hills")&.id
    constituency_id_4 = Constituency.find_by(name: "Chesumei")&.id
    constituency_id_5 = Constituency.find_by(name: "Emgwen")&.id
    constituency_id_6 = Constituency.find_by(name: "Mosop")&.id
    
    # A hash mapping of old ward names to new ward names
    ward_name_updates_1 = {
      "Kabwareng" => "Songhor/soba",
      "Kaptumo-kaboi" => "Tindiret",
      "Kameloi-maraba" => "chemelil/chemase",
      "Kobujoi" => "Kapsimotwo",      # Add more mappings as needed
    }   

    ward_name_updates_2 = {
      "chepkunyuk" => "Kabwareng",
      "Kapchorua" => "Terik",
      "Nandi hills" => "Kemeloi-maraba",
      "Ol'lessos" => "Kobujoi",    # Add more mappings as needed
    } 

    ward_name_updates_3 = {
      "Chemundu/kapng'etuny" => "Nandi hills",
      "Kaptel/Kamoiywo" => "Chepkunyuk",
      "Kaptuya" => "Ol'lessos",
      "Kosirai" => "Kapchorua"     # Add more mappings as needed
    } 

    ward_name_updates_4 = {
      "Chepkumia" => "Chemundu/kapng'etuny",
      "Kapkangani" => "Kosirai",
      "Kapsabet" => "Lelmokwo/ngechek", 
      "Kilibwoni" => "Kaptel/Kamoiywo",     # Add more mappings as needed
    } 

    ward_name_updates_5 = {
      "Chepterwai" => "Chepkumia",
      "Kabisaga" => "KipkenyoKapkangani",
      "Kabiyet" => "Kapsabet",
      "Kipkaren" => "Chuiyat",
      "Ngenyilel" => "Kilibwoni",
      "Tapsagoi" => "Soy",
      "Kuinet" => "Kuinet/Kapsuswa"      # Add more mappings as needed
    } 

    ward_name_updates_6 = {
      "Churo/amaya" => "Chepterwai",
      "Kolowa" => "Kipkaren",
      "Loiyamorock" => "Kabiyet",
      "Silale" => "Ndalat",
      "Tangulbei/korossi" => "Kabisaga",
      "Tirioko" => "Sangalo/kebulonik"      # Add more mappings as needed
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

    Ward.create(name: "Kaptumo-kaboi", constituency_id: constituency_id_2, county_id: county_id)
    Ward.create(name: "Koyo-ndurio", constituency_id: constituency_id_2, county_id: county_id)
    Ward.create(name: "Kiptuya", constituency_id: constituency_id_4, county_id: county_id)
  end
end
