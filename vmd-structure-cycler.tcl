# change the file path according to yours
set base_dir "/Users/duyguiremozger/Downloads/vus_mutant/destabilizing"
set folder_list [lsort [glob -type d "$base_dir/*"]]

set current_idx 0
for {set i 0} {$i < [llength $folder_list]} {incr i} {
    if {[file tail [lindex $folder_list $i]] == "your_first_directory"} {
        set current_idx $i
        break
    }
}

proc next {} {
    global folder_list current_idx
    
    incr current_idx
    if {$current_idx >= [llength $folder_list]} {
        puts "==> Son klasore ulasildi! Liste basina donuluyor..."
        set current_idx 0
    }
    
    set target_dir [lindex $folder_list $current_idx]
    cd $target_dir
    
    set mutant_name [file tail $target_dir]
    
    puts "--------------------------------------------------"
    puts "Yeni klasore gecildi: $mutant_name"
    
    mol delete all
    
    set target_psf "${mutant_name}.psf" type psf
    set target_pdb "${mutant_name}.pdb" type pdb
    # set target_dcd "${mutant_name}_ionized_25ns310K.dcd"

    if {[file exists $target_psf]} 
        puts "-> PSF Yukleniyor: $target_psf"
        mol new $target_psf
        if {[file exists $target_pdb]} {
            puts "-> PDB Yukleniyor: $target_pdb"
            mol addfile $target_pdb
                # if {[file exists $target_dcd]} {
                # puts "-> DCD Yukleniyor: $target_dcd"
                # mol addfile $target_dcd type dcd first 0 last -1 step 5 waitfor all
        }
    } elseif {[file exists $target_pdb]} {
        puts "-> PDB Yukleniyor: $target_pdb"
        mol new $target_pdb
    } else {
        puts "(!) UYARI: ${mutant_name} isimli dosya bulunamadi!"
    }
    
    puts "--------------------------------------------------"
}

cd [lindex $folder_list $current_idx]
puts "Hazir! Konsola 'next' yazarak siradaki mutasyona geçebilirsiniz."
