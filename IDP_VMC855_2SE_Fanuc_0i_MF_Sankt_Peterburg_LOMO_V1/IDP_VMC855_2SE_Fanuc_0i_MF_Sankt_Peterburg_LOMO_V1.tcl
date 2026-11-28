########################## TCL Event Handlers ##########################
#
#  IDP_VMC855_2SE_Fanuc_0i_MF_Sankt_Peterburg_LOMO_V1.tcl - 4_axis_table
#
#    This is a 4-Axis Milling Machine With
#     Rotary Table.
#
#  Created by mdv246u @ 13 ìàðòà 2026 ã. 17:05:00 RTZ 2 (зима)
#  with Post Builder version 10.0.3.
#
########################################################################



#=============================================================
proc PB_CMD___log_revisions { } {
#=============================================================
# Dummy command to log changes in this post --
#
# 15-Jul-2014 gsl - Initial version
#
}



  set cam_post_dir [MOM_ask_env_var UGII_CAM_POST_DIR]
  set this_post_dir "[file dirname [info script]]"


  if { ![info exists mom_sys_post_initialized] } {

     if { ![info exists mom_sys_ugpost_base_initialized] } {
        source ${cam_post_dir}ugpost_base.tcl
        set mom_sys_ugpost_base_initialized 1
     }
 
 
     set mom_sys_debug_mode OFF
 
 
     if { ![info exists env(PB_SUPPRESS_UGPOST_DEBUG)] } {
        set env(PB_SUPPRESS_UGPOST_DEBUG) 0
     }
 
     if { $env(PB_SUPPRESS_UGPOST_DEBUG) } {
        set mom_sys_debug_mode OFF
     }
 
     if { ![string compare $mom_sys_debug_mode "OFF"] } {
 
        proc MOM_before_each_add_var {} {}
        proc MOM_before_each_event   {} {}
        proc MOM_before_load_address {} {}
        proc MOM_end_debug {} {}
 
     } else {
 
        set cam_debug_dir [MOM_ask_env_var UGII_CAM_DEBUG_DIR]
        source ${cam_debug_dir}mom_review.tcl
     }
 
     MOM_set_debug_mode ON


   ####  Listing File variables 
     set mom_sys_list_output                       "OFF"
     set mom_sys_header_output                     "OFF"
     set mom_sys_list_file_rows                    "40"
     set mom_sys_list_file_columns                 "30"
     set mom_sys_warning_output                    "OFF"
     set mom_sys_warning_output_option             "FILE"
     set mom_sys_group_output                      "OFF"
     set mom_sys_list_file_suffix                  "lpt"
     set mom_sys_output_file_suffix                ""
     set mom_sys_commentary_output                 "ON"
     set mom_sys_commentary_list                   "x y z 4axis 5axis feed speed"
     set mom_sys_pb_link_var_mode                  "OFF"


   #=============================================================
   proc MOM_before_output { } {
   #=============================================================
   # This command is executed just before every NC block is
   # to be output to a file.
   #
   # - Never overload this command!
   # - Any customization should be done in PB_CMD_before_output!
   #

      if { [llength [info commands PB_CMD_kin_before_output]] &&\
           [llength [info commands PB_CMD_before_output]] } {

         PB_CMD_kin_before_output
      }

   ######### The following procedure invokes the listing file with warnings.

      global mom_sys_list_output
      if { [string match "ON" $mom_sys_list_output] } {
         LIST_FILE
      } else {
         global tape_bytes mom_o_buffer
         if { ![info exists tape_bytes] } {
            set tape_bytes [string length $mom_o_buffer]
         } else {
            incr tape_bytes [string length $mom_o_buffer]
         }
      }
   }


     if { [string match "OFF" [MOM_ask_env_var UGII_CAM_POST_LINK_VAR_MODE]] } {
        set mom_sys_link_var_mode                     "OFF"
     } else {
        set mom_sys_link_var_mode                     "$mom_sys_pb_link_var_mode"
     }


     set mom_sys_control_out                       "("
     set mom_sys_control_in                        ")"


    # Retain UDE handlers of ugpost_base
     foreach ude_handler { MOM_insert \
                           MOM_operator_message \
                           MOM_opskip_off \
                           MOM_opskip_on \
                           MOM_pprint \
                           MOM_text \
                         } \
     {
        if { [llength [info commands $ude_handler]] &&\
            ![llength [info commands ugpost_${ude_handler}]] } {
           rename $ude_handler ugpost_${ude_handler}
        }
     }


     set mom_sys_post_initialized 1
  }


  set mom_sys_use_default_unit_fragment         "ON"
  set mom_sys_alt_unit_post_name                "IDP_VMC855_2SE_Fanuc_0i_MF_Sankt_Peterburg_LOMO_V1__IN.pui"


########## SYSTEM VARIABLE DECLARATIONS ##############
  set mom_sys_rapid_code                        "0"
  set mom_sys_linear_code                       "1"
  set mom_sys_circle_code(CLW)                  "2"
  set mom_sys_circle_code(CCLW)                 "3"
  set mom_sys_delay_code(SECONDS)               "4"
  set mom_sys_delay_code(REVOLUTIONS)           "4"
  set mom_sys_cutcom_plane_code(XY)             "17"
  set mom_sys_cutcom_plane_code(ZX)             "18"
  set mom_sys_cutcom_plane_code(XZ)             "18"
  set mom_sys_cutcom_plane_code(YZ)             "19"
  set mom_sys_cutcom_plane_code(ZY)             "19"
  set mom_sys_cutcom_code(OFF)                  "40"
  set mom_sys_cutcom_code(LEFT)                 "41"
  set mom_sys_cutcom_code(RIGHT)                "42"
  set mom_sys_adjust_code                       "43"
  set mom_sys_adjust_code_minus                 "44"
  set mom_sys_adjust_cancel_code                "49"
  set mom_sys_unit_code(IN)                     "70"
  set mom_sys_unit_code(MM)                     "71"
  set mom_sys_cycle_start_code                  "79"
  set mom_sys_cycle_off                         "80"
  set mom_sys_cycle_drill_code                  "81"
  set mom_sys_cycle_drill_dwell_code            "82"
  set mom_sys_cycle_drill_deep_code             "83"
  set mom_sys_cycle_drill_break_chip_code       "73"
  set mom_sys_cycle_tap_code                    "84"
  set mom_sys_cycle_bore_code                   "85"
  set mom_sys_cycle_bore_drag_code              "86"
  set mom_sys_cycle_bore_no_drag_code           "76"
  set mom_sys_cycle_bore_dwell_code             "89"
  set mom_sys_cycle_bore_manual_code            "88"
  set mom_sys_cycle_bore_back_code              "87"
  set mom_sys_cycle_bore_manual_dwell_code      "88"
  set mom_sys_output_code(ABSOLUTE)             "90"
  set mom_sys_output_code(INCREMENTAL)          "91"
  set mom_sys_cycle_ret_code(AUTO)              "98"
  set mom_sys_cycle_ret_code(MANUAL)            "99"
  set mom_sys_reset_code                        "92"
  set mom_sys_spindle_mode_code(SFM)            "96"
  set mom_sys_spindle_mode_code(RPM)            "97"
  set mom_sys_return_code                       "28"
  set mom_sys_feed_rate_mode_code(FRN)          "93"
  set mom_sys_feed_rate_mode_code(DPM)          "94"
  set mom_sys_feed_rate_mode_code(MMPM)         "94"
  set mom_sys_feed_rate_mode_code(MMPR)         "95"
  set mom_sys_program_stop_code                 "0"
  set mom_sys_optional_stop_code                "1"
  set mom_sys_end_of_program_code               "2"
  set mom_sys_spindle_direction_code(CLW)       "3"
  set mom_sys_spindle_direction_code(CCLW)      "4"
  set mom_sys_spindle_direction_code(OFF)       "5"
  set mom_sys_tool_change_code                  "6"
  set mom_sys_coolant_code(ON)                  "8"
  set mom_sys_coolant_code(FLOOD)               "8"
  set mom_sys_coolant_code(MIST)                "7"
  set mom_sys_coolant_code(THRU)                "17"
  set mom_sys_coolant_code(TAP)                 "8"
  set mom_sys_coolant_code(OFF)                 "9"
  set mom_sys_rewind_code                       "30"
  set mom_sys_4th_axis_has_limits               "1"
  set mom_sys_5th_axis_has_limits               "1"
  set mom_sys_sim_cycle_drill                   "1"
  set mom_sys_sim_cycle_drill_dwell             "1"
  set mom_sys_sim_cycle_drill_deep              "1"
  set mom_sys_sim_cycle_drill_break_chip        "1"
  set mom_sys_sim_cycle_tap                     "1"
  set mom_sys_sim_cycle_bore                    "1"
  set mom_sys_sim_cycle_bore_drag               "1"
  set mom_sys_sim_cycle_bore_nodrag             "1"
  set mom_sys_sim_cycle_bore_manual             "1"
  set mom_sys_sim_cycle_bore_dwell              "1"
  set mom_sys_sim_cycle_bore_manual_dwell       "1"
  set mom_sys_sim_cycle_bore_back               "1"
  set mom_sys_cir_vector                        "Vector - Arc Start to Center"
  set mom_sys_spindle_ranges                    "0"
  set mom_sys_rewind_stop_code                  "\#"
  set mom_sys_home_pos(0)                       "0"
  set mom_sys_home_pos(1)                       "0"
  set mom_sys_home_pos(2)                       "0"
  set mom_sys_zero                              "0"
  set mom_sys_opskip_block_leader               "/"
  set mom_sys_seqnum_start                      "1"
  set mom_sys_seqnum_incr                       "1"
  set mom_sys_seqnum_freq                       "1"
  set mom_sys_seqnum_max                        "99999"
  set mom_sys_lathe_x_double                    "1"
  set mom_sys_lathe_i_double                    "1"
  set mom_sys_lathe_y_double                    "1"
  set mom_sys_lathe_j_double                    "1"
  set mom_sys_lathe_x_factor                    "1"
  set mom_sys_lathe_y_factor                    "1"
  set mom_sys_lathe_z_factor                    "1"
  set mom_sys_lathe_i_factor                    "1"
  set mom_sys_lathe_j_factor                    "1"
  set mom_sys_lathe_k_factor                    "1"
  set mom_sys_leader(N)                         "N"
  set mom_sys_leader(X)                         "X"
  set mom_sys_leader(Y)                         "Y"
  set mom_sys_leader(Z)                         "Z"
  set mom_sys_leader(fourth_axis)               "A"
  set mom_sys_leader(fifth_axis)                "C"
  set mom_sys_contour_feed_mode(LINEAR)         "MMPM"
  set mom_sys_rapid_feed_mode(LINEAR)           "MMPM"
  set mom_sys_cycle_feed_mode                   "MMPM"
  set mom_sys_feed_param(IPM,format)            "Feed_IPM"
  set mom_sys_feed_param(IPR,format)            "Feed_IPR"
  set mom_sys_feed_param(FRN,format)            "Feed_INV"
  set mom_sys_vnc_rapid_dogleg                  "1"
  set mom_sys_prev_mach_head                    ""
  set mom_sys_curr_mach_head                    ""
  set mom_sys_contour_feed_mode(ROTARY)         "MMPM"
  set mom_sys_contour_feed_mode(LINEAR_ROTARY)  "MMPM"
  set mom_sys_feed_param(DPM,format)            "Feed_DPM"
  set mom_sys_rapid_feed_mode(ROTARY)           "MMPM"
  set mom_sys_rapid_feed_mode(LINEAR_ROTARY)    "MMPM"
  set mom_sys_retract_distance                  "10"
  set mom_sys_feed_param(MMPM,format)           "Feed_MMPM"
  set mom_sys_feed_param(MMPR,format)           "Feed_MMPR"
  set mom_sys_linearization_method              "angle"
  set mom_sys_tool_number_max                   "99"
  set mom_sys_tool_number_min                   "1"
  set mom_sys_post_description                  "This is a 4-Axis Milling Machine With\n\
                                                  Rotary Table."
  set mom_sys_ugpadvkins_used                   "0"
  set mom_sys_post_builder_version              "10.0.3"

####### KINEMATIC VARIABLE DECLARATIONS ##############
  set mom_kin_4th_axis_ang_offset               "0.0"
  set mom_kin_4th_axis_center_offset(0)         "0.0"
  set mom_kin_4th_axis_center_offset(1)         "0.0"
  set mom_kin_4th_axis_center_offset(2)         "0.0"
  set mom_kin_4th_axis_direction                "MAGNITUDE_DETERMINES_DIRECTION"
  set mom_kin_4th_axis_incr_switch              "OFF"
  set mom_kin_4th_axis_leader                   "A"
  set mom_kin_4th_axis_limit_action             "Warning"
  set mom_kin_4th_axis_max_limit                "360"
  set mom_kin_4th_axis_min_incr                 "0.001"
  set mom_kin_4th_axis_min_limit                "0"
  set mom_kin_4th_axis_plane                    "YZ"
  set mom_kin_4th_axis_point(0)                 "0.0"
  set mom_kin_4th_axis_point(1)                 "0.0"
  set mom_kin_4th_axis_point(2)                 "0.0"
  set mom_kin_4th_axis_rotation                 "reverse"
  set mom_kin_4th_axis_type                     "Table"
  set mom_kin_4th_axis_vector(0)                "1"
  set mom_kin_4th_axis_vector(1)                "0"
  set mom_kin_4th_axis_vector(2)                "0"
  set mom_kin_4th_axis_zero                     "0.0"
  set mom_kin_5th_axis_ang_offset               "0.0"
  set mom_kin_5th_axis_center_offset(0)         "0.0"
  set mom_kin_5th_axis_center_offset(1)         "0.0"
  set mom_kin_5th_axis_center_offset(2)         "0.0"
  set mom_kin_5th_axis_direction                "MAGNITUDE_DETERMINES_DIRECTION"
  set mom_kin_5th_axis_incr_switch              "OFF"
  set mom_kin_5th_axis_leader                   "C"
  set mom_kin_5th_axis_limit_action             "Warning"
  set mom_kin_5th_axis_max_limit                "360"
  set mom_kin_5th_axis_min_incr                 "0.001"
  set mom_kin_5th_axis_min_limit                "0"
  set mom_kin_5th_axis_plane                    "XY"
  set mom_kin_5th_axis_point(0)                 "0.0"
  set mom_kin_5th_axis_point(1)                 "0.0"
  set mom_kin_5th_axis_point(2)                 "0.0"
  set mom_kin_5th_axis_rotation                 "standard"
  set mom_kin_5th_axis_type                     "Table"
  set mom_kin_5th_axis_vector(0)                "0"
  set mom_kin_5th_axis_vector(1)                "0"
  set mom_kin_5th_axis_vector(2)                "1"
  set mom_kin_5th_axis_zero                     "0.0"
  set mom_kin_arc_output_mode                   "FULL_CIRCLE"
  set mom_kin_arc_valid_plane                   "XYZ"
  set mom_kin_clamp_time                        "2.0"
  set mom_kin_cycle_plane_change_per_axis       "1"
  set mom_kin_cycle_plane_change_to_lower       "1"
  set mom_kin_flush_time                        "2.0"
  set mom_kin_linearization_flag                "1"
  set mom_kin_linearization_tol                 "0.01"
  set mom_kin_machine_resolution                "0.001"
  set mom_kin_machine_type                      "4_axis_table"
  set mom_kin_machine_zero_offset(0)            "0.0"
  set mom_kin_machine_zero_offset(1)            "0.0"
  set mom_kin_machine_zero_offset(2)            "0.0"
  set mom_kin_max_arc_radius                    "99999.999"
  set mom_kin_max_dpm                           "100"
  set mom_kin_max_fpm                           "15000"
  set mom_kin_max_fpr                           "1000"
  set mom_kin_max_frn                           "1000"
  set mom_kin_min_arc_length                    "0.20"
  set mom_kin_min_arc_radius                    "0.001"
  set mom_kin_min_dpm                           "0.0"
  set mom_kin_min_fpm                           "0.1"
  set mom_kin_min_fpr                           "0.1"
  set mom_kin_min_frn                           "0.01"
  set mom_kin_output_unit                       "MM"
  set mom_kin_pivot_gauge_offset                "0.0"
  set mom_kin_pivot_guage_offset                ""
  set mom_kin_post_data_unit                    "MM"
  set mom_kin_rapid_feed_rate                   "10000"
  set mom_kin_retract_distance                  "500"
  set mom_kin_rotary_axis_method                "PREVIOUS"
  set mom_kin_spindle_axis(0)                   "0.0"
  set mom_kin_spindle_axis(1)                   "0.0"
  set mom_kin_spindle_axis(2)                   "1.0"
  set mom_kin_tool_change_time                  "10"
  set mom_kin_x_axis_limit                      "1000"
  set mom_kin_y_axis_limit                      "1000"
  set mom_kin_z_axis_limit                      "1000"




if [llength [info commands MOM_SYS_do_template] ] {
   if [llength [info commands MOM_do_template] ] {
      rename MOM_do_template ""
   }
   rename MOM_SYS_do_template MOM_do_template
}




#=============================================================
proc MOM_start_of_program { } {
#=============================================================
  global mom_logname mom_date is_from
  global mom_coolant_status mom_cutcom_status
  global mom_clamp_status mom_cycle_status
  global mom_spindle_status mom_cutcom_plane pb_start_of_program_flag
  global mom_cutcom_adjust_register mom_tool_adjust_register
  global mom_tool_length_adjust_register mom_length_comp_register
  global mom_flush_register mom_wire_cutcom_adjust_register
  global mom_wire_cutcom_status

    set pb_start_of_program_flag 0
    set mom_coolant_status UNDEFINED
    set mom_cutcom_status  UNDEFINED
    set mom_clamp_status   UNDEFINED
    set mom_cycle_status   UNDEFINED
    set mom_spindle_status UNDEFINED
    set mom_cutcom_plane   UNDEFINED
    set mom_wire_cutcom_status  UNDEFINED

    catch {unset mom_cutcom_adjust_register}
    catch {unset mom_tool_adjust_register}
    catch {unset mom_tool_length_adjust_register}
    catch {unset mom_length_comp_register}
    catch {unset mom_flush_register}
    catch {unset mom_wire_cutcom_adjust_register}

    set is_from ""

    catch { OPEN_files } ;# Open warning and listing files
    LIST_FILE_HEADER     ;# List header in commentary listing



  global mom_sys_post_initialized
  if { $mom_sys_post_initialized > 1 } { return }


   # Load parameters for alternate output units
    PB_load_alternate_unit_settings
    rename PB_load_alternate_unit_settings ""


#************
uplevel #0 {


#=============================================================
proc MOM_sync { } {
#=============================================================
  if [llength [info commands PB_CMD_kin_handle_sync_event] ] {
    PB_CMD_kin_handle_sync_event
  }
}


#=============================================================
proc MOM_set_csys { } {
#=============================================================
  if [llength [info commands PB_CMD_kin_set_csys] ] {
    PB_CMD_kin_set_csys
  }
}


#=============================================================
proc MOM_msys { } {
#=============================================================
}


#=============================================================
proc MOM_end_of_program { } {
#=============================================================
   PB_CMD_nurbs_end_of_program
   MOM_do_template end_of_program
   PB_CMD_MACHINE_TIME_RASCHET
   PB_CMD_reprocess

#**** The following procedure lists the tool list with time in commentary data
   LIST_FILE_TRAILER

#**** The following procedure closes the warning and listing files
   CLOSE_files

   if [llength [info commands PB_CMD_kin_end_of_program] ] {
      PB_CMD_kin_end_of_program
   }
}


  incr mom_sys_post_initialized


} ;# uplevel
#***********


}


#=============================================================
proc PB_init_new_iks { } {
#=============================================================
  global mom_kin_iks_usage mom_kin_spindle_axis
  global mom_kin_4th_axis_vector mom_kin_5th_axis_vector


   set mom_kin_iks_usage 1

  # Override spindle axis vector defined in PB_CMD_init_rotary
   set mom_kin_spindle_axis(0)  0.0
   set mom_kin_spindle_axis(1)  0.0
   set mom_kin_spindle_axis(2)  1.0

  # Unitize vectors
   foreach i { 0 1 2 } {
      set vec($i) $mom_kin_spindle_axis($i)
   }
   VEC3_unitize vec mom_kin_spindle_axis

   foreach i { 0 1 2 } {
      set vec($i) $mom_kin_4th_axis_vector($i)
   }
   VEC3_unitize vec mom_kin_4th_axis_vector

   foreach i { 0 1 2 } {
      set vec($i) $mom_kin_5th_axis_vector($i)
   }
   VEC3_unitize vec mom_kin_5th_axis_vector

  # Reload kinematics
   MOM_reload_kinematics
}


#=============================================================
proc PB_DELAY_TIME_SET { } {
#=============================================================
  global mom_sys_delay_param mom_delay_value
  global mom_delay_revs mom_delay_mode delay_time

  # Post Builder provided format for the current mode:
   if { [info exists mom_sys_delay_param(${mom_delay_mode},format)] != 0 } {
      MOM_set_address_format dwell $mom_sys_delay_param(${mom_delay_mode},format)
   }

   switch $mom_delay_mode {
      SECONDS { set delay_time $mom_delay_value }
      default { set delay_time $mom_delay_revs  }
   }
}


#=============================================================
proc MOM_before_motion { } {
#=============================================================
  global mom_motion_event mom_motion_type

   FEEDRATE_SET


   switch $mom_motion_type {
      ENGAGE   { PB_engage_move }
      APPROACH { PB_approach_move }
      FIRSTCUT { catch {PB_first_cut} }
      RETRACT  { PB_retract_move }
      RETURN   { catch {PB_return_move} }
      default  {}
   }

   if { [llength [info commands PB_CMD_kin_before_motion] ] } { PB_CMD_kin_before_motion }
   if { [llength [info commands PB_CMD_before_motion] ] }     { PB_CMD_before_motion }
}


#=============================================================
proc MOM_start_of_group { } {
#=============================================================
  global mom_sys_group_output mom_group_name group_level ptp_file_name
  global mom_sequence_number mom_sequence_increment mom_sequence_frequency
  global mom_sys_ptp_output pb_start_of_program_flag

   if { ![hiset group_level] } {
      set group_level 0
      return
   }

   if { [hiset mom_sys_group_output] } {
      if { ![string compare $mom_sys_group_output "OFF"] } {
         set group_level 0
         return
      }
   }

   if { [hiset group_level] } {
      incr group_level
   } else {
      set group_level 1
   }

   if { $group_level > 1 } {
      return
   }

   SEQNO_RESET ; #<4133654>
   MOM_reset_sequence $mom_sequence_number $mom_sequence_increment $mom_sequence_frequency

   if { [info exists ptp_file_name] } {
      MOM_close_output_file $ptp_file_name
      MOM_start_of_program
      if { ![string compare $mom_sys_ptp_output "ON"] } {
         MOM_open_output_file $ptp_file_name
      }
   } else {
      MOM_start_of_program
   }

   PB_start_of_program
   set pb_start_of_program_flag 1
}


#=============================================================
proc MOM_machine_mode { } {
#=============================================================
  global pb_start_of_program_flag
  global mom_operation_name mom_sys_change_mach_operation_name

   set mom_sys_change_mach_operation_name $mom_operation_name

   if { $pb_start_of_program_flag == 0 } {
      PB_start_of_program
      set pb_start_of_program_flag 1
   }

  # For simple mill-turn
   if { [llength [info commands PB_machine_mode] ] } {
      if { [catch {PB_machine_mode} res] } {
         CATCH_WARNING "$res"
      }
   }
}


#=============================================================
proc PB_FORCE { option args } {
#=============================================================
   set adds [join $args]
   if { [info exists option] && [llength $adds] } {
      lappend cmd MOM_force
      lappend cmd $option
      lappend cmd [join $adds]
      eval [join $cmd]
   }
}


#=============================================================
proc PB_SET_RAPID_MOD { mod_list blk_list ADDR NEW_MOD_LIST } {
#=============================================================
  upvar $ADDR addr
  upvar $NEW_MOD_LIST new_mod_list
  global mom_cycle_spindle_axis traverse_axis1 traverse_axis2


   set new_mod_list [list]

   foreach mod $mod_list {
      switch $mod {
         "rapid1" {
            set elem $addr($traverse_axis1)
            if { [lsearch $blk_list $elem] >= 0 } {
               lappend new_mod_list $elem
            }
         }
         "rapid2" {
            set elem $addr($traverse_axis2)
            if { [lsearch $blk_list $elem] >= 0 } {
               lappend new_mod_list $elem
            }
         }
         "rapid3" {
            set elem $addr($mom_cycle_spindle_axis)
            if { [lsearch $blk_list $elem] >= 0 } {
               lappend new_mod_list $elem
            }
         }
         default {
            set elem $mod
            if { [lsearch $blk_list $elem] >= 0 } {
               lappend new_mod_list $elem
            }
         }
      }
   }
}


########################
# Redefine FEEDRATE_SET
########################
if { [llength [info commands ugpost_FEEDRATE_SET] ] } {
   rename ugpost_FEEDRATE_SET ""
}

if { [llength [info commands FEEDRATE_SET] ] } {
   rename FEEDRATE_SET ugpost_FEEDRATE_SET
} else {
   proc ugpost_FEEDRATE_SET {} {}
}


#=============================================================
proc FEEDRATE_SET { } {
#=============================================================
   if { [llength [info commands PB_CMD_kin_feedrate_set] ] } {
      PB_CMD_kin_feedrate_set
   } else {
      ugpost_FEEDRATE_SET
   }
}


############## EVENT HANDLING SECTION ################


#=============================================================
proc MOM_CS_FANUC_Adap_Fin_Cut { } {
#=============================================================
   global mom_adaptiv_name_label
   global mom_adaptiv_storona_manual
   global mom_adaptiv_IT_es
   global mom_adaptiv_IT_ei
   global mom_adaptiv_k_SPID
   global mom_adaptiv_adjust_register_change
   PB_CMD_ADAPTIV_FINISH_CUTING_OUT
}


#=============================================================
proc MOM_CS_FANUC_Adap_Rough_Cut { } {
#=============================================================
   global mom_adaptiv_var
   global mom_adaptiv_ap
   global mom_adaptiv_ae
   PB_CMD_ADAPTIVE_ROUGH
}


#=============================================================
proc MOM_CS_FANUC_CUT3D_ACTIVATION { } {
#=============================================================
   global mom_your_name
   global mom_cutcom_mode
   global mom_your_name_end
   global mom_CUT3D_TOOL_R_WEAR_ON
   global mom_floor_normal_vector_3D
   global mom_CUT3D_TOOL_WEAR
   global mom_CUT3D_TOOL_R_WEAR
}


#=============================================================
proc MOM_CS_FANUC_DRILL_BY_MEAS { } {
#=============================================================
   global mom_DRILL_BY_MEAS_status
}


#=============================================================
proc MOM_CS_FANUC_FORMAT_CIRCLE { } {
#=============================================================
   global mom_format_ij
}


#=============================================================
proc MOM_CS_FANUC_MEAS_2_POINT { } {
#=============================================================
   global mom_Prob2Point_active
   global mom_Prob2Point_distancePoint
}


#=============================================================
proc MOM_CS_FANUC_MEAS_ELEMENT { } {
#=============================================================
   global mom_PROBE_MEAS_ELEMENT_TIPE
   global mom_MEASURED_VEKTR
   global mom_PROBE_MEAS_ELEMENT_Y
}


#=============================================================
proc MOM_CS_FANUC_ROT_MCS { } {
#=============================================================
   global mom_MEAS_MCS
   global mom_MEAS_ANGLE
}


#=============================================================
proc MOM_MILL_VERT_4X_OTVODY { } {
#=============================================================
   global mom_otvody_bezopasnosti
   PB_CMD_UDE_otvody_bezopasnosti
}


#=============================================================
proc MOM_MILL_VERT_4X_disable_fourth_axis { } {
#=============================================================
   PB_CMD_UDE_disable_4_axis
}


#=============================================================
proc MOM_VMC855_2SE_Rotating_support { } {
#=============================================================
   global mom_position_rotating_support
   PB_CMD_UDE_rotating_support
}


#=============================================================
proc MOM_auxfun { } {
#=============================================================
   MOM_do_template auxfun
}


#=============================================================
proc MOM_bore { } {
#=============================================================
  global cycle_name
  global cycle_init_flag

   set cycle_init_flag TRUE
   set cycle_name BORE
   CYCLE_SET
}


#=============================================================
proc MOM_bore_move { } {
#=============================================================
   global cycle_init_flag


   global mom_sys_abort_next_event
   if { [info exists mom_sys_abort_next_event] } {
      if { [llength [info commands PB_CMD_kin_abort_event]] } {
         PB_CMD_kin_abort_event
      }
   }


   PB_CMD_CycleDrillByMeasOutStart
   PB_CMD_OPREDELENIE_FEED
   PB_CMD_init_cycle
   PB_CMD_Cycle_podhod_with_condition
   PB_CMD_CYCLE_PLANE_CHANGE
   MOM_force Once X Y
   MOM_do_template cycle_bore
   PB_CMD_CycleDrillByMeasOutEnd
   set cycle_init_flag FALSE
}


#=============================================================
proc MOM_bore_back { } {
#=============================================================
  global cycle_name
  global cycle_init_flag

   set cycle_init_flag TRUE
   set cycle_name BORE_BACK
   CYCLE_SET
}


#=============================================================
proc MOM_bore_back_move { } {
#=============================================================
   global cycle_init_flag


   global mom_sys_abort_next_event
   if { [info exists mom_sys_abort_next_event] } {
      if { [llength [info commands PB_CMD_kin_abort_event]] } {
         PB_CMD_kin_abort_event
      }
   }


   PB_CMD_CycleDrillByMeasOutStart
   PB_CMD_OPREDELENIE_FEED
   PB_CMD_init_cycle
   PB_CMD_Cycle_podhod_with_condition
   PB_CMD_CYCLE_PLANE_CHANGE
   MOM_force Once X Y
   MOM_do_template cycle_bore_back
   PB_CMD_CycleDrillByMeasOutEnd
   set cycle_init_flag FALSE
}


#=============================================================
proc MOM_bore_drag { } {
#=============================================================
  global cycle_name
  global cycle_init_flag

   set cycle_init_flag TRUE
   set cycle_name BORE_DRAG
   CYCLE_SET
}


#=============================================================
proc MOM_bore_drag_move { } {
#=============================================================
   global cycle_init_flag


   global mom_sys_abort_next_event
   if { [info exists mom_sys_abort_next_event] } {
      if { [llength [info commands PB_CMD_kin_abort_event]] } {
         PB_CMD_kin_abort_event
      }
   }


   PB_CMD_CycleDrillByMeasOutStart
   PB_CMD_OPREDELENIE_FEED
   PB_CMD_init_cycle
   PB_CMD_Cycle_podhod_with_condition
   PB_CMD_CYCLE_PLANE_CHANGE
   MOM_force Once X Y
   MOM_do_template cycle_bore_drag
   PB_CMD_CycleDrillByMeasOutEnd
   set cycle_init_flag FALSE
}


#=============================================================
proc MOM_bore_dwell { } {
#=============================================================
  global cycle_name
  global cycle_init_flag

   set cycle_init_flag TRUE
   set cycle_name BORE_DWELL
   CYCLE_SET
}


#=============================================================
proc MOM_bore_dwell_move { } {
#=============================================================
   global cycle_init_flag


   global mom_sys_abort_next_event
   if { [info exists mom_sys_abort_next_event] } {
      if { [llength [info commands PB_CMD_kin_abort_event]] } {
         PB_CMD_kin_abort_event
      }
   }


   PB_CMD_CycleDrillByMeasOutStart
   PB_CMD_OPREDELENIE_FEED
   PB_CMD_init_cycle
   PB_CMD_Cycle_podhod_with_condition
   PB_CMD_CYCLE_PLANE_CHANGE
   MOM_force Once X Y
   MOM_do_template cycle_bore_dwell
   PB_CMD_CycleDrillByMeasOutEnd
   set cycle_init_flag FALSE
}


#=============================================================
proc MOM_bore_manual { } {
#=============================================================
  global cycle_name
  global cycle_init_flag

   set cycle_init_flag TRUE
   set cycle_name BORE_MANUAL
   CYCLE_SET
}


#=============================================================
proc MOM_bore_manual_move { } {
#=============================================================
   global cycle_init_flag


   global mom_sys_abort_next_event
   if { [info exists mom_sys_abort_next_event] } {
      if { [llength [info commands PB_CMD_kin_abort_event]] } {
         PB_CMD_kin_abort_event
      }
   }


   PB_CMD_CycleDrillByMeasOutStart
   PB_CMD_OPREDELENIE_FEED
   PB_CMD_init_cycle
   PB_CMD_Cycle_podhod_with_condition
   PB_CMD_CYCLE_PLANE_CHANGE
   MOM_force Once X Y
   MOM_do_template cycle_bore_manual
   PB_CMD_CycleDrillByMeasOutEnd
   set cycle_init_flag FALSE
}


#=============================================================
proc MOM_bore_manual_dwell { } {
#=============================================================
  global cycle_name
  global cycle_init_flag

   set cycle_init_flag TRUE
   set cycle_name BORE_MANUAL_DWELL
   CYCLE_SET
}


#=============================================================
proc MOM_bore_manual_dwell_move { } {
#=============================================================
   global cycle_init_flag


   global mom_sys_abort_next_event
   if { [info exists mom_sys_abort_next_event] } {
      if { [llength [info commands PB_CMD_kin_abort_event]] } {
         PB_CMD_kin_abort_event
      }
   }


   PB_CMD_CycleDrillByMeasOutStart
   PB_CMD_OPREDELENIE_FEED
   PB_CMD_init_cycle
   PB_CMD_Cycle_podhod_with_condition
   PB_CMD_CYCLE_PLANE_CHANGE
   MOM_force Once X Y
   MOM_do_template cycle_bore_manual_dwell
   PB_CMD_CycleDrillByMeasOutEnd
   set cycle_init_flag FALSE
}


#=============================================================
proc MOM_bore_no_drag { } {
#=============================================================
  global cycle_name
  global cycle_init_flag

   set cycle_init_flag TRUE
   set cycle_name BORE_NO_DRAG
   CYCLE_SET
}


#=============================================================
proc MOM_bore_no_drag_move { } {
#=============================================================
   global cycle_init_flag


   global mom_sys_abort_next_event
   if { [info exists mom_sys_abort_next_event] } {
      if { [llength [info commands PB_CMD_kin_abort_event]] } {
         PB_CMD_kin_abort_event
      }
   }


   PB_CMD_CycleDrillByMeasOutStart
   PB_CMD_OPREDELENIE_FEED
   PB_CMD_init_cycle
   PB_CMD_Cycle_podhod_with_condition
   PB_CMD_CYCLE_PLANE_CHANGE
   MOM_force Once X Y
   MOM_do_template cycle_bore_no_drag
   PB_CMD_CycleDrillByMeasOutEnd
   set cycle_init_flag FALSE
}


#=============================================================
proc MOM_circular_move { } {
#=============================================================

   global mom_sys_abort_next_event
   if { [info exists mom_sys_abort_next_event] } {
      if { [llength [info commands PB_CMD_kin_abort_event]] } {
         PB_CMD_kin_abort_event
      }
   }


   CIRCLE_SET
   if { [PB_CMD__check_block_circular_move_1] } {
      MOM_force Once X Y R
      MOM_do_template circular_move_1
   }
   if { [PB_CMD__check_block_circular_move_2] } {
      MOM_force Once X Y I J
      MOM_do_template circular_move_2
   }
}


#=============================================================
proc MOM_clamp { } {
#=============================================================
   global mom_clamp_axis
   global mom_clamp_status
   global mom_clamp_text
   PB_CMD_MOM_clamp
}


#=============================================================
proc MOM_coolant_off { } {
#=============================================================
   COOLANT_SET
   PB_CMD_COOLANT_EVENT_OFF
   PB_CMD_Coolant_off
   PB_CMD_Coolant_off_event
}


#=============================================================
proc MOM_coolant_on { } {
#=============================================================
   COOLANT_SET
   PB_CMD_COOLANT_EVENT_ON
   PB_CMD_CMD_Coolant_on_event
}


#=============================================================
proc MOM_cutcom_on { } {
#=============================================================
   CUTCOM_SET

   global mom_cutcom_adjust_register
   set cutcom_register_min 1
   set cutcom_register_max 99
   if { [info exists mom_cutcom_adjust_register] } {
      if { $mom_cutcom_adjust_register < $cutcom_register_min ||\
           $mom_cutcom_adjust_register > $cutcom_register_max } {
         CATCH_WARNING "CUTCOM register $mom_cutcom_adjust_register must be within the range between 1 and 99"
      }
   }
   PB_CMD_cutcom_na_raznost_on
}


#=============================================================
proc MOM_cutcom_off { } {
#=============================================================
   CUTCOM_SET
   PB_CMD_CUTCOM_OFF
}


#=============================================================
proc MOM_cycle_off { } {
#=============================================================
   PB_CMD_CycleDrillByMeasOutEnd
   PB_CMD_G80
   PB_CMD_Force_feed
}


#=============================================================
proc MOM_cycle_plane_change { } {
#=============================================================
  global cycle_init_flag
  global mom_cycle_tool_axis_change
  global mom_cycle_clearance_plane_change

   set cycle_init_flag TRUE
   PB_CMD_cycle_plane_change
   set cycle_init_flag FALSE
}


#=============================================================
proc MOM_delay { } {
#=============================================================
   PB_DELAY_TIME_SET
   MOM_do_template delay
}


#=============================================================
proc MOM_drill { } {
#=============================================================
  global cycle_name
  global cycle_init_flag

   set cycle_init_flag TRUE
   set cycle_name DRILL
   CYCLE_SET
}


#=============================================================
proc MOM_drill_move { } {
#=============================================================
   global cycle_init_flag


   global mom_sys_abort_next_event
   if { [info exists mom_sys_abort_next_event] } {
      if { [llength [info commands PB_CMD_kin_abort_event]] } {
         PB_CMD_kin_abort_event
      }
   }


   PB_CMD_CycleDrillByMeasOutStart
   PB_CMD_OPREDELENIE_FEED
   PB_CMD_init_cycle
   PB_CMD_Cycle_podhod_with_condition
   PB_CMD_CYCLE_PLANE_CHANGE
   MOM_force Once X Y
   MOM_do_template cycle_drill
   PB_CMD_CycleDrillByMeasOutEnd
   set cycle_init_flag FALSE
}


#=============================================================
proc MOM_drill_break_chip { } {
#=============================================================
  global cycle_name
  global cycle_init_flag

   set cycle_init_flag TRUE
   set cycle_name DRILL_BREAK_CHIP
   CYCLE_SET
}


#=============================================================
proc MOM_drill_break_chip_move { } {
#=============================================================
   global cycle_init_flag


   global mom_sys_abort_next_event
   if { [info exists mom_sys_abort_next_event] } {
      if { [llength [info commands PB_CMD_kin_abort_event]] } {
         PB_CMD_kin_abort_event
      }
   }


   PB_CMD_CycleDrillByMeasOutStart
   PB_CMD_OPREDELENIE_FEED
   PB_CMD_init_cycle
   PB_CMD_Cycle_podhod_with_condition
   PB_CMD_CYCLE_PLANE_CHANGE
   MOM_force Once X Y
   MOM_do_template cycle_drill_break_chip
   PB_CMD_CycleDrillByMeasOutEnd
   set cycle_init_flag FALSE
}


#=============================================================
proc MOM_drill_deep { } {
#=============================================================
  global cycle_name
  global cycle_init_flag

   set cycle_init_flag TRUE
   set cycle_name DRILL_DEEP
   CYCLE_SET
}


#=============================================================
proc MOM_drill_deep_move { } {
#=============================================================
   global cycle_init_flag


   global mom_sys_abort_next_event
   if { [info exists mom_sys_abort_next_event] } {
      if { [llength [info commands PB_CMD_kin_abort_event]] } {
         PB_CMD_kin_abort_event
      }
   }


   PB_CMD_CycleDrillByMeasOutStart
   PB_CMD_OPREDELENIE_FEED
   PB_CMD_init_cycle
   PB_CMD_Cycle_podhod_with_condition
   PB_CMD_CYCLE_PLANE_CHANGE
   MOM_force Once X Y
   MOM_do_template cycle_drill_deep
   PB_CMD_CycleDrillByMeasOutEnd
   set cycle_init_flag FALSE
}


#=============================================================
proc MOM_drill_dwell { } {
#=============================================================
  global cycle_name
  global cycle_init_flag

   set cycle_init_flag TRUE
   set cycle_name DRILL_DWELL
   CYCLE_SET
}


#=============================================================
proc MOM_drill_dwell_move { } {
#=============================================================
   global cycle_init_flag


   global mom_sys_abort_next_event
   if { [info exists mom_sys_abort_next_event] } {
      if { [llength [info commands PB_CMD_kin_abort_event]] } {
         PB_CMD_kin_abort_event
      }
   }


   PB_CMD_CycleDrillByMeasOutStart
   PB_CMD_OPREDELENIE_FEED
   PB_CMD_init_cycle
   PB_CMD_Cycle_podhod_with_condition
   PB_CMD_CYCLE_PLANE_CHANGE
   MOM_force Once X Y
   MOM_do_template cycle_drill_dwell
   PB_CMD_CycleDrillByMeasOutEnd
   set cycle_init_flag FALSE
}


#=============================================================
proc MOM_drill_text { } {
#=============================================================
  global cycle_name
  global cycle_init_flag

   set cycle_init_flag TRUE
   set cycle_name DRILL_TEXT
   CYCLE_SET
}


#=============================================================
proc MOM_drill_text_move { } {
#=============================================================
   global cycle_init_flag


   global mom_sys_abort_next_event
   if { [info exists mom_sys_abort_next_event] } {
      if { [llength [info commands PB_CMD_kin_abort_event]] } {
         PB_CMD_kin_abort_event
      }
   }


   set cycle_init_flag FALSE
}


#=============================================================
proc MOM_end_of_path { } {
#=============================================================
  global mom_sys_add_cutting_time mom_sys_add_non_cutting_time
  global mom_cutting_time mom_machine_time

  # Accumulated time should be in minutes.
   set mom_cutting_time [expr $mom_cutting_time + $mom_sys_add_cutting_time]
   set mom_machine_time [expr $mom_machine_time + $mom_sys_add_cutting_time + $mom_sys_add_non_cutting_time]
   MOM_reload_variable mom_cutting_time
   MOM_reload_variable mom_machine_time

   if [llength [info commands PB_CMD_kin_end_of_path] ] {
      PB_CMD_kin_end_of_path
   }

   PB_CMD_OPERATION_END_NAME_OUTPUT
   PB_CMD_ADAPTIV_FINISH_INIT_PATH_END
   PB_CMD_ADAPTIVE_ROUGH_OUT_MEMORY_END_PRG
   global mom_sys_in_operation
   set mom_sys_in_operation 0
}


#=============================================================
proc MOM_end_of_subop_path { } {
#=============================================================
}


#=============================================================
proc MOM_first_move { } {
#=============================================================
  global mom_feed_rate mom_feed_rate_per_rev mom_motion_type
  global mom_kin_max_fpm mom_motion_event
   COOLANT_SET ; CUTCOM_SET ; SPINDLE_SET ; RAPID_SET
   PB_CMD_PROBE_ProverkaFirstMove
   PB_CMD_UserTypeEvent
   PB_CMD_INIT_CORRECTOR
   PB_CMD_Coolant_on
   PB_CMD_OTSKOK_V_NACHALE_PEREHODA
   PB_CMD_CONTROL_SPEENDLE_SPEED
   PB_CMD_FEED_CONTROL
   PB_CMD_5_AXIS_VIVOD
   PB_CMD_MACHINE_TIME_CUTTING_TIME
   PB_CMD_ADAPTIV_FINISH_CUTING_INIT_MEMORY
   catch { MOM_$mom_motion_event }
}


#=============================================================
proc MOM_first_tool { } {
#=============================================================
  global mom_sys_first_tool_handled

  # First tool only gets handled once
   if { [info exists mom_sys_first_tool_handled] } {
      MOM_tool_change
      return
   }

   set mom_sys_first_tool_handled 1

   MOM_tool_change
}


#=============================================================
proc MOM_from_move { } {
#=============================================================
  global mom_feed_rate mom_feed_rate_per_rev  mom_motion_type mom_kin_max_fpm
   COOLANT_SET ; CUTCOM_SET ; SPINDLE_SET ; RAPID_SET
   PB_CMD_ZAPRET_FROM
}


#=============================================================
proc MOM_gohome_move { } {
#=============================================================
   PB_CMD_Zapret_GOHOME
   MOM_rapid_move
}


#=============================================================
proc MOM_head { } {
#=============================================================
   global mom_head_name
}


#=============================================================
proc MOM_Head { } {
#=============================================================
   MOM_head
}


#=============================================================
proc MOM_HEAD { } {
#=============================================================
   MOM_head
}


#=============================================================
proc MOM_helix_move { } {
#=============================================================
   if { [PB_CMD__check_block_helix_move_1] } {
      MOM_force Once R
      MOM_do_template helix_move_1
   }
   if { [PB_CMD__check_block_helix_move_2] } {
      MOM_force Once I J
      MOM_do_template helix_move_2
   }
}


#=============================================================
proc MOM_initial_move { } {
#=============================================================
  global mom_feed_rate mom_feed_rate_per_rev mom_motion_type
  global mom_kin_max_fpm mom_motion_event
   COOLANT_SET ; CUTCOM_SET ; SPINDLE_SET ; RAPID_SET
   PB_CMD_PROBE_ProverkaFirstMove
   PB_CMD_UserTypeEvent
   PB_CMD_INIT_CORRECTOR
   PB_CMD_Coolant_on
   PB_CMD_OTSKOK_V_NACHALE_PEREHODA
   PB_CMD_CONTROL_SPEENDLE_SPEED
   PB_CMD_FEED_CONTROL
   PB_CMD_5_AXIS_VIVOD
   PB_CMD_MACHINE_TIME_CUTTING_TIME
   PB_CMD_ADAPTIV_FINISH_CUTING_INIT_MEMORY

  global mom_programmed_feed_rate
   if { [EQ_is_equal $mom_programmed_feed_rate 0] } {
      MOM_rapid_move
   } else {
      MOM_linear_move
   }
}


#=============================================================
proc MOM_insert { } {
#=============================================================
   global mom_Instruction
   PB_CMD_MOM_insert
}


#=============================================================
proc MOM_instance_operation_handler { } {
#=============================================================
   global mom_handle_instanced_operations
}


#=============================================================
proc MOM_length_compensation { } {
#=============================================================
   TOOL_SET MOM_length_compensation
   MOM_do_template tool_length_adjust
}


#=============================================================
proc MOM_linear_move { } {
#=============================================================

   global mom_sys_abort_next_event
   if { [info exists mom_sys_abort_next_event] } {
      if { [llength [info commands PB_CMD_kin_abort_event]] } {
         PB_CMD_kin_abort_event
      }
   }


   global first_linear_move

   if { !$first_linear_move } {
      PB_first_linear_move
      incr first_linear_move
   }

   PB_CMD_LINEAR_MOVE_FOR_CUTCOM
   PB_CMD_Out_linear_move
}


#=============================================================
proc MOM_load_tool { } {
#=============================================================
   global mom_tool_change_type mom_manual_tool_change
   global mom_tool_number mom_next_tool_number
   global mom_sys_tool_number_max mom_sys_tool_number_min

   if { $mom_tool_number < $mom_sys_tool_number_min || \
        $mom_tool_number > $mom_sys_tool_number_max } {

      global mom_warning_info
      set mom_warning_info "Tool number to be output ($mom_tool_number) exceeds limits of\
                            ($mom_sys_tool_number_min/$mom_sys_tool_number_max)"
      MOM_catch_warning
   }

}


#=============================================================
proc MOM_lock_axis { } {
#=============================================================
   global mom_lock_axis
   global mom_lock_axis_plane
   global mom_lock_axis_value
   PB_CMD_MOM_lock_axis
}


#=============================================================
proc MOM_operator_message { } {
#=============================================================
   global mom_operator_message
   PB_CMD_MOM_operator_message_new
   PB_CMD_MOM_operator_message
}


#=============================================================
proc MOM_opskip_off { } {
#=============================================================
   global mom_opskip_text
   PB_CMD_MOM_opskip_off
}


#=============================================================
proc MOM_opskip_on { } {
#=============================================================
   global mom_opskip_text
   PB_CMD_MOM_opskip_on
}


#=============================================================
proc MOM_opstop { } {
#=============================================================
   PB_CMD_Opstop
}


#=============================================================
proc MOM_origin { } {
#=============================================================
   global mom_X
   global mom_Y
   global mom_Z
   global mom_origin_text
}


#=============================================================
proc MOM_power { } {
#=============================================================
   global mom_power_value
   global mom_power_text
}


#=============================================================
proc MOM_pprint { } {
#=============================================================
   global mom_pprint
   PB_CMD_MOM_pprint
}


#=============================================================
proc MOM_prefun { } {
#=============================================================
   PB_CMD_PREFUN
}


#=============================================================
proc MOM_probe_angled_surface_point { } {
#=============================================================
   PB_CMD_PROBE_ProverkaFirstMove
   PB_CMD_PROBE_POINT
   PB_CMD_CycleDrillByMeasMemory
}


#=============================================================
proc MOM_probe_change { } {
#=============================================================
   PB_CMD_PROBE_TOOL_CHANGE
}


#=============================================================
proc MOM_probe_four_point_bore { } {
#=============================================================
   PB_CMD_PROBE_ProverkaFirstMove
   PB_CMD_PROBE_ELEMENT
}


#=============================================================
proc MOM_probe_four_point_boss { } {
#=============================================================
   PB_CMD_PROBE_ProverkaFirstMove
   PB_CMD_PROBE_ELEMENT
}


#=============================================================
proc MOM_probe_protected_move { } {
#=============================================================
   PB_CMD_PROBE_MOVE
}


#=============================================================
proc MOM_probe_single_direction_point { } {
#=============================================================
   PB_CMD_PROBE_ProverkaFirstMove
   PB_CMD_PROBE_POINT
}


#=============================================================
proc MOM_probe_three_point_bore { } {
#=============================================================
   PB_CMD_PROBE_ProverkaFirstMove
   PB_CMD_PROBE_ELEMENT
}


#=============================================================
proc MOM_probe_three_point_boss { } {
#=============================================================
   PB_CMD_PROBE_ProverkaFirstMove
   PB_CMD_PROBE_ELEMENT
}


#=============================================================
proc MOM_rapid_move { } {
#=============================================================
  global rapid_spindle_inhibit rapid_traverse_inhibit
  global spindle_first is_from
  global mom_cycle_spindle_axis traverse_axis1 traverse_axis2
  global mom_motion_event


   global mom_sys_abort_next_event
   if { [info exists mom_sys_abort_next_event] } {
      if { [llength [info commands PB_CMD_kin_abort_event]] } {
         PB_CMD_kin_abort_event
      }
   }


   set spindle_first NONE

   set aa(0) X ; set aa(1) Y ; set aa(2) Z
   RAPID_SET
   set rapid_traverse_blk {G_motion X Y Z fourth_axis M_coolant}
   set rapid_traverse_mod {}
   MOM_do_template rapid_traverse
}


#=============================================================
proc MOM_rotate { } {
#=============================================================
   global mom_rotate_axis_type
   global mom_rotation_mode
   global mom_rotation_direction
   global mom_rotation_angle
   global mom_rotation_reference_mode
   global mom_rotation_text
   PB_CMD_MOM_rotate
}


#=============================================================
proc MOM_select_head { } {
#=============================================================
   global mom_head_type
   global mom_head_text
}


#=============================================================
proc MOM_sequence_number { } {
#=============================================================
   global mom_sequence_mode
   global mom_sequence_number
   global mom_sequence_increment
   global mom_sequence_frequency
   global mom_sequence_text
   SEQNO_SET
}


#=============================================================
proc MOM_set_axis { } {
#=============================================================
   global mom_axis_position
   global mom_axis_position_value
}


#=============================================================
proc MOM_set_modes { } {
#=============================================================
   MODES_SET
}


#=============================================================
proc MOM_set_polar { } {
#=============================================================
   global mom_coordinate_output_mode
}


#=============================================================
proc MOM_spindle_rpm { } {
#=============================================================
   SPINDLE_SET
   MOM_force Once S M_spindle
   MOM_do_template spindle_rpm
}


#=============================================================
proc MOM_spindle_off { } {
#=============================================================
   PB_CMD_spindle_off
   MOM_do_template spindle_off
}


#=============================================================
proc MOM_start_of_path { } {
#=============================================================
  global mom_sys_in_operation
   set mom_sys_in_operation 1

  global first_linear_move ; set first_linear_move 0
   TOOL_SET MOM_start_of_path


  global mom_sys_add_cutting_time mom_sys_add_non_cutting_time
  global mom_sys_machine_time mom_machine_time
   set mom_sys_add_cutting_time 0.0
   set mom_sys_add_non_cutting_time 0.0
   set mom_sys_machine_time $mom_machine_time

   if [llength [info commands PB_CMD_kin_start_of_path] ] {
      PB_CMD_kin_start_of_path
   }

   MOM_set_seq_on
   PB_CMD_proverka_imeni_operacii
   PB_CMD_INIT_VAR_IN_START_PEREHOD
   PB_CMD_ADAPTIV_FINISH_OPERATION_LABEL
   PB_CMD_5_COORD_OBRABOTKA
   PB_CMD_PROBE_INIT_START_OF_PART
}


#=============================================================
proc MOM_start_of_subop_path { } {
#=============================================================
}


#=============================================================
proc MOM_stop { } {
#=============================================================
   MOM_do_template stop
}


#=============================================================
proc MOM_tap { } {
#=============================================================
  global cycle_name
  global cycle_init_flag

   set cycle_init_flag TRUE
   set cycle_name TAP
   CYCLE_SET
}


#=============================================================
proc MOM_tap_move { } {
#=============================================================
   global cycle_init_flag


   global mom_sys_abort_next_event
   if { [info exists mom_sys_abort_next_event] } {
      if { [llength [info commands PB_CMD_kin_abort_event]] } {
         PB_CMD_kin_abort_event
      }
   }


   PB_CMD_CycleDrillByMeasOutStart
   PB_CMD_OPREDELENIE_FEED
   PB_CMD_init_cycle
   PB_CMD_Cycle_podhod_with_condition
   PB_CMD_CYCLE_PLANE_CHANGE
   if { [PB_CMD__check_block_cycle_tap] } {
      MOM_force Once X Y
      MOM_do_template cycle_tap
   }
   if { [PB_CMD__check_block_tap] } {
      MOM_force Once X Y
      MOM_do_template cycle_tap_5
   }
   PB_CMD_CycleDrillByMeasOutEnd
   PB_CMD_Vivod_oborotov_posle_resbi
   set cycle_init_flag FALSE
}


#=============================================================
proc MOM_text { } {
#=============================================================
   global mom_user_defined_text
   PB_CMD_MOM_text
}


#=============================================================
proc MOM_tool_change { } {
#=============================================================
   global mom_tool_change_type mom_manual_tool_change
   global mom_tool_number mom_next_tool_number
   global mom_sys_tool_number_max mom_sys_tool_number_min

   if { $mom_tool_number < $mom_sys_tool_number_min || \
        $mom_tool_number > $mom_sys_tool_number_max } {

      global mom_warning_info
      set mom_warning_info "Tool number to be output ($mom_tool_number) exceeds limits of\
                            ($mom_sys_tool_number_min/$mom_sys_tool_number_max)"
      MOM_catch_warning
   }

   if { [info exists mom_tool_change_type] } {
      switch $mom_tool_change_type {
         MANUAL { PB_manual_tool_change }
         AUTO   { PB_auto_tool_change }
      }
   } elseif { [info exists mom_manual_tool_change] } {
      if { ![string compare $mom_manual_tool_change "TRUE"] } {
         PB_manual_tool_change
      }
   }
}


#=============================================================
proc MOM_tool_preselect { } {
#=============================================================
   global mom_tool_preselect_number mom_tool_number mom_next_tool_number
   global mom_sys_tool_number_max mom_sys_tool_number_min

   if { [info exists mom_tool_preselect_number] } {
      if { $mom_tool_preselect_number < $mom_sys_tool_number_min || \
           $mom_tool_preselect_number > $mom_sys_tool_number_max } {

         global mom_warning_info
         set mom_warning_info "Preselected Tool number ($mom_tool_preselect_number) exceeds limits of\
                               ($mom_sys_tool_number_min/$mom_sys_tool_number_max)"
         MOM_catch_warning
      }

      set mom_next_tool_number $mom_tool_preselect_number
   }

   MOM_do_template Tool_preselect
}


#=============================================================
proc MOM_workpiece_load { } {
#=============================================================
   global mom_spindle_number
}


#=============================================================
proc MOM_workpiece_takeover { } {
#=============================================================
   global mom_spindle_2_position
   global mom_takeover_csys
}


#=============================================================
proc MOM_workpiece_unload { } {
#=============================================================
   global mom_spindle_number
}


#=============================================================
proc MOM_zero { } {
#=============================================================
   global mom_work_coordinate_number
}


#=============================================================
proc PB_approach_move { } {
#=============================================================
   PB_CMD_ADAPTIVE_ROUGH_FORCE_FEED_APPROACH
}


#=============================================================
proc PB_auto_tool_change { } {
#=============================================================
   global mom_tool_number mom_next_tool_number
   if { ![info exists mom_next_tool_number] } {
      set mom_next_tool_number $mom_tool_number
   }

   PB_CMD_PROVERKA_NOMERA_INSTRUMENTA
   PB_CMD_tool_datas
   PB_CMD_tool_change_force_addresses
   PB_CMD_OTSKOK_PERETD_SMENOY
   PB_CMD_TOOL_VAR_OR_TOOL_NUMBER_OUT_SELECT
   MOM_force Once T D M
   MOM_do_template tool_change_1
   PB_CMD_PRESELECT_TOOL
   PB_CMD_TOOL_CHANGE
   PB_CMD_MACHINE_TIME_TOOL_LIST
   PB_CMD_ADAPTIV_OUT_TOOLNO
}


#=============================================================
proc PB_engage_move { } {
#=============================================================
   PB_CMD_MACHINE_TIME_ENGAGE_TIME
}


#=============================================================
proc PB_feedrates { } {
#=============================================================
}


#=============================================================
proc PB_first_cut { } {
#=============================================================
}


#=============================================================
proc PB_first_linear_move { } {
#=============================================================
  global mom_sys_first_linear_move

  # Set this variable to signal 1st linear move has been handled.
   set mom_sys_first_linear_move 1

}


#=============================================================
proc PB_manual_tool_change { } {
#=============================================================
   PB_CMD_Init_manual_tool
   MOM_do_template manual_tool_change
}


#=============================================================
proc PB_retract_move { } {
#=============================================================
   PB_CMD_MACHINE_TIME_RETRACT_TIME
}


#=============================================================
proc PB_return_move { } {
#=============================================================
}


#=============================================================
proc PB_start_of_program { } {
#=============================================================
PB_CMD_Call_PB_CMD_init_dll


   if [llength [info commands PB_CMD_kin_start_of_program] ] {
      PB_CMD_kin_start_of_program
   }

   MOM_set_seq_on
   PB_CMD_CYCLE_UPLEVEL
   PB_CMD_INIT_VARS_PROGRAM_START
   PB_CMD_INIT_VARS_PROGRAMM_OLD
   PB_CMD_Init_vars_OLD
   PB_CMD_InitProc
   PB_CMD_ADAPTIV_FINISH_INIT_START_PROG
   PB_CMD_ADAPTIV_ROUGH_INIT_START_PROG
   PB_CMD_MACHINE_PARAMETERS
   PB_CMD_Init_tools_var
   PB_CMD_PROBE_INIT_START_OF_PROG
   PB_CMD_PROBE_INIT_PROC
   PB_CMD_check_filename
   PB_CMD_Start_modal_functions
   PB_CMD_Otskok_START_POS

   if [llength [info commands PB_CMD_kin_start_of_program_2] ] {
      PB_CMD_kin_start_of_program_2
   }
}


#=============================================================
proc PB_user_def_axis_limit_action { args } {
#=============================================================
}


#=============================================================
proc PB_CMD_1MACHINE_INFO { } {
#=============================================================
#########################################

#Станок: IDP_VMC855_2SE
#Система ЧПУ: Fanuc 0i-MF Plus

#Год выпуска: - 2025
#Cерийный номер: FLLS25201

#Тип станка: 4-x координатный вертикально-фрезерный станок.
#Конус: BT40

#########################################

#Модель: X0.0 Y0.0 Z0.0 A0.0

#########################################

#Концевики:  LIMIT 1-   LIMIT 1+
#X             -1.0       +801.0
#Y           -551.0         +1.0
#Z           -551.0         +1.0
#A          -9999.0     +99999.0

#(вращение в плюс по часовой смотря вдоль положительного направления оси X)
#(переход по наикратчайшему)

#Fmax(ускор.) = 26 м/мин
#Fmax(рабоч.) = 12 м/мин

#n min = 1 об/мин n max = 10000 об/мин
#########################################

#Количество привязок: G54...G59; G54.1 P1...G54.1 P48

#########################################

#Вызов инструмента:     T"<number>" M6
#Количество инструментов в магазине: 24
#Количество корректоров в таблице: 1...400
#Время автоматической смены инструмента: 3.5 c
#Количество корректоров у одного инструмента: -

#Смена инструмента:
#G91 G28 Z-22.215
#M6

#########################################

#М-коды:

#M8        - СОЖ внешняя вкл.
#M9        - СОЖ выкл.



#########################################

#Базовый разворот:                                  +
#Функция отслеживания кончика инструмента():        -
#Функция высокосоростной обработки():               -
#Функция плана(MACRO O9999):                        +
#Функция разворота СК вокруг оси инстр.(  ):        -
#Функции сверления:                                 +
#Функция резьбофрезерования:                        -
#Функция смещения СК (G52):                         +

#########################################

#Кол-во макро переменных:
#   #1...#33
# #100...#149
# #500...#531










}


#=============================================================
proc PB_CMD_5_AXIS_VIVOD { } {
#============================================================
PB_CMD_XXX_5_AXIS_VIVOD
}


#=============================================================
proc PB_CMD_5_COORD_OBRABOTKA { } {
#============================================================
PB_CMD_XXX_5_COORD_OBRABOTKA
}


#=============================================================
proc PB_CMD_ADAPTIVE_ROUGH { } {
#============================================================
PB_CMD_XXX_ADAPTIVE_ROUGH
}


#=============================================================
proc PB_CMD_ADAPTIVE_ROUGH_FORCE_FEED_APPROACH { } {
#============================================================
PB_CMD_XXX_ADAPTIVE_ROUGH_FORCE_FEED_APPROACH
}


#=============================================================
proc PB_CMD_ADAPTIVE_ROUGH_MEMORY { } {
#============================================================
PB_CMD_XXX_ADAPTIVE_ROUGH_MEMORY
}


#=============================================================
proc PB_CMD_ADAPTIVE_ROUGH_OUT_CYCLE { } {
#============================================================
PB_CMD_XXX_ADAPTIVE_ROUGH_OUT_CYCLE
}


#=============================================================
proc PB_CMD_ADAPTIVE_ROUGH_OUT_MEMORY_END_PRG { } {
#============================================================
PB_CMD_XXX_ADAPTIVE_ROUGH_OUT_MEMORY_END_PRG
}


#=============================================================
proc PB_CMD_ADAPTIV_FINISH_CUTING_INIT_MEMORY { } {
#============================================================
PB_CMD_XXX_ADAPTIV_FINISH_CUTING_INIT_MEMORY
}


#=============================================================
proc PB_CMD_ADAPTIV_FINISH_CUTING_OUT { } {
#============================================================
PB_CMD_XXX_ADAPTIV_FINISH_CUTING_OUT
}


#=============================================================
proc PB_CMD_ADAPTIV_FINISH_INIT_PATH_END { } {
#============================================================
PB_CMD_XXX_ADAPTIV_FINISH_INIT_PATH_END
}


#=============================================================
proc PB_CMD_ADAPTIV_FINISH_INIT_START_PROG { } {
#============================================================
PB_CMD_XXX_ADAPTIV_FINISH_INIT_START_PROG
}


#=============================================================
proc PB_CMD_ADAPTIV_FINISH_OPERATION_LABEL { } {
#============================================================
PB_CMD_XXX_ADAPTIV_FINISH_OPERATION_LABEL
}


#=============================================================
proc PB_CMD_ADAPTIV_OUT_TOOLNO { } {
#============================================================
PB_CMD_XXX_ADAPTIV_OUT_TOOLNO
}


#=============================================================
proc PB_CMD_ADAPTIV_ROUGH_INIT_START_PROG { } {
#============================================================
PB_CMD_XXX_ADAPTIV_ROUGH_INIT_START_PROG
}


#=============================================================
proc PB_CMD_A_axis_ude_limit_handler { } {
#=============================================================
global mom_SVH_850_A_axis_limit
global 4th_axis_limit

if {[string index $mom_SVH_850_A_axis_limit 0] == 1} { set 4th_axis_limit   "1" }
if {[string index $mom_SVH_850_A_axis_limit 0] == 2} { set 4th_axis_limit  "-1" }
}


#=============================================================
proc PB_CMD_CMD_Coolant_on_event { } {
#=============================================================
global mom_coolant_mode
global current_coolant_mode

set current_coolant_mode $mom_coolant_mode

if {$current_coolant_mode == ""} {
    set current_coolant_mode "FLOOD"
}

}


#=============================================================
proc PB_CMD_CONTROL_SPEENDLE_SPEED { } {
#=============================================================
global mom_spindle_speed mom_warning_info oper
global probing_operation


if {$probing_operation == "YES"} {
    return
}

if {$mom_spindle_speed == 0} {
    set mom_warning_info "В операции \"$oper\" не задано значение оборотов шпинделя!!!"
    MOM_output_to_listing_device $mom_warning_info
    MOM_abort "Нулевое значение оборотов шпинделя!!!"
}

if {$mom_spindle_speed > 12000} {
    set mom_warning_info "В операции \"$oper\" значение оборотов шпинделя превышает максимально допустимое для данного станка, 10 000 об/мин!!!"
    MOM_output_to_listing_device $mom_warning_info
    MOM_abort "Превышение допустимого значения оборотов шпинделя!!!"
}
}


#=============================================================
proc PB_CMD_COOLANT_EVENT_OFF { } {
#=============================================================
return
global mom_coolant_text coolant_off_all_operation
if {[info exists mom_coolant_text] && $mom_coolant_text == "ALL"} {
    set coolant_off_all_operation 1
    set mom_coolant_text " "
}

global coolant_mode
set coolant_mode "OFF"

PB_CMD_COOLANT_OFF

}


#=============================================================
proc PB_CMD_COOLANT_EVENT_ON { } {
#=============================================================
return
global mom_coolant_text coolant_off_all_operation
if {[info exists mom_coolant_text] && $mom_coolant_text == "ALL"} {
    set coolant_off_all_operation 0;
    set mom_coolant_text " "
}

global mom_coolant_mode coolant_mode
global mom_operation_type mom_cycle_definition_mode
global mom_motion_type

set coolant_mode $mom_coolant_mode

COOLANT_PARAMETERS $coolant_mode

if {$mom_operation_type == "Drilling" && $mom_cycle_definition_mode == 1 && ($mom_motion_type == "ENGAGE" || $mom_motion_type == "RETRACT")} {
    PB_CMD_COOLANT_ON
}

}


#=============================================================
proc PB_CMD_COOLANT_INIT { } {
#=============================================================
global COOLANT_ON_OUT COOLANT_OFF_OUT          ;# Внешняя          ("ON"    - "Вкл")
global COOLANT_ON_OUT_INS COOLANT_OFF_OUT_INS  ;# Внешняя и внутр. ("FLOOD" - "Полив")
global COOLANT_ON_AIR COOLANT_OFF_AIR          ;# Воздух           ("MIST"  - "Распыление")
global COOLANT_ON_TAP COOLANT_OFF_TAP          ;# Резьба           ("TAP"   - "Резьба")
global COOLANT_ON_INS COOLANT_OFF_INS          ;# Внутренняя       ("THRU"  - "Сквозная")

set COOLANT_ON_OUT      "M8"
set COOLANT_ON_OUT_INS  "M8"
set COOLANT_ON_AIR      "M7"
set COOLANT_ON_TAP      "M8"
set COOLANT_ON_INS      "M17"

set COOLANT_OFF_OUT     "M9"
set COOLANT_OFF_OUT_INS "M9"
set COOLANT_OFF_AIR     "M9"
set COOLANT_OFF_TAP     "M9"
set COOLANT_OFF_INS     "M9"

global coolant_off_all_operation
set coolant_off_all_operation 0

global mom_coolant_mode coolant_mode prev_coolant_mode
set mom_coolant_mode  "ON"
set coolant_mode      "ON"
set prev_coolant_mode "-1"

global coolant_command_on coolant_command_off
set coolant_command_on  "$COOLANT_ON_OUT"
set coolant_command_off "$COOLANT_OFF_OUT"

global coolant_status_mode
set coolant_status_mode 0

global coolant_list_tool_name
global coolant_list_coolant_mode
set coolant_list_tool_name [list]
set coolant_list_coolant_mode [list]

uplevel #0 {
proc COOLANT_PARAMETERS {local_var_coolant_mode} {
    global coolant_command_on coolant_command_off
    global COOLANT_ON_OUT COOLANT_ON_OUT_INS COOLANT_ON_AIR COOLANT_ON_TAP COOLANT_ON_INS
    global COOLANT_OFF_OUT COOLANT_OFF_OUT_INS COOLANT_OFF_AIR COOLANT_OFF_TAP COOLANT_OFF_INS
    switch -exact -- $local_var_coolant_mode {
        "ON"    {set coolant_command_on $COOLANT_ON_OUT; set coolant_command_off $COOLANT_OFF_OUT}
        "FLOOD" {set coolant_command_on $COOLANT_ON_OUT_INS;  set coolant_command_off $COOLANT_OFF_OUT_INS}
        "MIST"  {set coolant_command_on $COOLANT_ON_AIR;     set coolant_command_off $COOLANT_OFF_AIR}
        "TAP"   {set coolant_command_on $COOLANT_ON_TAP;     set coolant_command_off $COOLANT_OFF_TAP}
        "THRU"  {set coolant_command_on $COOLANT_ON_INS;  set coolant_command_off $COOLANT_OFF_INS}
    }
}

};# uplevel

}


#=============================================================
proc PB_CMD_COOLANT_INIT_OPER { } {
#=============================================================
global coolant_command_on coolant_command_off
global coolant_mode
global coolant_status_mode
global coolant_list_tool_name coolant_list_coolant_mode
global mom_tool_name mom_tool_coolant_through

if {[info exists mom_tool_coolant_through] && $mom_tool_coolant_through == "Yes"} {
    COOLANT_PARAMETERS "THRU"
}
set coolant_number_current_tool_from_list_tool_name 0
set local_var_check_tool_name_in_list_tool_name 0

for {set i 0} {$i < [llength $coolant_list_tool_name]} {incr i} {
    if {[lindex $coolant_list_tool_name $i] == $mom_tool_name} {
        incr local_var_check_tool_name_in_list_tool_name
        set coolant_number_current_tool_from_list_tool_name $i
        break
     }
}

if {!($local_var_check_tool_name_in_list_tool_name)} {
    lappend coolant_list_tool_name "$mom_tool_name"
    lappend coolant_list_coolant_mode "$coolant_mode"
    set coolant_number_current_tool_from_list_tool_name [expr [llength $coolant_list_tool_name]-1]
}

set coolant_mode "[lindex $coolant_list_coolant_mode $coolant_number_current_tool_from_list_tool_name]"
COOLANT_PARAMETERS $coolant_mode

}


#=============================================================
proc PB_CMD_COOLANT_INIT_OPER_END { } {
#=============================================================
global coolant_mode prev_coolant_mode
global coolant_command_on coolant_command_off

set prev_coolant_mode $coolant_mode

set coolant_mode "ON"
COOLANT_PARAMETERS "$coolant_mode"

}


#=============================================================
proc PB_CMD_COOLANT_OFF { } {
#=============================================================
global coolant_command_off
global coolant_status_mode
global coolant_mode prev_coolant_mode
global first_move_status

#PROC_COOLANT_VARS_INFO

set out_collant_off_command 1

if {$coolant_mode != $prev_coolant_mode && $first_move_status == 1} {
    COOLANT_PARAMETERS "$prev_coolant_mode"
} else {
    COOLANT_PARAMETERS "$coolant_mode"
}

if {$coolant_status_mode == 0} {return}

if {$out_collant_off_command == 1} {
    MOM_output_literal "$coolant_command_off"
    set coolant_status_mode 0
}

}


#=============================================================
proc PB_CMD_COOLANT_ON { } {
#=============================================================
return
global coolant_off_all_operation

if {$coolant_off_all_operation == 1} {return}

global coolant_command_on
global coolant_status_mode
global coolant_mode prev_coolant_mode
global first_oper_status

global probing_operation
if {$probing_operation == "YES"} {return}

#PROC_COOLANT_VARS_INFO

set out_collant_on_command 1
set out_collant_off_command 0

if {($coolant_mode != $prev_coolant_mode)} {
    set out_collant_off_command 1
}

if {$coolant_mode == "OFF"} {
    set out_collant_on_command 0
}

if {$out_collant_off_command == 1} {
    PB_CMD_COOLANT_OFF
}

if {$coolant_status_mode == 1} {return}

if {$out_collant_on_command == 1} {
    COOLANT_PARAMETERS "$coolant_mode"
    MOM_output_literal "$coolant_command_on"
    set coolant_status_mode 1
}


}


#=============================================================
proc PB_CMD_CORRECTOR_CHECK { } {
#=============================================================
###< Проверка номера корректора на стойках FANUC >###
###< Для каждого инструмента корректор должен иметь различный номер >###

global mom_tool_adjust_register mom_tool_number
global mom_cutcom_adjust_register
global activate_list mom_warning_info oper
global mom_current_oper_is_last_oper_in_program
global list_tool_number list_tool_corr_lenght list_tool_corr_cutcom list_oper_name

if {![info exists mom_tool_adjust_register]} {set mom_tool_adjust_register 0}
if {![info exists mom_cutcom_adjust_register]} {set mom_cutcom_adjust_register 0}

if {![info exists activate_list]} {
    set list_oper_name [list]
    set list_tool_number [list]
    set list_tool_corr_lenght [list]
    set list_tool_corr_cutcom [list]
}

if {[info exists activate_list]} {
    for {set i 0} { $i < [llength $list_tool_number]} {incr i} {
        if {[lindex $list_tool_number $i] != $mom_tool_number} {
            if {[lindex $list_tool_corr_lenght $i] == $mom_tool_adjust_register && $mom_tool_adjust_register != 0} {
                set mom_warning_info "В операциях \"$oper\" и [lindex $list_oper_name $i] -- [lindex $list_tool_corr_lenght $i] используется два разных инструмента с одним номером корректора на длину!!!"
                append mom_warning_info "\nТребуется изменить номер корректора на длину в одном из инструментов."
                append mom_warning_info "\nНа стойках FANUC принято, что номер корректора должен совпадать с номером инструмента."
                MOM_output_to_listing_device $mom_warning_info
                MOM_abort "\"$oper\" - ERROR!!!"
            }
            if {[lindex $list_tool_corr_cutcom $i] == $mom_cutcom_adjust_register && $mom_cutcom_adjust_register != 0} {
                set mom_warning_info "В операциях \"$oper\" и [lindex $list_oper_name $i] используется два разных инструмента с одним номером корректора на радиус!!!"
                append mom_warning_info "\nТребуется изменить номер корректора на радиус в одном из инструментов."
                append mom_warning_info "\nНа стойках FANUC принято, что номер корректора должен совпадать с номером инструмента."
                MOM_output_to_listing_device $mom_warning_info
                MOM_abort "\"$oper\" - ERROR!!!"
            }
        }
    }
}

lappend list_oper_name $oper
lappend list_tool_number $mom_tool_number
lappend list_tool_corr_lenght $mom_tool_adjust_register
lappend list_tool_corr_cutcom $mom_cutcom_adjust_register

set activate_list 1

}


#=============================================================
proc PB_CMD_CUT3D_PROC { } {
#=============================================================


proc 3D_cut_calculate { } {

    global 3D_corON
    if {$3D_corON!=1} {
        return
    }

    3D_cut_toolParametr

    global mom_cutcom_mode mom_cutcom_status
    global mom_mcs_goto mom_prev_mcs_goto
    global mom_contact_point mom_contact_normal
    global mom_tool_axis
    global mom_contact_status
    global mcs_contact_normal mcs_contact_point
    global mom_cutter_data_output_indicator
    global mom_5axis_obr
    global mom_tool_lower_corner_radius
    global mom_tool_type
    global mom_operation_type
    global mcs_floor_normal_vector_3D
    global mom_floor_normal_vector_3D
    global axis_comp
    global mom_drive_method
    global mom_operation_name
    global RAD2DEG
    global mom_tool_taper_angle
    global mom_out_angle_pos

    global paralelnie_vectora CUT3D_output mom_motion_type
    global mom_tool_corner1_radius mom_tool_diameter
    global mom_nxt_motion_type
    global x_new y_new z_new

    global ort_cross_v2

    global 3D_comp_s_rad_z

    set CUT3D_output 0

    if {$mom_5axis_obr == 0} {
        return
    }

    if {$mom_cutcom_status != "UNDEFINED" && $mom_cutcom_status != "OFF"} {
        if {$mom_cutter_data_output_indicator == 2} {
            if {![info exists mom_contact_status] || $mom_contact_status == "OFF"} {
                set CUT3D_output 0
                MOM_force once G_motion X Y Z
                return
            }
            if {$mom_contact_status == "ON"} {
                set CUT3D_output 1
                MCS_VECTOR mom_contact_point mcs_contact_point
                VMOV 3 mom_mcs_goto end_point_traectorii
                VEC3_sub end_point_traectorii mcs_contact_point vec_tcp_cp
                set len_vec_tcp_cp [VEC3_mag vec_tcp_cp]
                VEC3_cross mom_tool_axis vec_tcp_cp vec_1
                VEC3_cross mom_tool_axis vec_1 vec_2
                set len_vec_2 [VEC3_mag vec_2]

                set paralelnie_vectora 0

                if {[catch {;#hunter the bug if len_vec_2 = 0
                    set ort_vec_2(0) [expr $vec_2(0)/$len_vec_2]
                    set ort_vec_2(1) [expr $vec_2(1)/$len_vec_2]
                    set ort_vec_2(2) [expr $vec_2(2)/$len_vec_2]
                }]} {
                    set paralelnie_vectora 1
                }


                MCS_VECTOR mom_contact_normal mcs_contact_normal

                RotCordGotoInPos z mom_out_angle_pos(1) mcs_contact_normal mcs_contact_normal_rot5
                RotCordGotoInPos x mom_out_angle_pos(0) mcs_contact_normal_rot5 mcs_contact_normal_rot4


                set _wearX "\#605*\[[U_F 4 $mcs_contact_normal_rot4(0)]\]"
                set _wearY "\#605*\[[U_F 4 $mcs_contact_normal_rot4(1)]\]"
                set _wearZ "\#605*\[[U_F 4 $mcs_contact_normal_rot4(2)]\]"

                set dot_tool_axis_normal_vector [VEC3_dot mom_tool_axis mcs_contact_normal]
                if {![string match "Variable-axis *" $mom_operation_type] && ![string match "Sequential Mill *" $mom_operation_type] && ![string match "Generic Motion" $mom_operation_type]} {
                    if {[EQ_is_gt $dot_tool_axis_normal_vector 0.998]} {    ;#~3.5 grad
                        set paralelnie_vectora 1
                        MOM_force once G_motion X Y Z
                        #return
                    }
                }

                RotCordGotoInPos z mom_out_angle_pos(1) mom_mcs_goto mcs_goto_rot5
                RotCordGotoInPos x mom_out_angle_pos(0) mcs_goto_rot5 mcs_goto_rot4


                if {$paralelnie_vectora == 1} {
                    set x_new "[U_F 3 $mcs_goto_rot4(0)]+$_wearX"
                    set y_new "[U_F 3 $mcs_goto_rot4(1)]+$_wearY"
                    set z_new "[U_F 3 $mcs_goto_rot4(2)]+$_wearZ"
                    set paralelnie_vectora 0
                    return
                }

                if {$axis_comp == 0 && $3D_comp_s_rad_z == 0} {

                    set cord_before_rot(0) [expr $mom_mcs_goto(0)+$mom_tool_diameter/2*$ort_vec_2(0)]
                    set cord_before_rot(1) [expr $mom_mcs_goto(1)+$mom_tool_diameter/2*$ort_vec_2(1)]
                    set cord_before_rot(2) [expr $mom_mcs_goto(2)+$mom_tool_diameter/2*$ort_vec_2(2)]


                    RotCordGotoInPos z mom_out_angle_pos(1) cord_before_rot cord_rot5
                    RotCordGotoInPos x mom_out_angle_pos(0) cord_rot5 cord_rot4

                    RotCordGotoInPos z mom_out_angle_pos(1) ort_vec_2 vec_rot5
                    RotCordGotoInPos x mom_out_angle_pos(0) vec_rot5 vec_rot4

                    set x_new "[U_F 3 $cord_rot4(0)]-\#606*\[[U_F 4 $vec_rot4(0)]\]+$_wearX"
                    set y_new "[U_F 3 $cord_rot4(1)]-\#606*\[[U_F 4 $vec_rot4(1)]\]+$_wearY"
                    set z_new "[U_F 3 $cord_rot4(2)]-\#606*\[[U_F 4 $vec_rot4(2)]\]+$_wearZ"

                }
                if {$axis_comp == 1 && $3D_comp_s_rad_z == 0} {
                    if {[info exists mom_drive_method] && $mom_drive_method == 120} {
                    } else {
                        Warning_vector_normali
                    }
                    set _cos_ugla [expr [VEC3_dot mom_floor_normal_vector_3D mom_tool_axis]]
                    set _ugol [expr acos($_cos_ugla)]
                    set _tan_ugla [expr tan($_ugol)]
                    set _len_move [expr 2*$_tan_ugla]

                    if {$mom_tool_taper_angle != 0} {

                        set _tool_angle [expr $mom_tool_taper_angle]
                        VEC3_cross ort_vec_2 mom_floor_normal_vector_3D taper_vec_dir
                        VEC3_cross taper_vec_dir mom_floor_normal_vector_3D taper_vec_dir1
                        set len_taper_vec_dir1 [VEC3_mag taper_vec_dir1]

                        set ort_taper_vec_dir(0) [expr $taper_vec_dir1(0)/$len_taper_vec_dir1]
                        set ort_taper_vec_dir(1) [expr $taper_vec_dir1(1)/$len_taper_vec_dir1]
                        set ort_taper_vec_dir(2) [expr $taper_vec_dir1(2)/$len_taper_vec_dir1]

                        set taper_comp_x [expr $_len_move*sin($_tool_angle)/cos($_ugol-$_tool_angle)*$ort_taper_vec_dir(0)]
                        set taper_comp_y [expr $_len_move*sin($_tool_angle)/cos($_ugol-$_tool_angle)*$ort_taper_vec_dir(1)]
                        set taper_comp_z [expr $_len_move*sin($_tool_angle)/cos($_ugol-$_tool_angle)*$ort_taper_vec_dir(2)]

                    } else {
                        set taper_comp_x 0
                        set taper_comp_y 0
                        set taper_comp_z 0
                    }

                    set _comp_x [expr $_len_move*$mom_tool_axis(0)]
                    set _comp_y [expr $_len_move*$mom_tool_axis(1)]
                    set _comp_z [expr $_len_move*$mom_tool_axis(2)]

                    set cord_before_rot(0) [expr $mom_mcs_goto(0)+(($ort_vec_2(0)+$taper_comp_x-$_comp_x)*$mom_tool_diameter/2)]
                    set cord_before_rot(1) [expr $mom_mcs_goto(1)+(($ort_vec_2(1)+$taper_comp_y-$_comp_y)*$mom_tool_diameter/2)]
                    set cord_before_rot(2) [expr $mom_mcs_goto(2)+(($ort_vec_2(2)+$taper_comp_z-$_comp_z)*$mom_tool_diameter/2)]

                    RotCordGotoInPos z mom_out_angle_pos(1) cord_before_rot cord_rot5
                    RotCordGotoInPos x mom_out_angle_pos(0) cord_rot5 cord_rot4

                    set vec_before_rot(0) [expr $ort_vec_2(0)+$taper_comp_x-$_comp_x]
                    set vec_before_rot(1) [expr $ort_vec_2(1)+$taper_comp_y-$_comp_y]
                    set vec_before_rot(2) [expr $ort_vec_2(2)+$taper_comp_z-$_comp_z]

                    RotCordGotoInPos z mom_out_angle_pos(1) vec_before_rot vec_rot5
                    RotCordGotoInPos x mom_out_angle_pos(0) vec_rot5 vec_rot4

                    set x_new "[U_F 3 $cord_rot4(0)]-\#606*\[[U_F 4 $vec_rot4(0)]\]+$_wearX"
                    set y_new "[U_F 3 $cord_rot4(1)]-\#606*\[[U_F 4 $vec_rot4(1)]\]+$_wearY"
                    set z_new "[U_F 3 $cord_rot4(2)]-\#606*\[[U_F 4 $vec_rot4(2)]\]+$_wearZ"


                }


                if {$axis_comp == 0 && $3D_comp_s_rad_z == 1} {
                    if {[info exists mom_drive_method] && $mom_drive_method == 120} {
                        MOM_output_to_listing_device "В операции \"$mom_operation_name\" установлено событие \"Компенсация износа радиуса вершины зуба\".
                        \nДля данного типа обработки, использование этого функционала недопустимо."
                        MOM_abort !!!
                    }

                    if {![string compare "Milling Tool-Barrel" $mom_tool_type]} {
                        set RZ $mom_tool_lower_corner_radius
                    } else {
                        set RZ $mom_tool_corner1_radius
                    }

                    set _cos_angle $dot_tool_axis_normal_vector
                    set _angle_rad [expr acos($_cos_angle)]

                    if {[expr abs(acos($dot_tool_axis_normal_vector)*$RAD2DEG)] >= 45} {
                        set _angle [expr (90-$_angle_rad*$RAD2DEG)/$RAD2DEG]
                        set _delta_r [expr tan($_angle)*tan($_angle/2)]

                        set _comp_x "[U_F 4 [expr (1-sin($_angle))*$mom_tool_axis(0)-$_delta_r*cos($_angle)*$ort_vec_2(0)]]"
                        set _comp_y "[U_F 4 [expr (1-sin($_angle))*$mom_tool_axis(1)-$_delta_r*cos($_angle)*$ort_vec_2(1)]]"
                        set _comp_z "[U_F 4 [expr (1-sin($_angle))*$mom_tool_axis(2)-$_delta_r*cos($_angle)*$ort_vec_2(2)]]"

                    } elseif {[expr abs(acos($dot_tool_axis_normal_vector)*$RAD2DEG)] < 45} {
                        set _angle [expr ($_angle_rad*$RAD2DEG)/$RAD2DEG]
                        set _delta_r [expr tan($_angle)*tan($_angle/2)]

                        set _comp_x "[U_F 4 [expr $_delta_r*cos($_angle)*$mom_tool_axis(0)-(1-sin($_angle))*$ort_vec_2(0)]]"
                        set _comp_y "[U_F 4 [expr $_delta_r*cos($_angle)*$mom_tool_axis(1)-(1-sin($_angle))*$ort_vec_2(1)]]"
                        set _comp_z "[U_F 4 [expr $_delta_r*cos($_angle)*$mom_tool_axis(2)-(1-sin($_angle))*$ort_vec_2(2)]]"

                    }


                    set cord_before_rot(0) [expr $mom_mcs_goto(0)+$mom_tool_diameter/2*$ort_vec_2(0)+$RZ*$_comp_x]
                    set cord_before_rot(1) [expr $mom_mcs_goto(1)+$mom_tool_diameter/2*$ort_vec_2(1)+$RZ*$_comp_y]
                    set cord_before_rot(2) [expr $mom_mcs_goto(2)+$mom_tool_diameter/2*$ort_vec_2(2)+$RZ*$_comp_z]

                    RotCordGotoInPos z mom_out_angle_pos(1) cord_before_rot cord_rot5
                    RotCordGotoInPos x mom_out_angle_pos(0) cord_rot5 cord_rot4

                    RotCordGotoInPos z mom_out_angle_pos(1) ort_vec_2 vec_rot5
                    RotCordGotoInPos x mom_out_angle_pos(0) vec_rot5 vec_rot4

                    set vec_comp(0) $_comp_x
                    set vec_comp(1) $_comp_y
                    set vec_comp(2) $_comp_z

                    RotCordGotoInPos z mom_out_angle_pos(1) vec_comp vec_comp_rot5
                    RotCordGotoInPos x mom_out_angle_pos(0) vec_comp_rot5 vec_comp_rot4


                    set x_new "[U_F 3 $cord_rot4(0)]-\#606*\[[U_F 4 $vec_rot4(0)]\]-\#607*\[[U_F 4 $vec_comp_rot4(0)]\]+$_wearX"
                    set y_new "[U_F 3 $cord_rot4(1)]-\#606*\[[U_F 4 $vec_rot4(1)]\]-\#607*\[[U_F 4 $vec_comp_rot4(1)]\]+$_wearY"
                    set z_new "[U_F 3 $cord_rot4(2)]-\#606*\[[U_F 4 $vec_rot4(2)]\]-\#607*\[[U_F 4 $vec_comp_rot4(2)]\]+$_wearZ"


                }
                if {$axis_comp == 1 && $3D_comp_s_rad_z == 1} {
                    if {[info exists mom_drive_method] && $mom_drive_method == 120} {
                    } else {
                        Warning_vector_normali
                    }

                    if {$mom_tool_taper_angle != 0} {
                        Warning_angle_tool
                    }

                    set RZ $mom_tool_corner1_radius
                    set dot_tool_axis_normal_vector [expr [VEC3_dot mom_floor_normal_vector_3D mom_tool_axis]]
                    set _cos_angle $dot_tool_axis_normal_vector
                    set _angle_rad [expr acos($_cos_angle)]

                    set _cos_ugla [expr [VEC3_dot mom_floor_normal_vector_3D mom_tool_axis]]
                    set _ugol [expr acos($_cos_ugla)]
                    set _tan_ugla [expr tan($_ugol)]
                    set _len_move [expr 2*$_tan_ugla]

                    set _comp_x [expr $_len_move*$mom_tool_axis(0)]
                    set _comp_y [expr $_len_move*$mom_tool_axis(1)]
                    set _comp_z [expr $_len_move*$mom_tool_axis(2)]


                    if {[expr abs(acos($dot_tool_axis_normal_vector)*$RAD2DEG)] >= 45} {

                        set _angle [expr (90-$_angle_rad*$RAD2DEG)/$RAD2DEG]
                        set _B [expr atan((sin($_angle)*tan($_angle/2))/(1-sin($_angle)))]
                        set _A [expr 90/$RAD2DEG-$_angle-$_B]

                        set _comp_tz_x "[U_F 4 [expr sin(45/$RAD2DEG-$_angle)*pow(2,0.5)*cos($_A)/(sin($_A)*sin($_angle))*$mom_tool_axis(0)]]"
                        set _comp_tz_y "[U_F 4 [expr sin(45/$RAD2DEG-$_angle)*pow(2,0.5)*cos($_A)/(sin($_A)*sin($_angle))*$mom_tool_axis(1)]]"
                        set _comp_tz_z "[U_F 4 [expr sin(45/$RAD2DEG-$_angle)*pow(2,0.5)*cos($_A)/(sin($_A)*sin($_angle))*$mom_tool_axis(2)]]"

                    } elseif {[expr abs(acos($dot_tool_axis_normal_vector)*$RAD2DEG)] < 45} {
                        set _angle [expr $_angle_rad]

                        set _B [expr atan((sin($_angle)*tan($_angle/2))/(1-sin($_angle)))]
                        set _A [expr 90/$RAD2DEG-$_angle-$_B]

                        set _comp_tz_x "[U_F 4 [expr sin(45/$RAD2DEG-$_angle)*pow(2,0.5)*cos($_A)/(sin($_A)*cos($_angle))*$mom_tool_axis(0)]]"
                        set _comp_tz_y "[U_F 4 [expr sin(45/$RAD2DEG-$_angle)*pow(2,0.5)*cos($_A)/(sin($_A)*cos($_angle))*$mom_tool_axis(1)]]"
                        set _comp_tz_z "[U_F 4 [expr sin(45/$RAD2DEG-$_angle)*pow(2,0.5)*cos($_A)/(sin($_A)*cos($_angle))*$mom_tool_axis(2)]]"
                    }

                    set cord_before_rot(0) [expr $mom_mcs_goto(0)+(($ort_vec_2(0)-$_comp_x)*$mom_tool_diameter/2)+$RZ*$_comp_x]
                    set cord_before_rot(1) [expr $mom_mcs_goto(1)+(($ort_vec_2(1)-$_comp_y)*$mom_tool_diameter/2)+$RZ*$_comp_y]
                    set cord_before_rot(2) [expr $mom_mcs_goto(2)+(($ort_vec_2(2)-$_comp_z)*$mom_tool_diameter/2)+$RZ*$_comp_z]

                    RotCordGotoInPos z mom_out_angle_pos(1) cord_before_rot cord_rot5
                    RotCordGotoInPos x mom_out_angle_pos(0) cord_rot5 cord_rot4

                    set vec_before_rot(0) [expr $ort_vec_2(0)-$_comp_x]
                    set vec_before_rot(1) [expr $ort_vec_2(1)-$_comp_y]
                    set vec_before_rot(2) [expr $ort_vec_2(2)-$_comp_z]

                    RotCordGotoInPos z mom_out_angle_pos(1) vec_before_rot vec_rot5
                    RotCordGotoInPos x mom_out_angle_pos(0) vec_rot5 vec_rot4

                    set vec_comp(0) $_comp_x
                    set vec_comp(1) $_comp_y
                    set vec_comp(2) $_comp_z

                    RotCordGotoInPos z mom_out_angle_pos(1) vec_comp vec_comp_rot5
                    RotCordGotoInPos x mom_out_angle_pos(0) vec_comp_rot5 vec_comp_rot4

                    set x_new "[U_F 3 $cord_rot4(0)]-\#606*\[[U_F 4 $vec_rot4(0)]\]-\#607*\[[U_F 4 $vec_comp_rot4(0)]\]+$_wearX"
                    set y_new "[U_F 3 $cord_rot4(1)]-\#606*\[[U_F 4 $vec_rot4(1)]\]-\#607*\[[U_F 4 $vec_comp_rot4(1)]\]+$_wearY"
                    set z_new "[U_F 3 $cord_rot4(2)]-\#606*\[[U_F 4 $vec_rot4(2)]\]-\#607*\[[U_F 4 $vec_comp_rot4(2)]\]+$_wearZ"

                }
            }
        }

        if {$mom_cutter_data_output_indicator == 0} {
            if {$mom_nxt_motion_type != "CUT" && $mom_motion_type != "CUT"} {
                set CUT3D_output 0
                MOM_force once G_motion X Y Z
                return
            }
            if {$axis_comp == 1} {
                if {[info exists mom_drive_method] && $mom_drive_method == 120} {
                } else {
                    Warning_vector_normali
                }
            }

            set CUT3D_output 1
            VMOV 3 mom_mcs_goto end_point
            VMOV 3 mom_prev_mcs_goto start_point
            VEC3_sub end_point start_point vec_move
            set len_vec_move [VEC3_mag vec_move]
            set ort_vec_move(0) [expr $vec_move(0)/$len_vec_move]
            set ort_vec_move(1) [expr $vec_move(1)/$len_vec_move]
            set ort_vec_move(2) [expr $vec_move(2)/$len_vec_move]

            if {$mom_cutcom_mode=="LEFT" || $mom_cutcom_mode=="ON"} {
                VEC3_cross ort_vec_move mom_tool_axis vec_dir
            }
            if {$mom_cutcom_mode=="RIGHT"} {
                VEC3_cross mom_tool_axis ort_vec_move vec_dir

            }


            set len_vec_dir [VEC3_mag vec_dir]

            if {$len_vec_dir == 0} {
                set paralelnie_vectora 1
                MOM_force once G_motion X Y Z
                return
            }
            set paralelnie_vectora 0

            set ort_vec_dir(0) [expr $vec_dir(0)/$len_vec_dir]
            set ort_vec_dir(1) [expr $vec_dir(1)/$len_vec_dir]
            set ort_vec_dir(2) [expr $vec_dir(2)/$len_vec_dir]

            if {$axis_comp == 1 && $3D_comp_s_rad_z == 0} {

                set _cos_ugla [expr [VEC3_dot mom_floor_normal_vector_3D mom_tool_axis]]
                set _ugol [expr acos($_cos_ugla)]
                set _tan_ugla [expr tan($_ugol)]

                set _len_move [expr 2*$_tan_ugla]

                set _comp_x [expr $_len_move*$mom_tool_axis(0)]
                set _comp_y [expr $_len_move*$mom_tool_axis(1)]
                set _comp_z [expr $_len_move*$mom_tool_axis(2)]

                if {$mom_tool_taper_angle != 0} {

                    set _tool_angle [expr $mom_tool_taper_angle]
                    VEC3_cross ort_vec_dir mom_floor_normal_vector_3D taper_vec_dir
                    VEC3_cross taper_vec_dir mom_floor_normal_vector_3D taper_vec_dir1
                    set len_taper_vec_dir1 [VEC3_mag taper_vec_dir1]

                    set ort_taper_vec_dir(0) [expr $taper_vec_dir1(0)/$len_taper_vec_dir1]
                    set ort_taper_vec_dir(1) [expr $taper_vec_dir1(1)/$len_taper_vec_dir1]
                    set ort_taper_vec_dir(2) [expr $taper_vec_dir1(2)/$len_taper_vec_dir1]

                    set taper_comp_x [expr $_len_move*sin($_tool_angle)/cos($_ugol-$_tool_angle)*$ort_taper_vec_dir(0)]
                    set taper_comp_y [expr $_len_move*sin($_tool_angle)/cos($_ugol-$_tool_angle)*$ort_taper_vec_dir(1)]
                    set taper_comp_z [expr $_len_move*sin($_tool_angle)/cos($_ugol-$_tool_angle)*$ort_taper_vec_dir(2)]

                } else {
                    set taper_comp_x 0
                    set taper_comp_y 0
                    set taper_comp_z 0
                }

                set cord_before_rot(0) [expr $mom_mcs_goto(0)+(($ort_vec_dir(0)+$taper_comp_x-$_comp_x)*$mom_tool_diameter/2)]
                set cord_before_rot(1) [expr $mom_mcs_goto(1)+(($ort_vec_dir(1)+$taper_comp_y-$_comp_y)*$mom_tool_diameter/2)]
                set cord_before_rot(2) [expr $mom_mcs_goto(2)+(($ort_vec_dir(2)+$taper_comp_z-$_comp_z)*$mom_tool_diameter/2)]

                RotCordGotoInPos z mom_out_angle_pos(1) cord_before_rot cord_rot5
                RotCordGotoInPos x mom_out_angle_pos(0) cord_rot5 cord_rot4

                set vec_before_rot(0) [expr $ort_vec_dir(0)+$taper_comp_x-$_comp_x]
                set vec_before_rot(1) [expr $ort_vec_dir(1)+$taper_comp_y-$_comp_y]
                set vec_before_rot(2) [expr $ort_vec_dir(2)+$taper_comp_z-$_comp_z]

                RotCordGotoInPos z mom_out_angle_pos(1) vec_before_rot vec_rot5
                RotCordGotoInPos x mom_out_angle_pos(0) vec_rot5 vec_rot4

                set x_new "[U_F 3 $cord_rot4(0)]-\#606*\[[U_F 4 $vec_rot4(0)]\]"
                set y_new "[U_F 3 $cord_rot4(1)]-\#606*\[[U_F 4 $vec_rot4(1)]\]"
                set z_new "[U_F 3 $cord_rot4(2)]-\#606*\[[U_F 4 $vec_rot4(2)]\]"

            }

            if {$axis_comp == 1 && $3D_comp_s_rad_z == 1} {
                set _cos_ugla [expr [VEC3_dot mom_floor_normal_vector_3D mom_tool_axis]]
                set _ugol [expr acos($_cos_ugla)]
                set _tan_ugla [expr tan($_ugol)]

                set _len_move [expr 2*$_tan_ugla]

                set _comp_x [expr $_len_move*$mom_tool_axis(0)]
                set _comp_y [expr $_len_move*$mom_tool_axis(1)]
                set _comp_z [expr $_len_move*$mom_tool_axis(2)]

                set RZ $mom_tool_corner1_radius
                set dot_tool_axis_normal_vector [expr [VEC3_dot mom_floor_normal_vector_3D mom_tool_axis]]
                set _cos_angle $dot_tool_axis_normal_vector
                set _angle_rad [expr acos($_cos_angle)]


                if {[expr abs(acos($dot_tool_axis_normal_vector)*$RAD2DEG)] >= 45} {

                    set _angle [expr (90-$_angle_rad*$RAD2DEG)/$RAD2DEG]
                    set _B [expr atan((sin($_angle)*tan($_angle/2))/(1-sin($_angle)))]
                    set _A [expr 90/$RAD2DEG-$_angle-$_B]

                    set _comp_tz_x "[U_F 4 [expr sin(45/$RAD2DEG-$_angle)*pow(2,0.5)*cos($_A)/(sin($_A)*sin($_angle))*$mom_tool_axis(0)]]"
                    set _comp_tz_y "[U_F 4 [expr sin(45/$RAD2DEG-$_angle)*pow(2,0.5)*cos($_A)/(sin($_A)*sin($_angle))*$mom_tool_axis(1)]]"
                    set _comp_tz_z "[U_F 4 [expr sin(45/$RAD2DEG-$_angle)*pow(2,0.5)*cos($_A)/(sin($_A)*sin($_angle))*$mom_tool_axis(2)]]"

                } elseif {[expr abs(acos($dot_tool_axis_normal_vector)*$RAD2DEG)] < 45} {
                    set _angle [expr $_angle_rad]

                    set _B [expr atan((sin($_angle)*tan($_angle/2))/(1-sin($_angle)))]
                    set _A [expr 90/$RAD2DEG-$_angle-$_B]

                    set _comp_tz_x "[U_F 4 [expr sin(45/$RAD2DEG-$_angle)*pow(2,0.5)*cos($_A)/(sin($_A)*cos($_angle))*$mom_tool_axis(0)]]"
                    set _comp_tz_y "[U_F 4 [expr sin(45/$RAD2DEG-$_angle)*pow(2,0.5)*cos($_A)/(sin($_A)*cos($_angle))*$mom_tool_axis(1)]]"
                    set _comp_tz_z "[U_F 4 [expr sin(45/$RAD2DEG-$_angle)*pow(2,0.5)*cos($_A)/(sin($_A)*cos($_angle))*$mom_tool_axis(2)]]"
                }

                if {$mom_tool_taper_angle != 0} {
                    Warning_angle_tool
                }

                set cord_before_rot(0) [expr $mom_mcs_goto(0)+(($ort_vec_dir(0)-$_comp_x)*$mom_tool_diameter/2)+$RZ*$_comp_tz_x]
                set cord_before_rot(1) [expr $mom_mcs_goto(1)+(($ort_vec_dir(1)-$_comp_y)*$mom_tool_diameter/2)+$RZ*$_comp_tz_y]
                set cord_before_rot(2) [expr $mom_mcs_goto(2)+(($ort_vec_dir(2)-$_comp_z)*$mom_tool_diameter/2)+$RZ*$_comp_tz_z]

                RotCordGotoInPos z mom_out_angle_pos(1) cord_before_rot cord_rot5
                RotCordGotoInPos x mom_out_angle_pos(0) cord_rot5 cord_rot4

                set vec_before_rot(0) [expr $ort_vec_dir(0)-$_comp_x]
                set vec_before_rot(1) [expr $ort_vec_dir(1)-$_comp_y]
                set vec_before_rot(2) [expr $ort_vec_dir(2)-$_comp_z]

                RotCordGotoInPos z mom_out_angle_pos(1) vec_before_rot vec_rot5
                RotCordGotoInPos x mom_out_angle_pos(0) vec_rot5 vec_rot4

                set vec_comp(0) $_comp_tz_x
                set vec_comp(1) $_comp_tz_y
                set vec_comp(2) $_comp_tz_z

                RotCordGotoInPos z mom_out_angle_pos(1) vec_comp vec_comp_rot5
                RotCordGotoInPos x mom_out_angle_pos(0) vec_comp_rot5 vec_comp_rot4

                set x_new "[U_F 3 $cord_rot4(0)]-\#606*\[[U_F 4 $vec_rot4(0)])-\#607*\[[U_F 4 $vec_comp_rot4(0)]\]"
                set y_new "[U_F 3 $cord_rot4(1)]-\#606*\[[U_F 4 $vec_rot4(1)])-\#607*\[[U_F 4 $vec_comp_rot4(1)]\]"
                set z_new "[U_F 3 $cord_rot4(2)]-\#606*\[[U_F 4 $vec_rot4(2)])-\#607*\[[U_F 4 $vec_comp_rot4(2)]\]"

            }

            if {$axis_comp == 0 && $3D_comp_s_rad_z == 0} {


                set cord_before_rot(0) [expr $mom_mcs_goto(0)+($ort_vec_dir(0)*$mom_tool_diameter/2)]
                set cord_before_rot(1) [expr $mom_mcs_goto(1)+($ort_vec_dir(1)*$mom_tool_diameter/2)]
                set cord_before_rot(2) [expr $mom_mcs_goto(2)+($ort_vec_dir(2)*$mom_tool_diameter/2)]

                RotCordGotoInPos z mom_out_angle_pos(1) cord_before_rot cord_rot5
                RotCordGotoInPos x mom_out_angle_pos(0) cord_rot5 cord_rot4

                RotCordGotoInPos z mom_out_angle_pos(1) ort_vec_dir vec_rot5
                RotCordGotoInPos x mom_out_angle_pos(0) vec_rot5 vec_rot4

                set x_new "[U_F 3 $cord_rot4(0)]-\#606*\[[U_F 4 $vec_rot4(0)]\]"
                set y_new "[U_F 3 $cord_rot4(1)]-\#606*\[[U_F 4 $vec_rot4(1)]\]"
                set z_new "[U_F 3 $cord_rot4(2)]-\#606*\[[U_F 4 $vec_rot4(2)]\]"

            }
            if {$axis_comp == 0 && $3D_comp_s_rad_z == 1} {
                MOM_output_to_listing_device "В операции \"$mom_operation_name\" установлено событие \"Компенсация на износ радиуса вершины зуба\".
                \nДанна функция не работает без события \"Вектор нормали пола\"."
                MOM_abort !!!
            }
        }
    }
}

proc Warning_vector_normali { } {
    global mom_operation_name
    MOM_output_to_listing_device "В операции \"$mom_operation_name\" установлено событие \"Вектор нормали пола\".
    \nЭто событие используется при 3D коррекции для компенсационного перемещения инструмента
    \nпо оси. Данное событие может быть использовано только при выполнении обработки стенок
    \nинструментом расположенным вдоль обрабатываемой стенки. Это такие виды обработок как
    \n\"CONTOUR_PROFILE\" и \"SEQUENTIAL_MILL\"."
    MOM_abort !!!
}

proc Warning_angle_tool { } {
    global mom_operation_name
    MOM_output_to_listing_device "В операции \"$mom_operation_name\" установлено событие \"Компенсация износа радиуса вершины зуба\" и \"Вектор нормали пола\".
    \nНедопустимо использовать эту комбинацию функций с данным инструментом, недопустим угол конуса инструмента!
    \nОтключите \"Компенсация износа радиуса вершины зуба\"."
    MOM_abort !!!
}



#Выводит параметры инструмента для считывания значений с таблицы станка
proc 3D_cut_toolParametr { } {
    global mom_tool_corner1_radius
    global mom_tool_lower_corner_radius
    global mom_post_in_simulation
    global mom_tool_type
    global 3D_comp_s_rad_z
    global mom_CUT3D_TOOL_WEAR_defined
    global mom_CUT3D_TOOL_WEAR
    global mom_CUT3D_TOOL_R_WEAR_defined
    global mom_CUT3D_TOOL_R_WEAR
    global mom_operation_name
    global mom_tool_name
    global mom_cutcom_status
    global mom_cutter_data_output_indicator
    global mom_5axis_obr
    global CUT3D_TOOL_VAR
    global mom_tool_diameter
    global mom_tool_number

    if {$mom_5axis_obr == 0 || $CUT3D_TOOL_VAR == "YES"} {
        return
    }

    if {$mom_cutcom_status != "UNDEFINED"} {

        #100 Milling Tool-T Cutter - Т-образная фреза
        #110 Spherical Mill - сферическая фреза
        #111 Milling Tool-Barrel - фреза бочка
        #121 Milling Tool-5 Parameters - обычная концевая фреза
        #155 Milling Tool-5 Parameters - морковка без нижнего радиуса
        #156 Milling Tool-5 Parameters - морковка с нижним радиусом
        #157 Milling Tool-Ball Mill - морковка с полным радиусом

        if {![string compare "Milling Tool-T Cutter" $mom_tool_type] || ![string compare "Spherical Mill" $mom_tool_type] || ![string compare "Milling Tool-Barrel" $mom_tool_type] || ![string compare "Milling Tool-5 Parameters" $mom_tool_type] || ![string compare "Milling Tool-Ball Mill" $mom_tool_type]} {
        } else {
            MOM_output_to_listing_device "В операции \"$mom_operation_name\" включен вывод 3D коррекции.
            \n Данный тип инструмента \"$mom_tool_type\", имя $mom_tool_name не поддерживается для 3D коррекции.
            \n Поддерживаются следующие типы инструментов:
            \n#100 Milling Tool-T Cutter - Т-образная фреза
            \n#110 Spherical Mill - сферическая фреза
            \n#111 Milling Tool-Barrel - фреза бочка
            \n#121 Milling Tool-5 Parameters - обычная концевая фреза
            \n#155 Milling Tool-5 Parameters - морковка без нижнего радиуса
            \n#156 Milling Tool-5 Parameters - морковка с нижним радиусом
            \n#157 Milling Tool-Ball Mill - морковка с полным радиусом"
            MOM_abort !!!
        }

        if {$3D_comp_s_rad_z == 1} {
            if {![string compare "Milling Tool-Ball Mill" $mom_tool_type] || ![string compare "Spherical Mill" $mom_tool_type] || ![string compare "Milling Tool-T Cutter" $mom_tool_type]} {
                MOM_output_to_listing_device "В операции \"$mom_operation_name\" включен вывод 3D коррекции, и стоит износ радиуса скругления вершины зуба.
                \n На данный тип инструмента \"$mom_tool_type\", имя $mom_tool_name не допустимо ставить данный износ,
                \n т.к. на станке отсутствует возможность задания радиуса скругления вершины зуба."
                MOM_abort !!!
            }

            # RZ - Номинальный радиус при вершине зуба
            if {![string compare "Milling Tool-Barrel" $mom_tool_type]} {
                set RZ [User_format3 $mom_tool_lower_corner_radius]
            } else {
                set RZ [User_format3 $mom_tool_corner1_radius]
            }
            MOM_output_literal "\#607 = $RZ (NX RADIUS VERSHINI ZUBA)"
            if {[info exists mom_post_in_simulation] && $mom_post_in_simulation == "CSE"} {

                if {[info exist mom_CUT3D_TOOL_R_WEAR]} {
                    if {$mom_CUT3D_TOOL_R_WEAR_defined} {
                        MOM_output_literal "\#607 = \#607 + [string trimright [format "%.3f" $mom_CUT3D_TOOL_R_WEAR] "0"]"
                    }
                }
            }
        }
        # RF - Радиус фрезы
        MOM_output_literal "\#605=#[expr 12000+$mom_tool_number](IZNOS FREZI KAK PRIPUSK)"
        MOM_output_literal "\#606=#[expr 13000+$mom_tool_number](RADIUS FREZI)"
        MOM_output_literal "(\#606=[User_format3 [expr $mom_tool_diameter/2]] NX RADIUS FREZI)"
        # Для отработки в ISV

        if {[info exists mom_post_in_simulation] && $mom_post_in_simulation == "CSE"} {
            MOM_output_text "\#606=[User_format3 [expr $mom_tool_diameter/2]]"
            if {[info exist mom_CUT3D_TOOL_WEAR]} {
                if {$mom_CUT3D_TOOL_WEAR_defined} {
                    MOM_output_literal "\#606=\#606+[User_format3 $mom_CUT3D_TOOL_WEAR]"
                }
            }
        }
        MOM_disable_address G_cutcom
        set CUT3D_TOOL_VAR "YES"
    }
}

proc U_F {a b} {
    return [string trimright [format "%.${a}f" [expr $b]] "0"]
}

global 3D_comp_s_rad_z
set 3D_comp_s_rad_z 0

global paralelnie_vectora
set paralelnie_vectora 0

global CUT3D_output
set CUT3D_output 0

global regim_otladki_cut3d
set regim_otladki_cut3d 0

global mom_cutcom_status
set mom_cutcom_status "UNDEFINED"

global mom_cutter_data_output_indicator
if { [info exists mom_cutter_data_output_indicator]} {
} else {
    set mom_cutter_data_output_indicator 0
}

global x_new y_new z_new
set x_new 0
set y_new 0
set z_new 0

global x_prev_new y_prev_new z_prev_new
set x_prev_new 0
set y_prev_new 0
set z_prev_new 0

global axis_comp
set axis_comp 0

global mom_nxt_motion_type
set mom_nxt_motion_type "CUT"

global mom_contact_status
#set mom_contact_status "ON"

global mom_nxt_contact_status
set mom_nxt_contact_status "ON"

global CUT3D_TOOL_VAR
set CUT3D_TOOL_VAR "NO"

global 3D_corON
set 3D_corON 0




proc 3D_cut_initVarEndPath { } {
    global CUT3D_output
    set CUT3D_output 0
    global paralelnie_vectora
    set paralelnie_vectora 0
    global mom_cutcom_status
    set mom_cutcom_status "UNDEFINED"
    global mom_cutter_data_output_indicator
    set mom_cutter_data_output_indicator 0
    global axis_comp
    set axis_comp 0
    global 3D_comp_s_rad_z
    set 3D_comp_s_rad_z 0
    MOM_enable_address G_cutcom
    global CUT3D_TOOL_VAR
    set CUT3D_TOOL_VAR "NO"
    global mom_CUT3D_TOOL_R_WEAR_ON
    set mom_CUT3D_TOOL_R_WEAR_ON "FALSE"
    global mom_floor_normal_vector_3D
    if [info exist mom_floor_normal_vector_3D] {
        unset mom_floor_normal_vector_3D
    }
    global 3D_corON
    set 3D_corON 0

    global 3D_comp_s_rad_z axis_comp
    set 3D_comp_s_rad_z 0
    set axis_comp 0

    global mom_floor_normal_vector_3D_defined
    set mom_floor_normal_vector_3D_defined 0

    global mom_prefun
    set mom_prefun 0
}


proc Vivod_3d_cut { } {
    global paralelnie_vectora CUT3D_output
    global CYCLE72_BLOCK mom_cutter_data_output_indicator

    if {$CUT3D_output==1} {
        if {$paralelnie_vectora == "0"} {
            MOM_do_template linear_move_1
        } else {
            MOM_do_template linear_move
        }
    } else {
        MOM_do_template linear_move
    }
}



proc MOM_CS_FANUC_CUT3D_ACTIVATION { } {


    global mom_floor_normal_vector_3D
    global mom_floor_normal_vector_3D_defined
    global axis_comp
    global 3D_comp_s_rad_z
    global mom_CUT3D_TOOL_R_WEAR_ON
    global mom_cutcom_mode
    global mom_cutcom_status
    global 3D_corON

    set 3D_corON 1

    if {[info exist mom_floor_normal_vector_3D(0)] && [info exist mom_floor_normal_vector_3D(1)] && [info exist mom_floor_normal_vector_3D(2)]} {
        if {$mom_floor_normal_vector_3D_defined} {
            set axis_comp 1
        }
    }

    if {[info exist mom_CUT3D_TOOL_R_WEAR_ON]} {
        if {$mom_CUT3D_TOOL_R_WEAR_ON == "TRUE"} {
            set 3D_comp_s_rad_z 1
        }
    }

    if {[info exist mom_cutcom_mode]} {
        if {$mom_cutcom_mode != "OFF"} {
            set mom_cutcom_status ON
        }
    }
    global mom_prefun
    set mom_prefun "5"
    MOM_prefun
    PB_CMD_5_COORD_OBRABOTKA
}




























}


#=============================================================
proc PB_CMD_CUTCOM_OFF { } {
#=============================================================
MOM_disable_address D
}


#=============================================================
proc PB_CMD_CYCLE_PLANE_CHANGE { } {
#=============================================================
global cycle_plane_change
global mom_operation_type
global mom_motion_event

if {$mom_operation_type == "Drilling" && $cycle_plane_change == 1} {
    #MOM_do_template cycle_G80
    if {$mom_motion_event == "tap_move"} {
        MOM_force once S M_spindle
        #MOM_do_template spindle_rpm
    }
    PB_CMD_Coolant_on

    #MOM_do_template cycle_retract_Z

    set cycle_plane_change 0
}

}


#=============================================================
proc PB_CMD_CYCLE_TRANSLATOR { } {
#============================================================
PB_CMD_XXX_CYCLE_TRANSLATOR
}


#=============================================================
proc PB_CMD_CYCLE_UPLEVEL { } {
#============================================================
PB_CMD_XXX_CYCLE_UPLEVEL
}


#=============================================================
proc PB_CMD_C_axis_OFF_handler { } {
#=============================================================
global C_axis pervii_perexod
global oper mom_warning_info

if {$C_axis == "OFF"} {return}

if {$pervii_perexod == 0} {
    set mom_warning_info "В операции \"$oper\" недопустимо задавать событие отключения оси С!!!"
    append mom_warning_info "\nЗадавайте событие на общей папке."
    MOM_output_to_listing_device $mom_warning_info
    MOM_abort "В операции \"$oper\" недопустимо задавать событие отключения оси С!!! Задавайте событие на общей папке."
}

set C_axis "OFF"
}


#=============================================================
proc PB_CMD_ChangeVectorMCS { } {
#=============================================================
global mom_post_in_simulation mom_multi_channel_mode mom_postprocessing_mode process_type
global mom_out_angle_pos coord_ang_B
global mom_coordinate_system_purpose

if {!([info exists mom_postprocessing_mode] && $mom_postprocessing_mode==1) && ([info exists mom_multi_channel_mode] && $mom_multi_channel_mode==1)} {
     set process_type "1pre"
}

if {[info exists mom_post_in_simulation] && ($mom_post_in_simulation == "CSE" || ($mom_post_in_simulation == "SYN" && [info exists process_type] && $process_type == "1pre"))} {

    if {$mom_coordinate_system_purpose == 0 && [info exists coord_ang_A]} {
        set value_slide_B [format "%.3f" [expr $coord_ang_B*(-1)]]
        MOM_output_literal "(ISV ROT AXIS B=$value_slide_B)"
    }
}

}


#=============================================================
proc PB_CMD_Clamp_B { } {
#=============================================================
global mom_to_change_clamp_codes

if {$mom_to_change_clamp_codes == "FALSE"} {
    MOM_output_literal "M10"
} else {
    MOM_output_literal "M11"
}

}


#=============================================================
proc PB_CMD_Clamp_C { } {
#=============================================================
global mom_to_change_clamp_codes

if {$mom_to_change_clamp_codes == "FALSE"} {
    MOM_output_literal "M68"
} else {
    MOM_output_literal "M69"
}

}


#=============================================================
proc PB_CMD_Coolant_off { } {
#=============================================================
global current_coolant_mode
global mom_current_oper_is_last_oper_in_program
global mom_next_oper_has_tool_change
global mom_motion_type
global mom_nxt_motion_type

if {$mom_motion_type == "DEPARTURE" && $mom_nxt_motion_type == "none" && ($mom_current_oper_is_last_oper_in_program == "YES" || $mom_next_oper_has_tool_change == "YES")} {
    return
}

if {$current_coolant_mode != "OFF"} {
    MOM_output_literal "M9"
}
}


#=============================================================
proc PB_CMD_Coolant_off_event { } {
#=============================================================
global current_coolant_mode
set current_coolant_mode "OFF"

global mom_coolant_status
set mom_coolant_status "OFF"
}


#=============================================================
proc PB_CMD_Coolant_on { } {
#=============================================================
global current_coolant_mode
global mom_coolant_status

switch $current_coolant_mode {
    "OFF"   {return}
    "FLOOD" { set mom_coolant_status "FLOOD" }
    "MIST"  { set mom_coolant_status "MIST"  }
    "TAP"   { set mom_coolant_status "TAP"   }
    "THRU"  { set mom_coolant_status "THRU"  }
}

}


#=============================================================
proc PB_CMD_CycleDrillByMeasMemory { } {
#=============================================================
global drill_by_meas_activ
    global drill_by_meas_array
    global drill_by_meas_number
    global mom_probe_cycle_type
    global mom_tool_axis
    global num_meas mom_mcs_goto meas_num
    global zero_number mom_DRILL_BY_MEAS_status

    if {[info exist mom_DRILL_BY_MEAS_status] && $mom_DRILL_BY_MEAS_status== "ACTIVE"} {
        if {![info exist drill_by_meas_number($zero_number)]} {
            set drill_by_meas_number($zero_number) 0

        }

        incr drill_by_meas_number($zero_number)
        set drill_by_meas_array($zero_number,$drill_by_meas_number($zero_number),x)        $mom_mcs_goto(0)
        set drill_by_meas_array($zero_number,$drill_by_meas_number($zero_number),y)        $mom_mcs_goto(1)
        set drill_by_meas_array($zero_number,$drill_by_meas_number($zero_number),z)        $mom_mcs_goto(2)
        #set drill_by_meas_array($zero_number,$drill_by_meas_number($zero_number),z_param)  dif\[$num_meas\]
        set drill_by_meas_array($zero_number,$drill_by_meas_number($zero_number),z_param)  [expr 650 + ($meas_num-1)]
        set drill_by_meas_array($zero_number,$drill_by_meas_number($zero_number),vx)       $mom_tool_axis(0)
        set drill_by_meas_array($zero_number,$drill_by_meas_number($zero_number),vy)       $mom_tool_axis(1)
        set drill_by_meas_array($zero_number,$drill_by_meas_number($zero_number),vz)       $mom_tool_axis(2)
    }

}


#=============================================================
proc PB_CMD_CycleDrillByMeasOutEnd { } {
#=============================================================
global mom_DRILL_BY_MEAS_status
if {$mom_DRILL_BY_MEAS_status == 2} {
    MOM_output_literal "(Deactivation correction for length)"
    MOM_output_literal "\#11400=0"
    set mom_DRILL_BY_MEAS_status "ACTIVE"
}

}


#=============================================================
proc PB_CMD_CycleDrillByMeasOutStart { } {
#=============================================================
global mom_DRILL_BY_MEAS_status
global drill_by_meas_array
global drill_by_meas_number
global mom_tool_axis
global mom_mcs_goto
global zero_number
global adap_tool_number mom_tool_adjust_register

if {$mom_DRILL_BY_MEAS_status == "ACTIVE" && ([info exist drill_by_meas_number($zero_number)] && $drill_by_meas_number($zero_number) != 0)} {
    set R_min 9999999
    set k 0

    for {set n 1} {$n <= $drill_by_meas_number($zero_number)} {incr n} {

        set Vx_m  $drill_by_meas_array($zero_number,$n,vx)
        set Vy_m  $drill_by_meas_array($zero_number,$n,vy)
        set Vz_m  $drill_by_meas_array($zero_number,$n,vz)
        if {[EQ_is_equal $mom_tool_axis(0) $Vx_m] && [EQ_is_equal $mom_tool_axis(1) $Vy_m] && [EQ_is_equal $mom_tool_axis(2) $Vz_m]} {
            set X_m   $drill_by_meas_array($zero_number,$n,x)
            set Y_m   $drill_by_meas_array($zero_number,$n,y)
            set Z_m   $drill_by_meas_array($zero_number,$n,z)
            set X_    $mom_mcs_goto(0)
            set Y_    $mom_mcs_goto(1)
            set Z_    $mom_mcs_goto(2)
            set R_ [expr pow( pow(($X_ - $X_m),2) + pow(($Y_ - $Y_m),2) + pow(($Z_ - $Z_m),2) ,0.5) ]
            if {[EQ_is_lt $R_ $R_min]} {
                set R_min $R_
                set k $n
            }

            if {$k!=0} {
                set mom_DRILL_BY_MEAS_status 2

            }
        }
    }
    if {$mom_DRILL_BY_MEAS_status==2} {
        MOM_output_literal "(Activate correction for length, measurement № - $k)"
        MOM_output_literal "\#11400=\#[expr $adap_tool_number + 11000] + \#$drill_by_meas_array($zero_number,$k,z_param)"
        MOM_output_literal "H400"
        set mom_tool_adjust_register "400"
    }
}
}


#=============================================================
proc PB_CMD_Cycle_podhod_with_condition { } {
#=============================================================
global razvorot_in_operation
global mom_operation_type
global pos_G43_Z mom_cycle_rapid_to_pos
global EQ_is_lt oper
global nomer_cycla cycle_flag

if {$mom_operation_type == "Point to Point" && [EQ_is_lt $pos_G43_Z $mom_cycle_rapid_to_pos(2)] && $nomer_cycla==1 && $cycle_flag==0} {
    set mom_warning_info "В операции \"$oper\" необходимо задать начальную точку!!!"
    MOM_output_to_listing_device $mom_warning_info
    MOM_abort "В операции \"$oper\" необходимо задать начальную точку!!!"
}

set cycle_flag 1

if {$razvorot_in_operation == 1 && $mom_operation_type == "Point to Point"} {
    MOM_force once G_motion Z
    MOM_do_template cycle_rapid_Z_bez_G43_H
    set razvorot_in_operation 0
}

}


#=============================================================
proc PB_CMD_ENABLE_CYCLE_PARAMETERS { } {
#=============================================================
MOM_enable_address R
}


#=============================================================
proc PB_CMD_END_PROGRAMM { } {
#=============================================================
global mom_prev_out_angle_pos
global mom_out_angle_pos
global smena_nulya
global smena_instr
global Xmax Ymax Zmax Ymax Xcentr_table
global Xmin Ymin Zmin
global mom_table_position

set X_otvoda $Xcentr_table

if {[info exists mom_table_position]} {
    if {[string range $mom_table_position 0 0 ] == 1} {
        set X_otvoda $Xmin
    }
    if {[string range $mom_table_position 0 0 ] == 2} {
        set X_otvoda $Xmax
    }
    if {[string range $mom_table_position 0 0 ] == 3} {
        set X_otvoda $Xcentr_table
    }
}


MOM_output_literal "G69"
#MOM_output_literal "M129"
MOM_output_literal "G53 G90 G0 Z$Zmax"
MOM_output_literal "G53 G90 G0 X$Xmax"
MOM_output_literal "G53 G90 G0 Y$Ymin"
MOM_output_literal "G65 P0010 A0.0 B0.0"
#MOM_output_literal "M31"
#MOM_output_literal "G0 C0"
}


#=============================================================
proc PB_CMD_FEEDRATE_NUMBER { } {
#=============================================================
#
#  This command allows you to modify the feed rate number
#  after it has been calculated by the system.
#
#
#  Import this command as needed.  It will be executed automatically.
#
#
   global mom_feed_rate_number

   set mom_sys_frn_factor 1.0

   if { [info exists mom_feed_rate_number] } {
      return [expr $mom_feed_rate_number * $mom_sys_frn_factor]
   } else {
      return 0.0
   }
}


#=============================================================
proc PB_CMD_FEED_CONTROL { } {
#=============================================================
global mom_kin_max_fpm mom_warning_info oper feed
global mom_feed_cut_value

if {$feed == 0} {
    set mom_warning_info "В операции \"$oper\" не задана подача рабочего хода!!!"
    MOM_output_to_listing_device $mom_warning_info
    MOM_abort "Нулевое значение рабочей подачи!!!"
}

if {$mom_feed_cut_value > 10000} {
    set mom_warning_info "В операции \"$oper\" значение подачи рабочего хода превышает максимально допустимое значение для данного станка, равное 10000 мм/мин!!!"
    MOM_output_to_listing_device $mom_warning_info
    MOM_abort "Превышение допустимого значения подачи рабочего хода!!!"
}
}


#=============================================================
proc PB_CMD_FEED_DETECT { } {
#=============================================================

global mom_motion_type feed_var_number

if {$mom_motion_type == "ENGAGE"} {
    set feed_var_number 141.000000000000
    return
}

if {$mom_motion_type == "CUT"} {
    set feed_var_number 140.000000000000
    return
}

if {$mom_motion_type == "RETRACT"} {
    set feed_var_number 142.000000000000
    return
}
}


#=============================================================
proc PB_CMD_FEED_INFO { } {
#=============================================================

global mom_feed_approach_unit
global mom_feed_approach_value
global mom_feed_cut_unit
global mom_feed_cut_value
global mom_feed_departure_unit
global mom_feed_departure_value
global mom_feed_engage_unit
global mom_feed_engage_value
global mom_feed_first_cut_unit
global mom_feed_first_cut_value
global mom_feed_per_tooth
global mom_feed_rapid_unit
global mom_feed_rapid_value
global mom_feed_rate
global mom_feed_rate_dpm
global mom_feed_rate_mode
global mom_feed_rate_number
global mom_feed_rate_output_mode
global mom_feed_rate_per_rev
global mom_feed_retract_unit
global mom_feed_retract_value
global mom_feed_return_unit
global mom_feed_return_value
global mom_feed_set_mode
global mom_feed_stepover_unit
global mom_feed_stepover_value
global mom_feed_traversal_unit
global mom_feed_traversal_value
global mom_kin_max_dpm
global mom_kin_max_frn
global mom_kin_max_ipm
global mom_kin_max_ipr
global mom_kin_min_arc_radius
global mom_kin_min_dpm
global mom_kin_min_frn
global mom_kin_min_ipm
global mom_kin_min_ipr
global mom_programmed_feed_rate
global mom_sys_contour_feed_mode
global mom_sys_delay_param
global mom_sys_feed_param
global mom_sys_feed_rate_mode_code
global mom_sys_frn_factor
global mom_sys_rapid_feed_mode

if { [info exists  mom_feed_approach_unit ] } {  MOM_output_literal " mom_feed_approach_unit $mom_feed_approach_unit "}
if { [info exists  mom_feed_approach_value ] } {  MOM_output_literal " mom_feed_approach_value $mom_feed_approach_value "}
if { [info exists  mom_feed_cut_unit ] } {  MOM_output_literal " mom_feed_cut_unit $mom_feed_cut_unit "}
if { [info exists  mom_feed_cut_value ] } {  MOM_output_literal " mom_feed_cut_value $mom_feed_cut_value "}
if { [info exists  mom_feed_departure_unit ] } {  MOM_output_literal " mom_feed_departure_unit $mom_feed_departure_unit "}
if { [info exists  mom_feed_departure_value ] } {  MOM_output_literal " mom_feed_departure_value $mom_feed_departure_value "}
if { [info exists  mom_feed_engage_unit ] } {  MOM_output_literal " mom_feed_engage_unit $mom_feed_engage_unit "}
if { [info exists  mom_feed_engage_value ] } {  MOM_output_literal " mom_feed_engage_value $mom_feed_engage_value "}
if { [info exists  mom_feed_first_cut_unit ] } {  MOM_output_literal " mom_feed_first_cut_unit $mom_feed_first_cut_unit "}
if { [info exists  mom_feed_first_cut_value ] } {  MOM_output_literal " mom_feed_first_cut_value $mom_feed_first_cut_value "}
if { [info exists  mom_feed_per_tooth ] } {  MOM_output_literal " mom_feed_per_tooth $mom_feed_per_tooth "}
if { [info exists  mom_feed_rapid_unit ] } {  MOM_output_literal " mom_feed_rapid_unit $mom_feed_rapid_unit "}
if { [info exists  mom_feed_rapid_value ] } {  MOM_output_literal " mom_feed_rapid_value $mom_feed_rapid_value "}
if { [info exists  mom_feed_rate ] } {  MOM_output_literal " mom_feed_rate $mom_feed_rate "}
if { [info exists  mom_feed_rate_dpm ] } {  MOM_output_literal " mom_feed_rate_dpm $mom_feed_rate_dpm "}
if { [info exists  mom_feed_rate_mode ] } {  MOM_output_literal " mom_feed_rate_mode $mom_feed_rate_mode "}
if { [info exists  mom_feed_rate_number ] } {  MOM_output_literal " mom_feed_rate_number $mom_feed_rate_number "}
if { [info exists  mom_feed_rate_output_mode ] } {  MOM_output_literal " mom_feed_rate_output_mode $mom_feed_rate_output_mode "}
if { [info exists  mom_feed_rate_per_rev ] } {  MOM_output_literal " mom_feed_rate_per_rev $mom_feed_rate_per_rev "}
if { [info exists  mom_feed_retract_unit ] } {  MOM_output_literal " mom_feed_retract_unit $mom_feed_retract_unit "}
if { [info exists  mom_feed_retract_value ] } {  MOM_output_literal " mom_feed_retract_value $mom_feed_retract_value "}
if { [info exists  mom_feed_return_unit ] } {  MOM_output_literal " mom_feed_return_unit $mom_feed_return_unit "}
if { [info exists  mom_feed_return_value ] } {  MOM_output_literal " mom_feed_return_value $mom_feed_return_value "}
if { [info exists  mom_feed_set_mode ] } {  MOM_output_literal " mom_feed_set_mode $mom_feed_set_mode "}
if { [info exists  mom_feed_stepover_unit ] } {  MOM_output_literal " mom_feed_stepover_unit $mom_feed_stepover_unit "}
if { [info exists  mom_feed_stepover_value ] } {  MOM_output_literal " mom_feed_stepover_value $mom_feed_stepover_value "}
if { [info exists  mom_feed_traversal_unit ] } {  MOM_output_literal " mom_feed_traversal_unit $mom_feed_traversal_unit "}
if { [info exists  mom_feed_traversal_value ] } {  MOM_output_literal " mom_feed_traversal_value $mom_feed_traversal_value "}
if { [info exists  mom_kin_max_dpm ] } {  MOM_output_literal " mom_kin_max_dpm $mom_kin_max_dpm "}
if { [info exists  mom_kin_max_frn ] } {  MOM_output_literal " mom_kin_max_frn $mom_kin_max_frn "}
if { [info exists  mom_kin_max_ipm ] } {  MOM_output_literal " mom_kin_max_ipm $mom_kin_max_ipm "}
if { [info exists  mom_kin_max_ipr ] } {  MOM_output_literal " mom_kin_max_ipr $mom_kin_max_ipr "}
if { [info exists  mom_kin_min_arc_radius ] } {  MOM_output_literal " mom_kin_min_arc_radius $mom_kin_min_arc_radius "}
if { [info exists  mom_kin_min_dpm ] } {  MOM_output_literal " mom_kin_min_dpm $mom_kin_min_dpm "}
if { [info exists  mom_kin_min_frn ] } {  MOM_output_literal " mom_kin_min_frn $mom_kin_min_frn "}
if { [info exists  mom_kin_min_ipm ] } {  MOM_output_literal " mom_kin_min_ipm $mom_kin_min_ipm "}
if { [info exists  mom_kin_min_ipr ] } {  MOM_output_literal " mom_kin_min_ipr $mom_kin_min_ipr "}
if { [info exists  mom_programmed_feed_rate ] } {  MOM_output_literal " mom_programmed_feed_rate $mom_programmed_feed_rate "}
if { [info exists  mom_sys_contour_feed_mode(LINEAR) ] } {  MOM_output_literal " mom_sys_contour_feed_mode(LINEAR) $mom_sys_contour_feed_mode(LINEAR) "}
if { [info exists  mom_sys_contour_feed_mode(LINEAR_ROTARY) ] } {  MOM_output_literal " mom_sys_contour_feed_mode(LINEAR_ROTARY) $mom_sys_contour_feed_mode(LINEAR_ROTARY) "}
if { [info exists  mom_sys_contour_feed_mode(ROTARY) ] } {  MOM_output_literal " mom_sys_contour_feed_mode(ROTARY) $mom_sys_contour_feed_mode(ROTARY) "}
if { [info exists  mom_sys_delay_param(REVOLUTIONS,format) ] } {  MOM_output_literal " mom_sys_delay_param(REVOLUTIONS,format) $mom_sys_delay_param(REVOLUTIONS,format) "}
if { [info exists  mom_sys_delay_param(SECONDS,format) ] } {  MOM_output_literal " mom_sys_delay_param(SECONDS,format) $mom_sys_delay_param(SECONDS,format) "}
if { [info exists  mom_sys_feed_param(FRN,format) ] } {  MOM_output_literal " mom_sys_feed_param(FRN,format) $mom_sys_feed_param(FRN,format) "}
if { [info exists  mom_sys_feed_param(IPM,format) ] } {  MOM_output_literal " mom_sys_feed_param(IPM,format) $mom_sys_feed_param(IPM,format) "}
if { [info exists  mom_sys_feed_param(IPR,format) ] } {  MOM_output_literal " mom_sys_feed_param(IPR,format) $mom_sys_feed_param(IPR,format) "}
if { [info exists  mom_sys_feed_param(MMPM,format) ] } {  MOM_output_literal " mom_sys_feed_param(MMPM,format) $mom_sys_feed_param(MMPM,format) "}
if { [info exists  mom_sys_feed_param(MMPM,format) ] } {  MOM_output_literal " mom_sys_feed_param(MMPM,format) $mom_sys_feed_param(MMPM,format) "}
if { [info exists  mom_sys_feed_rate_mode_code(FRN) ] } {  MOM_output_literal " mom_sys_feed_rate_mode_code(FRN) $mom_sys_feed_rate_mode_code(FRN) "}
if { [info exists  mom_sys_feed_rate_mode_code(IPM) ] } {  MOM_output_literal " mom_sys_feed_rate_mode_code(IPM) $mom_sys_feed_rate_mode_code(IPM) "}
if { [info exists  mom_sys_feed_rate_mode_code(IPR) ] } {  MOM_output_literal " mom_sys_feed_rate_mode_code(IPR) $mom_sys_feed_rate_mode_code(IPR) "}
if { [info exists  mom_sys_feed_rate_mode_code(MMPM) ] } {  MOM_output_literal " mom_sys_feed_rate_mode_code(MMPM) $mom_sys_feed_rate_mode_code(MMPM) "}
if { [info exists  mom_sys_feed_rate_mode_code(MMPR) ] } {  MOM_output_literal " mom_sys_feed_rate_mode_code(MMPR) $mom_sys_feed_rate_mode_code(MMPR) "}
if { [info exists  mom_sys_frn_factor ] } {  MOM_output_literal " mom_sys_frn_factor $mom_sys_frn_factor "}
if { [info exists  mom_sys_rapid_feed_mode(LINEAR) ] } {  MOM_output_literal " mom_sys_rapid_feed_mode(LINEAR) $mom_sys_rapid_feed_mode(LINEAR) "}
if { [info exists  mom_sys_rapid_feed_mode(LINEAR_ROTARY) ] } {  MOM_output_literal " mom_sys_rapid_feed_mode(LINEAR_ROTARY) $mom_sys_rapid_feed_mode(LINEAR_ROTARY) "}
if { [info exists  mom_sys_rapid_feed_mode(ROTARY) ] } {  MOM_output_literal " mom_sys_rapid_feed_mode(ROTARY) $mom_sys_rapid_feed_mode(ROTARY) "}
}


#=============================================================
proc PB_CMD_FEED_OUTPUT { } {
#=============================================================
global mom_feed_cut_value
global mom_feed_rapid_value
global mom_feed_engage_value
global mom_feed_retract_value

global mom_feed_rapid_nominal_value
global mom_feed_engage_nominal_value
global mom_feed_retract_nominal_value

MOM_output_literal " mom_feed_cut_value $mom_feed_cut_value"
MOM_output_literal " mom_feed_rapid_value $mom_feed_rapid_value"
MOM_output_literal " mom_feed_engage_value $mom_feed_engage_value"
MOM_output_literal " mom_feed_retract_value $mom_feed_retract_value"

MOM_output_literal " mom_feed_rapid_nominal_value $mom_feed_rapid_nominal_value"
MOM_output_literal " mom_feed_engage_nominal_value $mom_feed_engage_nominal_value"
MOM_output_literal " mom_feed_retract_nominal_value $mom_feed_retract_nominal_value"
}


#=============================================================
proc PB_CMD_FEED_VARS_INIT { } {
#=============================================================
global mom_feed_cut_value
global coefficient_vrezanie
global mom_feed_engage_nominal_value
global coefficient_otvod
global mom_feed_retract_nominal_value
global mom_feed_engage_nominal_unit
global mom_feed_retract_nominal_unit
MOM_output_literal "(----------- VARIABLES FOR FEED -----------)"
MOM_output_literal "#140=[format "%.1f" $mom_feed_cut_value]          (PODACHA REZANIYA)"

if {$mom_feed_engage_nominal_unit == "%Cut"} {
    set coefficient_vrezanie [expr $mom_feed_engage_nominal_value / 100]
    MOM_output_literal "#141=#140 * [format "%.2f" $coefficient_vrezanie]     (PODACHA VREZANIYA)"
}

if {$mom_feed_retract_nominal_unit == "%Cut"} {
    set coefficient_otvod [expr $mom_feed_retract_nominal_value / 100]
    MOM_output_literal "#141=#140 * [format "%.2f" $coefficient_otvod]     (PODACHA OTVODA)"
}
MOM_output_literal "(------------------------------------------)"
}


#=============================================================
proc PB_CMD_FEED_VARS_OUTPUT { } {
#=============================================================
global     cut_feed_var
global     cycle_feed_var
global     engage_feed_var
global     approach_feed_var
global     firstcut_feed_var
global     retract_feed_var
global     RETURN_feed_var
global     rapid_feed_var
global     stepover_feed_var
global     retract_feed_var
global     departure_feed_var
global     traversal_feed_var
global     default_feed_var
global     mom_feed_approach_value
global     mom_feed_approach_unit
global     mom_feed_approach_value
global mom_feed_engage_unit
global mom_feed_first_cut_unit
global mom_feed_stepover_unit
global mom_feed_traversal_unit
global mom_feed_retract_unit
global mom_feed_departure_unit
global mom_feed_engage_value
global mom_feed_first_cut_value
global mom_feed_stepover_value
global mom_feed_traversal_value
global mom_feed_retract_value
global mom_feed_departure_value
global mom_feed_engage_value
global mom_feed_first_cut_value
global mom_feed_stepover_value
global mom_feed_stepover_value
global mom_feed_traversal_value
global mom_feed_retract_value
global mom_feed_departure_value
global mom_feed_rapid_output
global mom_feed_rapid_value
global mom_feed_rapid_value
global mom_feed_rapid_unit
global mom_spindle_rpm
global mom_operation_name
global mom_SVH_850_A_axis_limit
global mom_SVH_850_cut_feed_var
global mom_SVH_850_engage_feed_var
global mom_SVH_850_approach_feed_var
global mom_SVH_850_firstcut_feed_var
global mom_SVH_850_retract_feed_var
global mom_RETURN_feed_var
global mom_SVH_850_rapid_feed_var
global mom_SVH_850_stepover_feed_var
global mom_SVH_850_retract_feed_var
global mom_SVH_850_departure_feed_var
global mom_SVH_850_traversal_feed_var
global mom_feed_cut_unit
global mom_feed_cut_value
global mom_feed_engage_nominal_unit
global mom_feed_first_cut_nominal_unit
global mom_feed_stepover_nominal_unit
global mom_feed_traversal_nominal_unit
global mom_feed_retract_nominal_unit
global mom_feed_departure_nominal_unit
global mom_feed_engage_nominal_value
global mom_feed_first_cut_nominal_value
global mom_feed_stepover_nominal_value
global mom_feed_traversal_nominal_value
global mom_feed_retract_nominal_value
global mom_feed_departure_nominal_value
global     mom_feed_approach_nominal_value
global     mom_feed_approach_nominal_unit
global mom_feed_rapid_nominal_value
global mom_feed_rapid_nominal_unit
global mom_feed_cut_nominal_unit



if {[info exists mom_SVH_850_A_axis_limit] && $mom_SVH_850_A_axis_limit == "ACTIVE"} {

        set     cut_feed_var            $mom_SVH_850_cut_feed_var
        set     cycle_feed_var            $mom_SVH_850_cut_feed_var
        set     engage_feed_var            $mom_SVH_850_engage_feed_var
        set     approach_feed_var        $mom_SVH_850_approach_feed_var
        set     firstcut_feed_var        $mom_SVH_850_firstcut_feed_var
        set     retract_feed_var        $mom_SVH_850_retract_feed_var
        #set     return_feed_var            $mom_return_feed_var
        set     rapid_feed_var            $mom_SVH_850_rapid_feed_var
        set     stepover_feed_var        $mom_SVH_850_stepover_feed_var
        set     retract_feed_var        $mom_SVH_850_retract_feed_var
        set     departure_feed_var        $mom_SVH_850_departure_feed_var
        set     traversal_feed_var        $mom_SVH_850_traversal_feed_var



        MOM_output_literal " "
        MOM_output_literal "(--- PODACHI REZANIYA ---)"


        if { [info exists mom_feed_cut_unit] } {

            switch $mom_feed_cut_unit {
            "mmpm"        {MOM_output_literal "#$cut_feed_var = [format "%.1f" $mom_feed_cut_value] (Podacha REZANIYA)"}
            "None"        {MOM_output_literal "#$cut_feed_var = [format "%.1f" $mom_feed_cut_value] (Podacha REZANIYA)"}
            "mmpr"        {MOM_output_literal "#$cut_feed_var = [format "%.1f" [expr $mom_feed_cut_value * $mom_spindle_rpm]] (Podacha REZANIYA)"}
            }
        }
    if { [info exists mom_feed_engage_nominal_unit] && $mom_feed_engage_nominal_unit == "%Cut"} {
        MOM_output_literal "#$engage_feed_var = #[format "%.0f" $cut_feed_var] * [format "%.3f" [expr $mom_feed_engage_nominal_value/100]] (Podacha VREZANIYA)"
    } elseif {    [info exists mom_feed_engage_nominal_unit] && $mom_feed_engage_nominal_unit == "Rapid" && $mom_feed_rapid_output == 1} {
        MOM_output_literal "#$engage_feed_var = #$rapid_feed_var (Podacha VREZANIYA)"
    } elseif { [info exists mom_feed_engage_unit] && [info exists mom_feed_engage_nominal_unit] && $mom_feed_engage_nominal_unit != "Rapid" && $mom_feed_rapid_output != 1} {

        switch $mom_feed_engage_unit {
        "mmpm"    {MOM_output_literal "#$engage_feed_var = [format "%.1f" $mom_feed_engage_value] (Podacha VREZANIYA)"}
        "mmpr"    {MOM_output_literal "#$engage_feed_var = [format "%.1f" [expr $mom_feed_engage_value * $mom_spindle_rpm]] (Podacha VREZANIYA)"}
        "None"    {set mom_warning_info "В операции \"$mom_operation_name\" не задан формат вывода подачи врезания \n"
                append mom_warning_info "Выберите формат вывода подачи: мм/мин, ускоренная или %Рабочей \n"
                MOM_output_to_listing_device $mom_warning_info
                MOM_abort "!!!!!!"
                }
        }

    }


    if { [info exists mom_feed_retract_nominal_unit] && $mom_feed_retract_nominal_unit == "%Cut"} {
        MOM_output_literal "#$retract_feed_var = #[format "%.0f" $cut_feed_var] * [format "%.3f" [expr $mom_feed_retract_nominal_value/100]] (Podacha OTVODA)"
    } elseif {    [info exists mom_feed_retract_nominal_unit] && $mom_feed_retract_nominal_unit == "Rapid" && $mom_feed_rapid_output == 1} {
        MOM_output_literal "#$retract_feed_var = #$rapid_feed_var (Podacha OTVODA)"
    } elseif { [info exists mom_feed_retract_unit] && [info exists mom_feed_retract_nominal_unit] && $mom_feed_retract_nominal_unit != "Rapid" && $mom_feed_rapid_output != 1} {

            switch $mom_feed_retract_unit {
            "mmpm"    {MOM_output_literal "#$retract_feed_var = [format "%.1f" $mom_feed_retract_value] (Podacha OTVODA)"}
            "mmpr"    {MOM_output_literal "#$retract_feed_var = [format "%.1f" [expr $mom_feed_retract_value * $mom_spindle_rpm]] (Podacha OTVODA)"}
            "None"    {set mom_warning_info "В операции \"$mom_operation_name\" не задан формат вывода подачи отвода \n"
                    append mom_warning_info "Выберите формат вывода подачи: мм/мин, ускоренная или %Рабочей \n"
                    MOM_output_to_listing_device $mom_warning_info
                    MOM_abort "!!!!!!"
                    }
            }
    }
    if { [info exists mom_feed_first_cut_nominal_unit] && $mom_feed_first_cut_nominal_unit == "%Cut"} {
        MOM_output_literal "#$firstcut_feed_var = #[format "%.0f" $cut_feed_var] * [format "%.3f" [expr $mom_feed_first_cut_nominal_value/100]] (Podacha PERVOGO REZA)"
    } elseif {    [info exists mom_feed_first_cut_nominal_unit] && $mom_feed_first_cut_nominal_unit == "Rapid" && $mom_feed_rapid_output == 1} {
        MOM_output_literal "#$firstcut_feed_var = #$rapid_feed_var (Podacha PERVOGO REZA)"
    } elseif { [info exists mom_feed_first_cut_unit] && [info exists mom_feed_first_cut_nominal_unit] && $mom_feed_first_cut_nominal_unit != "Rapid" && $mom_feed_rapid_output != 1} {

            switch $mom_feed_first_cut_unit {
            "mmpm"    {MOM_output_literal "#$firstcut_feed_var = [format "%.1f" $mom_feed_first_cut_value] (Podacha PERVOGO REZA)"}
            "mmpr"    {MOM_output_literal "#$firstcut_feed_var = [format "%.1f" [expr $mom_feed_first_cut_value * $mom_spindle_rpm]] (Podacha PERVOGO REZA)"}
            "None"    {set mom_warning_info "В операции \"$mom_operation_name\" не задан формат вывода подачи первого реза \n"
                    append mom_warning_info "Выберите формат вывода подачи: мм/мин, ускоренная или %Рабочей \n"
                    MOM_output_to_listing_device $mom_warning_info
                    MOM_abort "!!!!!!"
                    }
            }
    }
        if { [info exists mom_feed_stepover_nominal_unit] && $mom_feed_stepover_nominal_unit == "%Cut"} {
            MOM_output_literal "#$stepover_feed_var = #[format "%.0f" $cut_feed_var] * [format "%.3f" [expr $mom_feed_stepover_nominal_value/100]] (Podacha SHAG CHEREZ)"
        } elseif {    [info exists mom_feed_stepover_nominal_unit] && $mom_feed_stepover_nominal_unit == "Rapid" && $mom_feed_rapid_output == 1} {
            MOM_output_literal "#$stepover_feed_var = #$rapid_feed_var (Podacha SHAG CHEREZ)"
        } elseif { [info exists mom_feed_stepover_unit] && [info exists mom_feed_stepover_nominal_unit] && $mom_feed_stepover_nominal_unit != "Rapid" && $mom_feed_rapid_output != 1} {

            switch $mom_feed_stepover_unit {
            "mmpm"    {MOM_output_literal "#$stepover_feed_var = [format "%.1f" $mom_feed_stepover_value] (Podacha SHAG CHEREZ)"}
            "mmpr"    {MOM_output_literal "#$stepover_feed_var = [format "%.1f" [expr $mom_feed_stepover_value * $mom_spindle_rpm]] (Podacha SHAG CHEREZ)"}
            "None"    {set mom_warning_info "В операции \"$mom_operation_name\" не задан формат вывода подачи \"Шаг через\" \n"
                    append mom_warning_info "Выберите формат вывода подачи: мм/мин, ускоренная или %Рабочей \n"
                    MOM_output_to_listing_device $mom_warning_info
                    MOM_abort "!!!!!!"
                    }
            }
        }

        MOM_output_literal "(--- PODACHI BEZ REZANIYA ---)"

        if {$mom_feed_rapid_output == 1} {

            if { [info exists mom_feed_rapid_nominal_unit] && $mom_feed_rapid_nominal_unit == "%Cut"} {
                MOM_output_literal "#$rapid_feed_var = #[format "%.0f" $cut_feed_var] * [format "%.3f" [expr $mom_feed_rapid_nominal_value/100]] (Podacha BYSTROGO HODA)"
            } elseif { [info exists mom_feed_rapid_unit] } {
                switch $mom_feed_rapid_unit {
                    "%Cut" {MOM_output_literal "#$rapid_feed_var = #[format "%.0f" $cut_feed_var] * [format "%.3f" [expr $mom_feed_rapid_nominal_value/100]] (Podacha BYSTROGO HODA)"}
                    "mmpm" {MOM_output_literal "#$rapid_feed_var = [format "%.1f" $mom_feed_rapid_value] (Podacha BYSTROGO HODA)"}
                }
            }
        }

    if { [info exists mom_feed_approach_nominal_unit] && $mom_feed_approach_nominal_unit == "%Cut"} {
        MOM_output_literal "#$approach_feed_var = #[format "%.0f" $cut_feed_var] * [format "%.3f" [expr $mom_feed_approach_nominal_value/100]] (Podacha PODHODA)"
    } elseif {    [info exists mom_feed_approach_nominal_unit] && $mom_feed_approach_nominal_unit == "Rapid" && $mom_feed_rapid_output == 1} {
        MOM_output_literal "#$approach_feed_var = #$rapid_feed_var (Podacha PODHODA)"
    } elseif { [info exists mom_feed_approach_unit] && [info exists mom_feed_approach_nominal_unit] && $mom_feed_approach_nominal_unit != "Rapid" && $mom_feed_rapid_output != 1} {
        switch $mom_feed_approach_unit {
            "mmpm"    {MOM_output_literal "#$approach_feed_var = [format "%.1f" $mom_feed_approach_value] (Podacha PODHODA)"}
            "mmpr"    {MOM_output_literal "#$approach_feed_var = [format "%.1f" [expr $mom_feed_approach_value * $mom_spindle_rpm]] (Podacha PODHODA)"}
            "None"    {set mom_warning_info "В операции \"$mom_operation_name\" не задан формат вывода подачи подхода \n"
                    append mom_warning_info "Выберите формат вывода подачи: мм/мин, ускоренная или %Рабочей \n"
                    MOM_output_to_listing_device $mom_warning_info
                    MOM_abort "!!!!!!"
                    }
            }
    }

    if { [info exists mom_feed_traversal_nominal_unit] && $mom_feed_traversal_nominal_unit == "%Cut"} {
        MOM_output_literal "#$traversal_feed_var = #[format "%.0f" $cut_feed_var] * [format "%.3f" [expr $mom_feed_traversal_nominal_value/100]] (Podacha OBHODA)"
    } elseif {    [info exists mom_feed_traversal_nominal_unit] && $mom_feed_traversal_nominal_unit == "Rapid" && $mom_feed_rapid_output == 1} {
        MOM_output_literal "#$traversal_feed_var = #$rapid_feed_var (Podacha OBHODA)"
    } elseif { [info exists mom_feed_traversal_unit] && [info exists mom_feed_traversal_nominal_unit] && $mom_feed_traversal_nominal_unit != "Rapid" && $mom_feed_rapid_output != 1} {
            switch $mom_feed_traversal_unit {
            "mmpm"    {MOM_output_literal "#$traversal_feed_var = [format "%.1f" $mom_feed_traversal_value] (Podacha OBHODA)"}
            "mmpr"    {MOM_output_literal "#$traversal_feed_var = [format "%.1f" [expr $mom_feed_traversal_value * $mom_spindle_rpm]] (Podacha OBHODA)"}
            "None"    {set mom_warning_info "В операции \"$mom_operation_name\" не задан формат вывода подачи обхода \n"
                    append mom_warning_info "Выберите формат вывода подачи: мм/мин, ускоренная или %Рабочей \n"
                    MOM_output_to_listing_device $mom_warning_info
                    MOM_abort "!!!!!!"
                    }
            }
    }

    if { [info exists mom_feed_departure_nominal_unit] && $mom_feed_departure_nominal_unit == "%Cut"} {
        MOM_output_literal "#$departure_feed_var = #[format "%.0f" $cut_feed_var] * [format "%.3f" [expr $mom_feed_departure_nominal_value/100]] (Podacha OTHODA)"
    } elseif {    [info exists mom_feed_departure_nominal_unit] && $mom_feed_departure_nominal_unit == "Rapid" && $mom_feed_rapid_output == 1} {
        MOM_output_literal "#$departure_feed_var = #$rapid_feed_var (Podacha OTHODA)"
    } elseif { [info exists mom_feed_departure_unit] && [info exists mom_feed_departure_nominal_unit] && $mom_feed_departure_nominal_unit != "Rapid" && $mom_feed_rapid_output != 1} {

            switch $mom_feed_departure_unit {
            "mmpm"    {MOM_output_literal "#$departure_feed_var = [format "%.1f" $mom_feed_departure_value] (Podacha OTHODA)"}
            "mmpr"    {MOM_output_literal "#$departure_feed_var = [format "%.1f" [expr $mom_feed_departure_value * $mom_spindle_rpm]] (Podacha OTHODA)"}
            "None"    {set mom_warning_info "В операции \"$mom_operation_name\" не задан формат вывода подачи отхода \n"
                    append mom_warning_info "Выберите формат вывода подачи: мм/мин, ускоренная или %Рабочей \n"
                    MOM_output_to_listing_device $mom_warning_info
                    MOM_abort "!!!!!!"
                    }
            }
        }

    MOM_output_literal "(----------------------------)"

}
}


#=============================================================
proc PB_CMD_FORCE_CYCLE_PARAMETERS { } {
#=============================================================
global nomer_cycla
if {$nomer_cycla > 1} {
    #MOM_force once Z R
    MOM_disable_address R
}
}


#=============================================================
proc PB_CMD_Force_feed { } {
#=============================================================
MOM_force once F

}


#=============================================================
proc PB_CMD_G80 { } {
#=============================================================
global G80 mom_motion_event
global mom_current_oper_is_last_oper_in_program
global mom_next_oper_has_tool_change
global mom_coolant_status

if {$G80 == 0} {

    if {$mom_current_oper_is_last_oper_in_program == "YES" || $mom_next_oper_has_tool_change == "YES"} {
        #MOM_coolant_off
        set mom_coolant_status "OFF"
        MOM_force Once M_coolant
    }

    #MOM_do_template cycle_G80
    MOM_do_template cycle_G80_retract

    if {$mom_motion_event == "tap_move"} {
        MOM_force once S M_spindle
        MOM_do_template spindle_rpm
    }
}

set G80 1

global mom_cycle_option
set mom_cycle_option ""

}


#=============================================================
proc PB_CMD_HOLE_MAKING_DRILL_CHECK_ENGAGE { } {
#=============================================================
    ###< Version 1 от 25.09.2020 >###
    ###< ПРОВЕРКА НА НАЛИЧИЕ ВРЕЗАНИЯ для операция типа Hole Making >###
    ###< при использование "Вывода перемещения" как "Одиночные перемещения" >###
    ###< Если не будет врезания, то не создатся события на охдаждение и шпиндель, >###
    ###< при задание настроек в параметрах сверления >###

    ###< Для активации данной процедура требуется: скопировать название процедуры: >###
    ###< 1) Вставить PB_CMD_HOLE_MAKING_DRILL_CHECK_ENGAGE в процедуру PB_CMD_before_motion >###

global mom_motion_type prev_motion_type
global mom_operation_type
global mom_cycle_definition_mode
global mom_warning_info mom_operation_name

    ###< Выход, если операция сверления не Hole Making>###
if {$mom_operation_type != "Drilling"} {return}
    ###< Выход, если используется вывод перемещения циклами>###
if {$mom_cycle_definition_mode != 1} {return}

    ###< Ошибка, если следующее движение не врезание>###
if {[info exists prev_motion_type] && $prev_motion_type == "APPROACH" && $mom_motion_type != "ENGAGE"} {
    set mom_warning_info "В операции \"$mom_operation_name\" требуется задать врезание!!!"
    append mom_warning_info "\nВ шаблоне операции \"Вывод перемещения\" выбран как \"Одиночные перемещения\"."
    append mom_warning_info "\nДля корректной работы настроек операции с данным выводом перемещения требуется назначить врезание."
    append mom_warning_info "\nТребуется:"
    append mom_warning_info "\n1) Открыть: \"Параметры резания\", вкладка \"Стратегия\";"
    append mom_warning_info "\n2) Оставить по умолчанию \"Смещение подходов\" как \"Расстояние\";"
    append mom_warning_info "\n3) Назначить \"Расстояние\" для \"Смещение подходов\" больше нуля."
    MOM_output_to_listing_device $mom_warning_info
    MOM_abort "ERROR!!!"
}

set prev_motion_type $mom_motion_type

}


#=============================================================
proc PB_CMD_INIT_CORRECTOR { } {
#=============================================================
global mom_tool_adjust_register mom_tool_number
global mom_tool_cutcom_register mom_cutcom_adjust_register

################# РЕГИСТР НАСТРОЙКИ = КОРРЕКТОР НА ДЛИНУ H #################

if {![info exists mom_tool_adjust_register] || ([info exists mom_tool_adjust_register] && $mom_tool_adjust_register==0)} {
    set mom_tool_adjust_register $mom_tool_number
}

################# РЕГИСТР КОРРЕКЦИИ = КОРРЕКТОР НА РАДИУС D #################

if {![info exists mom_tool_cutcom_register] || ([info exists mom_tool_cutcom_register] && $mom_tool_cutcom_register==0)} {
    set mom_cutcom_adjust_register $mom_tool_number
} else {
    set mom_cutcom_adjust_register $mom_tool_cutcom_register
}

################# END #################

PB_CMD_CORRECTOR_CHECK

}


#=============================================================
proc PB_CMD_INIT_VARS_PROGRAMM_OLD { } {
#=============================================================

global pervoe_perem
set pervoe_perem 1

global C_axis
set C_axis "ON"

global mom_feed_var_flag
set mom_feed_var_flag FALSE

global last_motion_type
set last_motion_type RAPID

global feed_var_number
set feed_var_number 0

global povorot_bez_cycla
set povorot_bez_cycla 0

#####   Номер переменной для вывода номера инструмента через переменные  ######
global tool_number_var Variable_TOOL
set tool_number_var 151
set Variable_TOOL $tool_number_var

global mom_coolant_status mom_coolant_mode vkluchenie_SOG
set mom_coolant_status "ON"
set mom_coolant_mode "FLOOD"
set vkluchenie_SOG 1


global mom_cycle_status
set mom_cycle_status OFF

global nomer_cycla
set nomer_cycla 0

global Xmin Xmax
global Ymin Ymax
global Zmin Zmax
global Bmin Bmax
global Cmin Cmax
global Xcentr_table
global Ycentr_table

set Xmin -1.0
set Xmax 801.0
set Ymin -551.0
set Ymax 1.0
set Zmin -551
set Zmax 1.0
set Bmin -109
set Bmax 109
set Amin -360
set AAmax 360

set Xcentr_table 399.0
set Ycentr_table 259.0

global max_rpm
set max_rpm 10000


global mom_prev_out_angle_pos
set mom_prev_out_angle_pos(0) 0
set mom_prev_out_angle_pos(1) 0

global smena_instr
set smena_instr 0

global prev_WCS_number WCS_change WCS_number
set WCS_number 0
set prev_WCS_number 0
set WCS_number 0
set WCS_change 0

global mom_prefun
set mom_prefun 0

global razvorot_in_operation
set razvorot_in_operation 0

global limit_i impas_i oper_i_2 oper_i_1 temp_oper_1 temp_oper_2
global kadr_1 kadr_2
set limit_i 0
set impas_i 0
set temp_oper_1 " "
set temp_oper_2 " "

# time begin

# time_v - время врезания( engage_time)\ time_o - время отвода( retract_time)
# n - счетчик\ time_full(n) - время работы n-го инструмента\ sum_all_time - сумма времен работ всех инструментов (в NX время "с резанием")
# В последней версии подсчета времени используем только массив cut_time, несущий в себе значения времени "с резанием" из NX для каждого инструмента
# и массив rapid_time, несущий в себе значения всех быстрых перемещений для каждого РИ

global time_v time_o time_full sum_all_time time_sidecut

global cut_time rapid_time
set sum_all_time 0

# sum_all_time_rapid - суммируем все значения быстрых перемещений станка
global sum_all_time_rapid
set sum_all_time_rapid 0

# machine_time - машинное время, посчитанное постпроцессором с использованием наших процедур (не просто переменная из PB)
global machine_time
set machine_time 0

# обнуляем значения всех массивов от 0 до 99 для обеспечения операции сложения переменных
for {set n 0} {$n<99} {incr n} {
set time_v($n) 0
set time_o($n) 0
set rapid_time($n) 0
set time_sidecut($n) 0
set time_full($n) 0
set cut_time($n) 0
}

# номер текущего инструмента
global nomer_tool_spisok
set nomer_tool_spisok 0

#счетчик, используется для подсчета общего количества смен инструментов, присваиваем 1 по умолчанию, так как не заносим процедуру в First_tool, а только в Auto_tool_change
global count_toolchange
set count_toolchange 0

# time_smen - время смены инструментов для всей программы, мин
global time_smen
set time_smen 0

# Список инструмента
global m_time_tool_list
set m_time_tool_list ""


# Список инструмента
global tool_list
set tool_list ""

# номер текущего инструмента
global nomer_tool_list
set nomer_tool_list 0

# time end

################# ИНКРЕМЕНТНОЕ ПЕРЕМЕЩЕНИЕ #################

global start_incr_mode
set start_incr_mode 0
}


#=============================================================
proc PB_CMD_INIT_VARS_PROGRAM_START { } {
#=============================================================
global mom_format_ij
set mom_format_ij "FALSE"

global vivod_400_adaptiv
set vivod_400_adaptiv "OFF"

global mom_out_angle_pos_v_konce
set mom_out_angle_pos_v_konce(0) 0

global mom_kin_read_ahead_next_motion
set mom_kin_read_ahead_next_motion 1
MOM_reload_kinematics

PB_CMD_COOLANT_INIT
PB_CMD_SPINDLE

global prev_spindle_rpm
set prev_spindle_rpm 0

################# ФЛАГИ, ПЕРВЫЙ ПЕРЕХОД, ПЕРВОЕ ПЕРЕМЕЩЕНИЕ #################

global pervii_perexod
set pervii_perexod 1

global pervoe_perem
set pervoe_perem 1

global smena_instr
set smena_instr 0

global mom_5axis_obr
set mom_5axis_obr 0

global tekushii_nol smena_nulya a_zero
set a_zero 0
set tekushii_nol -1
set smena_nulya 0

global end_5ka
set end_5ka 0

global M_nol_v_nachale
set M_nol_v_nachale 1

global M_nol_flag
set M_nol_flag 0

global zapret_GOHOME
set zapret_GOHOME 0

global error_clamps
set error_clamps 0

global preselect_tool
set preselect_tool 1

################# ПОВОРОТНЫЕ ОСИ #################

global mom_prev_out_angle_pos mom_out_angle_pos
set mom_prev_out_angle_pos(0) 0
set mom_prev_out_angle_pos(1) 0
set mom_out_angle_pos(0) 0
set mom_out_angle_pos(1) 0

global mom_prev_pos
set mom_prev_pos(3) 0

global OS_LIMIT
set OS_LIMIT 0

global OS_IMPOSSIBLE
set OS_IMPOSSIBLE 0

global limit_i impas_i oper_i_2 oper_i_1 temp_oper_1 temp_oper_2
global kadr_1 kadr_2
set limit_i 0
set impas_i 0
set temp_oper_1 " "
set temp_oper_2 " "

global razvorot_in_operation
set razvorot_in_operation 0

################# ИНСТРУМЕНТ, КОРРЕКТОРА #################

MOM_disable_address D

global vivod_D200
set vivod_D200 0

global manual_tool
set manual_tool 0

global korektor_vkl
set korektor_vkl 0

global cutcom_trailer
set cutcom_trailer ""

global vivod_X_cutcom
set vivod_X_cutcom 0

global vivod_Y_cutcom
set vivod_Y_cutcom 0

################# СОБЫТИЯ #################

global INIT_OS_A
set INIT_OS_A "ON"

global INIT_OS_B
set INIT_OS_B "OFF"

global INIT_OS_B_C
set INIT_OS_B_C "ON"

global otvody_bezopasnosti
set otvody_bezopasnosti 1

global contour_control mom_contour_control mom_control_level
set contour_control 0
set mom_contour_control 0
set mom_control_level 10

global mom_prefun
set mom_prefun 0

global user_rotat
set user_rotat 0

global end_rotation_value
set end_rotation_value 0

global predydushhiy_number_rotary_table
set predydushhiy_number_rotary_table -1

global counter_number_rotary_table
set counter_number_rotary_table 0

#Номер используемой головы вращения на столе (по умолчанию 1 - ближняя)
global number_rotary_table
set number_rotary_table 1

global mom_to_change_clamp_codes
set mom_to_change_clamp_codes "FALSE"

global prev_to_change_clamp_codes
set prev_to_change_clamp_codes "0"

global event_start_program
set event_start_program 1

global flag_rotary_table
set flag_rotary_table 0

################# ЦИКЛЫ #################

global mom_cycle_status
set mom_cycle_status OFF

global nomer_cycla
set nomer_cycla 0

global sverlenie_po_ciklu
set sverlenie_po_ciklu 0

global M29_vivod
set M29_vivod 0

global cycle_plane_change
set cycle_plane_change 0

################# СОЖ #################

#MOM_disable_address M_coolant M_coolant_2

global mom_coolant_mode current_coolant_mode
set mom_coolant_mode "FLOOD"
set current_coolant_mode "FLOOD"

################# ПЕРЕЧЕНЬ ИНСТРУМЕНТА И РАСЧЕТ ВРЕМЕНИ #################

# Список инструмента
global tool_list
set tool_list ""

# номер текущего инструмента
global nomer_tool_list
set nomer_tool_list 0

# time_v - время врезания( engage_time)\ time_o - время отвода( retract_time)
# n - счетчик\ time_full(n) - время работы n-го инструмента\ sum_all_time - сумма времен работ всех инструментов (в NX время "с резанием")
# В последней версии подсчета времени используем только массив cut_time, несущий в себе значения времени "с резанием" из NX для каждого инструмента
# и массив rapid_time, несущий в себе значения всех быстрых перемещений для каждого РИ
global time_v time_o time_full sum_all_time time_sidecut

global cut_time rapid_time
set sum_all_time 0

# sum_all_time_rapid - суммируем все значения быстрых перемещений станка
global sum_all_time_rapid
set sum_all_time_rapid 0

# machine_time - машинное время, посчитанное постпроцессором с использованием наших процедур (не просто переменная из PB)
global machine_time
set machine_time 0

# обнуляем значения всех массивов от 0 до 99 для обеспечения операции сложения переменных
for {set n 0} {$n<99} {incr n} {
set time_v($n) 0
set time_o($n) 0
set rapid_time($n) 0
set time_sidecut($n) 0
set time_full($n) 0
set cut_time($n) 0
}

# номер текущего инструмента
global nomer_tool_spisok
set nomer_tool_spisok 0

#счетчик, используется для подсчета общего количества смен инструментов, присваиваем 1 по умолчанию, так как не заносим процедуру в First_tool, а только в Auto_tool_change
global count_toolchange
set count_toolchange 0

# time_smen - время смены инструментов для всей программы, мин
global time_smen
set time_smen 0

# Список инструмента
global m_time_tool_list
set m_time_tool_list ""

################# ПРОЧЕЕ И НЕИСПОЛЬЗУЕМОЕ #################

global mom_warning_info
set mom_warning_info ""

global J_option_G77
set J_option_G77 0

global G_helix
set G_helix 2.1

global mom_pos_w
set mom_pos_w 0.

global pos_w_v_konce
set pos_w_v_konce 0.

global macro_rotary_mcs
set macro_rotary_mcs 0

global TURN_SPIRAL
set TURN_SPIRAL 0

################# THE END #################

PB_CMD_CYCLE_TRANSLATOR

global first_move_status
set first_move_status 1

global os_B_out_v_konce os_C_out_v_konce
set os_B_out_v_konce 99999.0
set os_C_out_v_konce 99999.0

global flag_first_msg
set flag_first_msg 0

global operator_msg_start_flag
set operator_msg_start_flag "OFF"

global first_msg
set first_msg 1
}


#=============================================================
proc PB_CMD_INIT_VAR_IN_START_PEREHOD { } {
#=============================================================
global helix_finish_move
set helix_finish_move 0

global flag_initial_podhod
set flag_initial_podhod 0

global Cut_ISV
set Cut_ISV 0

global mom_tool_adjust_register mom_tool_number

if {$mom_tool_adjust_register == 0} {
    set mom_tool_adjust_register $mom_tool_number
}

global proverka_event
set proverka_event 1

##########################################

PB_CMD_USER_MILL_TOOL
PB_CMD_COOLANT_INIT_OPER

global mom_5axis_obr
set mom_5axis_obr 0

global mom_prefun
set mom_prefun 0

global pervoe_perem
set pervoe_perem 1

global zapret_GOHOME
set zapret_GOHOME 0

global M_nol_v_nachale
set M_nol_v_nachale 1

global M_nol_flag
set M_nol_flag 0

global nomer_p
set nomer_p 0

global info_tool
set info_tool 0

global mom_warning_info
set mom_warning_info ""

MOM_disable_address D

global cycle_flag
set cycle_flag 0

global VIVOD_3_AXIS_MOTION
set VIVOD_3_AXIS_MOTION 0

global GENERIC_MOTION_TOOL_AXIS
set GENERIC_MOTION_TOOL_AXIS 0.0000000

global first_msg
set first_msg 0

global current_coolant_mode
set current_coolant_mode "FLOOD"


}


#=============================================================
proc PB_CMD_InitProc { } {
#=============================================================
PB_CMD_CUT3D_PROC


proc User_format3 {a} {
    return [string trimright [format "%.3f" [expr $a]] "0"]
}

#=============================================================
proc MCS_VECTOR { input_vector output_vector } {
#=============================================================
# This proc is used to transform vector from machine coordinate to work coordinate
#
   upvar $input_vector u ; upvar $output_vector v
   global mom_machine_mode
   global mom_kin_machine_type

   if {$mom_machine_mode != "MILL"} {
return
   }
   if {[string match "*3_axis*" $mom_kin_machine_type] || ![string match "*table*" $mom_kin_machine_type]} {
      VMOV 3 u v
   } else {
      global mom_kin_4th_axis_type mom_kin_5th_axis_type
      global mom_kin_4th_axis_vector mom_kin_5th_axis_vector
      global mom_out_angle_pos mom_pos DEG2RAD
      if {[info exists mom_kin_4th_axis_type] && [string match "Table" $mom_kin_4th_axis_type]} {
         set angle $mom_pos(3)*$DEG2RAD
         VECTOR_ROTATE mom_kin_4th_axis_vector $angle u v
         VMOV 3 v w
      } else {
         VMOV 3 u w
      }
      if {[info exists mom_kin_5th_axis_type] && [string match "Table" $mom_kin_5th_axis_type]} {
         set angle $mom_pos(4)*$DEG2RAD
         VECTOR_ROTATE mom_kin_5th_axis_vector $angle w v
      }
   }
}


# функция пересчета mom_mcs_goto in mom_pos
proc RotCordGotoInPos {axis angle mcs_goto_in mcs_goto_out} {

    upvar $angle        _angle
    upvar $mcs_goto_in  _mcs_goto_in
    upvar $mcs_goto_out _mcs_goto_out
    global RAD2DEG

    switch  $axis {
        1 -
        x {
            set vec_(0) 1
            set vec_(1) 0
            set vec_(2) 0
        }
        2 -
        y {
            set vec_(0) 0
            set vec_(1) -1
            set vec_(2) 0
        }
        3 -
        z {
            set vec_(0) 0
            set vec_(1) 0
            set vec_(2) -1
        }
        default {
            return
        }

    }

    set angle_ [expr ($_angle)/$RAD2DEG]

    set _mcs_goto_out(0) [expr (cos($angle_)+(1-cos($angle_))*($vec_(0)*$vec_(0)))         *$_mcs_goto_in(0) + ((1-cos($angle_))*($vec_(0)*$vec_(1))-sin($angle_)*$vec_(2))*$_mcs_goto_in(1) + ((1-cos($angle_))*($vec_(0)*$vec_(2))+sin($angle_)*$vec_(1))*$_mcs_goto_in(2)]
    set _mcs_goto_out(1) [expr ((1-cos($angle_))*($vec_(1)*$vec_(0))+sin($angle_)*$vec_(2))*$_mcs_goto_in(0) + (cos($angle_)+(1-cos($angle_))*($vec_(1)*$vec_(1)))         *$_mcs_goto_in(1) + ((1-cos($angle_))*($vec_(1)*$vec_(2))-sin($angle_)*$vec_(0))*$_mcs_goto_in(2)]
    set _mcs_goto_out(2) [expr ((1-cos($angle_))*($vec_(2)*$vec_(0))-sin($angle_)*$vec_(1))*$_mcs_goto_in(0) + ((1-cos($angle_))*($vec_(2)*$vec_(1))+sin($angle_)*$vec_(0))*$_mcs_goto_in(1) + (cos($angle_)+(1-cos($angle_))*($vec_(2)*$vec_(2)))         *$_mcs_goto_in(2)]
}


#=============================================================
proc VECTOR_ROTATE { axis angle input_vector output_vector } {
#=============================================================
#This proc is used to rotating a vector about arbitrary axis.
   upvar $axis r; upvar $input_vector input ; upvar $output_vector output
   #set up matrix to rotate about an arbitrary axis
   set m(0) [expr $r(0)*$r(0)*(1-cos($angle))+cos($angle)]
   set m(1) [expr $r(0)*$r(1)*(1-cos($angle))-$r(2)*sin($angle)]
   set m(2) [expr $r(0)*$r(2)*(1-cos($angle))+$r(1)*sin($angle)]
   set m(3) [expr $r(0)*$r(1)*(1-cos($angle))+$r(2)*sin($angle)]
   set m(4) [expr $r(1)*$r(1)*(1-cos($angle))+cos($angle)]
   set m(5) [expr $r(1)*$r(2)*(1-cos($angle))-$r(0)*sin($angle)]
   set m(6) [expr $r(0)*$r(2)*(1-cos($angle))-$r(1)*sin($angle)]
   set m(7) [expr $r(1)*$r(2)*(1-cos($angle))+$r(0)*sin($angle)]
   set m(8) [expr $r(2)*$r(2)*(1-cos($angle))+cos($angle)]
   MTX3_vec_multiply input m output
}





proc Calc5xCoord { } {
    global mom_out_angle_pos DEG2RAD new_pos mom_pos

    set _angle4_rad [expr $mom_out_angle_pos(0)*$DEG2RAD]
    set cosAngle4 [string trimright [format "%.3f" [expr cos($_angle4_rad)]] "0"]
    set sinAngle4 [string trimright [format "%.3f" [expr sin($_angle4_rad)]] "0"]

    set _angle5_rad [expr $mom_out_angle_pos(1)*$DEG2RAD]
    set cosAngle5 [string trimright [format "%.3f" [expr cos($_angle5_rad)]] "0"]
    set sinAngle5 [string trimright [format "%.3f" [expr sin($_angle5_rad)]] "0"]


    set new_pos(0) "[U_F 3 $mom_pos(0)]-\#100*\[[U_F 3 [expr 1-$cosAngle5]]\]+\#101*\[$sinAngle5\]"
    set new_pos(1) "[U_F 3 $mom_pos(1)]-\#100*\[[U_F 3 [expr $sinAngle5*$cosAngle4]]\]+\#102*\[$sinAngle4\]-\#101*\[[U_F 3 [expr 1-$cosAngle5*$cosAngle4]]\]"
    set new_pos(2) "[U_F 3 $mom_pos(2)]+\#100*\[[U_F 3 [expr $sinAngle5*$sinAngle4]]\]-\#101*\[[U_F 3 [expr $cosAngle5*$sinAngle4]]\]-\#102*\[[U_F 3 [expr 1-$cosAngle4]]\]"

}

}


#=============================================================
proc PB_CMD_Init_manual_tool { } {
#=============================================================
global manual_tool
set manual_tool 1

global smena_instr
set smena_instr 1

}


#=============================================================
proc PB_CMD_Init_tools_var { } {
#=============================================================
global tool_i i1 5axis next_tool_i
global start_of_program_flag from_flag tool_numbers


    set start_of_program_flag "0"

    set from_flag 0

    set i1 0
    uplevel #0 {
        set tool_i "0"
    set next_tool_i "0"
        set 5axis 0
        }

set tool_numbers ""

}


#=============================================================
proc PB_CMD_Init_vars_OLD { } {
#=============================================================
global n time_v time_o time_full sum_all_time time_sidecut

global cut_time rapid_time
set sum_all_time 0

global sum_all_time_rapid
set sum_all_time_rapid 0

global not_use
set not_use 0

global machine_time
set machine_time 0

for {set n 0} {$n<99} {incr n} {
set time_v($n) 0
set time_o($n) 0
set rapid_time($n) 0
set time_sidecut($n) 0
set time_full($n) 0
set cut_time($n) 0
}

global nomer_tool_spisok
set nomer_tool_spisok 0


global time_smen
set time_smen 0



global mom_warning_info
set mom_warning_info ""

global mom_prev_out_angle_pos mom_out_angle_pos
set mom_prev_out_angle_pos(0) 0
set mom_prev_out_angle_pos(1) 0
set mom_out_angle_pos(0) 0
set mom_out_angle_pos(1) 0

global mom_cycle_status
set mom_cycle_status OFF

global nomer_cycla
set nomer_cycla 0

global mom_prefun
set mom_prefun 0

global mom_5axis_obr
set mom_5axis_obr 0



global mom_prev_pos
set mom_prev_pos(3) 0
set mom_prev_pos(4) 0

global pervii_perexod
set pervii_perexod 1

global smena_instr
set smena_instr 0


global zapret_GOHOME
set zapret_GOHOME 0

global summa_time
set summa_time 0

global M_nol_v_nachale
set M_nol_v_nachale 1

global M_nol_flag
set M_nol_flag 0

global kor_rad
set kor_rad 0

#########     Версия постпроцессора     ############
global mom_definition_file_name
global post_version

set post_version  [string range $mom_definition_file_name [expr [string last "_V" $mom_definition_file_name] + 2] [expr [string last ".def" $mom_definition_file_name] - 1]]

##########################################
global OTKL_TOOL_VAR
set OTKL_TOOL_VAR 0

##########################################
global 4th_axis_limit
set 4th_axis_limit   "0"
}


#=============================================================
proc PB_CMD_LINEAR_MOVE_FOR_CUTCOM { } {
#============================================================
PB_CMD_XXX_LINEAR_MOVE_FOR_CUTCOM
}


#=============================================================
proc PB_CMD_LINEAR_MOVE_INCR_MODE { } {
#=============================================================
global isincr increment_mode
global mom_rotary_delta_4th mom_rotary_direction_4th
global mom_rotary_delta_5th mom_rotary_direction_5th

if {$increment_mode==1} {

    MOM_incremental $isincr X Y Z fourth_axis fifth_axis
    MOM_enable_address X Y Z fourth_axis_5x fifth_axis_5x
    MOM_do_template LINEAR_MOVE_INCR_MODE

}

if {0} {
    MOM_output_literal " "
    MOM_output_literal "mom_rotary_delta_4th: $mom_rotary_delta_4th"
    MOM_output_literal "mom_rotary_direction_4th: $mom_rotary_direction_4th"
    MOM_output_literal "mom_rotary_delta_5th: $mom_rotary_delta_5th"
    MOM_output_literal "mom_rotary_direction_5th: $mom_rotary_direction_5th"
    MOM_output_literal " "
}
}


#=============================================================
proc PB_CMD_M1_OUT { } {
#=============================================================
global mom_out_angle_pos
global os_B_out_v_konce
global os_C_out_v_konce
global mom_nxt_out_angle_pos

MOM_output_literal "mom_out_angle_pos(0) $mom_nxt_out_angle_pos(0)"
MOM_output_literal "mom_out_angle_pos(1) $mom_nxt_out_angle_pos(1)"

if {![EQ_is_equal $os_B_out_v_konce $mom_out_angle_pos(0)] || ![EQ_is_equal $os_C_out_v_konce $mom_out_angle_pos(1)]} {
 MOM_output_literal "M1"
}
}


#=============================================================
proc PB_CMD_MACHINE_PARAMETERS { } {
#=============================================================
#Имя постпроцессора и s/n
global mom_definition_file_name
global machine
global serial_number_machine

######## Автоматический вывод имени постпроцессора
set machine [string range $mom_definition_file_name [expr [string last "\\" $mom_definition_file_name] +1] [expr [string first "\.def" $mom_definition_file_name] -1]]

# Серийный номер станка
set serial_number_machine "D.1009025.001"


#Параметры станка
global m_x
global m_y_max
global m_y_min
global m_y_si
global m_z
global S_max_turn
global S_max_mill
global MasterSpindle

# Выбор шпинделя (1-основной, 2-контр. шпиндель)
set MasterSpindle 1

###   Максимальная частота вращения
set S_max_turn(1)             "3000" ; # Шпиндель 1
set S_max_turn(2)             "4000" ; # Шпиндель 2
set S_max_mill             "8000"
###   Максимальная подача рабочего хода
set mom_kin_max_fpm   "15000"

###   Концевики и точка смены инструмента для маневрирования

set m_x -350.0
set m_y_max 320.0
set m_y_min -500.0
set m_y_si 320.0
set m_z 700.0

###  Вывод инструмента по имени или по номеру
#   1 - вывод по номеру инструмента
#   0 - вывод по имени инструмента
global output_tool_change_number
set output_tool_change_number 1

}


#=============================================================
proc PB_CMD_MACHINE_TIME_CUTTING_TIME { } {
#=============================================================
### Процедура формирует массив cut_time , содержащий время "с резанием" (на рабочей подаче) для каждого инструмента

global mom_toolpath_cutting_time nomer_tool_spisok cut_time
set cut_time($nomer_tool_spisok) [expr $cut_time($nomer_tool_spisok) +  $mom_toolpath_cutting_time]
}


#=============================================================
proc PB_CMD_MACHINE_TIME_ENGAGE_TIME { } {
#=============================================================
global mom_event_time time_v nomer_tool_spisok

set time_v($nomer_tool_spisok) [expr $time_v($nomer_tool_spisok) + $mom_event_time]
}


#=============================================================
proc PB_CMD_MACHINE_TIME_RAPID_TIME { } {
#=============================================================
global mom_event_time nomer_tool_spisok mom_motion_type rapid_time

if {$mom_motion_type=="RAPID" || $mom_motion_type=="APPROACH" || $mom_motion_type=="DEPARTURE" || $mom_motion_type=="RETURN" || $mom_motion_type=="TRAVERSAL" || $mom_motion_type=="GOHOME" || $mom_motion_type=="FROM" } {
set rapid_time($nomer_tool_spisok) [expr $rapid_time($nomer_tool_spisok) + $mom_event_time]
}
}


#=============================================================
proc PB_CMD_MACHINE_TIME_RASCHET { } {
#=============================================================
#========================== ПОДСЧЕТ ВРЕМЕНИ ==================================

global sum_all_time m_time_tool_list
global sum_all_time_rapid cut_time rapid_time
global mom_kin_tool_change_time count_toolchange time_smen machine_time

# sum_all_time несет в себе время - сумма массива cut_time (время резания для всей программы)
# sum_all_time_rapid несет в себе время - сумма массива rapid_time (время быстрых перемещений для всей программы)
# mom_kin_tool_change_time - время смены инструмента
# time_smen - время смены инструментов для всей программы, мин

# machine_time - Общее машинное время

for {set n 0} {$n < [llength $m_time_tool_list]} {incr n} {
    set sum_all_time [expr $cut_time($n) + $sum_all_time]
    set sum_all_time_rapid [expr $rapid_time($n) + $sum_all_time_rapid]
}
set time_smen [expr $count_toolchange * $mom_kin_tool_change_time * 0.0166666]
set machine_time [expr $sum_all_time + $sum_all_time_rapid + $time_smen ]
}


#=============================================================
proc PB_CMD_MACHINE_TIME_RETRACT_TIME { } {
#=============================================================
global mom_event_time mom_tool_use mom_tool_number eng_time mom_tool_number mom_tool_name
global time_o
global nomer_tool_spisok

set time_o($nomer_tool_spisok) [expr $time_o($nomer_tool_spisok) + $mom_event_time]
}


#=============================================================
proc PB_CMD_MACHINE_TIME_TOOL_LIST { } {
#=============================================================
global n_tool
global mom_tool_name m_time_tool_list
global nomer_tool_spisok

# using_tool - переменная флажок
# m_time_tool_list - список имен используемого инструмента
# nomer_tool_spisok - порядковый номер инструмента их списка. Первый инструмент
# списка иметт порядковый номер 0.
set using_tool 0
for { set nn 0 } { $nn < [expr [llength $m_time_tool_list]+1]} {incr nn} {
    if {$mom_tool_name == [lindex $m_time_tool_list $nn]} {
    set using_tool 1
    set nomer_tool_spisok $nn
    break
    }
}

if {$using_tool==0} {
    set nomer_tool_spisok [llength $m_time_tool_list]
    set m_time_tool_list [append m_time_tool_list " " $mom_tool_name]
}

### подсчет общего количества смен инструментов в обработке
}


#=============================================================
proc PB_CMD_MESSAGE_KOR_NA_RAD { } {
#=============================================================
global kor_rad mom_post_in_simulation

if {[info exists mom_post_in_simulation] && ($mom_post_in_simulation == "CSE" )} {
set kor_rad 0
                }

if { $kor_rad == 1 } {
    set return_value  [MOM_display_message "В программе задана коррекция по кромке инструмента. В таблице инструмента, на стойке станка, необходимо внести значения радиуса инструмента.
Для продолжения вывода УП нажмите «Ок», для прерывания нажмите «Выход».
" "ВНИМАНИЕ: Задана коррекция по кромке инструмента!!!" "Q" "Exit" "OK"]
    set vivod_prervan $return_value
    if {$return_value == 1} {
        set mom_warning_info "Вывод УП прерван пользователем. "
            MOM_output_to_listing_device $mom_warning_info
            MOM_abort "Вывод УП прерван пользователем."
    }
}
}


#=============================================================
proc PB_CMD_MOM_clamp { } {
#=============================================================
# Default handler for UDE MOM_clamp
# - Do not attach it to any event!
#

  global mom_clamp_axis mom_clamp_status mom_sys_auto_clamp

   if { ![string compare "AUTO" $mom_clamp_axis] } {

      if { ![string compare "ON" $mom_clamp_status] } {
         set mom_sys_auto_clamp "ON"
      } elseif { ![string compare "OFF" $mom_clamp_status] } {
         set mom_sys_auto_clamp "OFF"
      }

   } else {

      CATCH_WARNING "$mom_clamp_axis not handled in current implementation!"
   }
}


#=============================================================
proc PB_CMD_MOM_insert { } {
#=============================================================
# Default handler for UDE MOM_insert
# - Do not attach it to any event!
#
# This procedure is executed when the Insert command is activated.
#
   global mom_Instruction
   MOM_output_literal "$mom_Instruction"
}


#=============================================================
proc PB_CMD_MOM_lock_axis { } {
#=============================================================
# Default handler for UDE MOM_lock_axis
# - Do not attach it to any event!
#

  global mom_sys_lock_value mom_sys_lock_plane
  global mom_sys_lock_axis mom_sys_lock_status

   set status [SET_LOCK axis plane value]
   if { ![string compare "error" $status] } {
      MOM_catch_warning
      set mom_sys_lock_status OFF
   } else {
      set mom_sys_lock_status $status
      if { [string compare "OFF" $status] } {
         set mom_sys_lock_axis $axis
         set mom_sys_lock_plane $plane
         set mom_sys_lock_value $value

         LOCK_AXIS_INITIALIZE
      }
   }
}


#=============================================================
proc PB_CMD_MOM_operator_message { } {
#=============================================================
return
# Default handler for UDE MOM_operator_message
# - Do not attach it to any event!
#
# This procedure is executed when the Operator Message command is activated.
#
   global mom_operator_message mom_operator_message_defined
   global mom_operator_message_status
   global ptp_file_name group_output_file mom_group_name
   global mom_sys_commentary_output
   global mom_sys_control_in
   global mom_sys_control_out
   global mom_sys_ptp_output

   if { [info exists mom_operator_message_defined] } {
      if { $mom_operator_message_defined == 0 } {
return
      }
   }

   if { [string compare "ON" $mom_operator_message] && [string compare "OFF" $mom_operator_message] } {

      set brac_start [string first \( $mom_operator_message]
      set brac_end   [string last \) $mom_operator_message]

      if { $brac_start != 0 } {
         set text_string "("
      } else {
         set text_string ""
      }

      append text_string $mom_operator_message

      if { $brac_end != [expr [string length $mom_operator_message] - 1] } {
         append text_string ")"
      }

      MOM_close_output_file   $ptp_file_name

      if { [info exists mom_group_name] } {
         if { [info exists group_output_file($mom_group_name)] } {
            MOM_close_output_file $group_output_file($mom_group_name)
         }
      }

      MOM_output_literal      $text_string

      if { ![string compare "ON" $mom_sys_ptp_output] } {
         MOM_open_output_file    $ptp_file_name
      }

      if { [info exists mom_group_name] } {
         if { [info exists group_output_file($mom_group_name)] } {
            MOM_open_output_file $group_output_file($mom_group_name)
         }
      }

      set need_commentary $mom_sys_commentary_output
      set mom_sys_commentary_output OFF
      regsub -all {[)]} $text_string $mom_sys_control_in text_string
      regsub -all {[(]} $text_string $mom_sys_control_out text_string

      MOM_output_literal $text_string

      set mom_sys_commentary_output $need_commentary

   } else {
      set mom_operator_message_status $mom_operator_message
   }

}


#=============================================================
proc PB_CMD_MOM_operator_message_new { } {
#============================================================
PB_CMD_XXX_MOM_operator_message_new
}


#=============================================================
proc PB_CMD_MOM_opskip_off { } {
#=============================================================
# Default handler for UDE MOM_opskip_off
# - Do not attach it to any event!
#
# This procedure is executed when the Optional skip command is activated.
#
   global mom_sys_opskip_block_leader
   MOM_set_line_leader off  $mom_sys_opskip_block_leader
}


#=============================================================
proc PB_CMD_MOM_opskip_on { } {
#=============================================================
# Default handler for UDE MOM_opskip_on
# - Do not attach it to any event!
#
# This procedure is executed when the Optional skip command is activated.
#
   global mom_sys_opskip_block_leader
   MOM_set_line_leader always  $mom_sys_opskip_block_leader
}


#=============================================================
proc PB_CMD_MOM_pprint { } {
#=============================================================
# Default handler for UDE MOM_pprint
# - Do not attach it to any event!
#
# This procedure is executed when the PPrint command is activated.
#
   global mom_pprint_defined

   if { [info exists mom_pprint_defined] } {
      if { $mom_pprint_defined == 0 } {
return
      }
   }

   PPRINT_OUTPUT
}


#=============================================================
proc PB_CMD_MOM_rotate { } {
#============================================================
PB_CMD_XXX_MOM_rotate
}


#=============================================================
proc PB_CMD_MOM_text { } {
#=============================================================
# Default handler for UDE MOM_text
# - Do not attach it to any event!
#
# This procedure is executed when the Text command is activated.
#
   global mom_user_defined_text mom_record_fields
   global mom_sys_control_out mom_sys_control_in
   global mom_record_text mom_pprint set mom_Instruction mom_operator_message
   global mom_pprint_defined mom_operator_message_defined

   switch $mom_record_fields(0) {
   "PPRINT"
         {
           set mom_pprint_defined 1
           set mom_pprint $mom_record_text
           MOM_pprint
         }
   "INSERT"
         {
           set mom_Instruction $mom_record_text
           MOM_insert
         }
   "DISPLY"
         {
           set mom_operator_message_defined 1
           set mom_operator_message $mom_record_text
           MOM_operator_message
         }
   default
         {
           if {[info exists mom_user_defined_text]} {
             MOM_output_literal "${mom_sys_control_out}${mom_user_defined_text}${mom_sys_control_in}"
           }
         }
   }
}


#=============================================================
proc PB_CMD_MOVE { } {
#=============================================================
global mom_feed_approach_unit
global mom_feed_approach_value
global mom_feed_cut_unit
global mom_feed_cut_value
global mom_feed_departure_unit
global mom_feed_departure_value
global mom_feed_engage_unit
global mom_feed_engage_value
global mom_feed_first_cut_unit
global mom_feed_first_cut_value
global mom_feed_per_tooth
global mom_feed_rapid_unit
global mom_feed_rapid_value
global mom_feed_rate
global mom_feed_rate_dpm
global mom_feed_rate_mode
global mom_feed_rate_number
global mom_feed_rate_output_mode
global mom_feed_rate_per_rev
global mom_feed_retract_unit
global mom_feed_retract_value
global mom_feed_return_unit
global mom_feed_return_value
global mom_feed_set_mode
global mom_feed_stepover_unit
global mom_feed_stepover_value
global mom_feed_traversal_unit
global mom_feed_traversal_value
global mom_kin_max_dpm
global mom_kin_max_frn
global mom_kin_max_ipm
global mom_kin_max_ipr
global mom_kin_min_arc_radius
global mom_kin_min_dpm
global mom_kin_min_frn
global mom_kin_min_ipm
global mom_kin_min_ipr
global mom_programmed_feed_rate
global mom_sys_contour_feed_mode
global mom_sys_delay_param
global mom_sys_feed_param
global mom_sys_feed_rate_mode_code
global mom_sys_frn_factor
global mom_sys_rapid_feed_mode
global mom_motion_type
global last_motion_type
global feed_variable mom_feed_var_flag
global mom_motion_event
global cut_feed_var
global engage_feed_var
global approach_feed_var
global firstcut_feed_var
global retract_feed_var
global return_feed_var
global rapid_feed_var
global stepover_feed_var
global retract_feed_var
global departure_feed_var
global mom_SVH_850_A_axis_limit

if {[info exists mom_SVH_850_A_axis_limit] && $mom_SVH_850_A_axis_limit == "ACTIVE"} {

    if {$last_motion_type != $mom_motion_type} {

        switch $mom_motion_type {
            CUT            {set feed_variable $cut_feed_var}
            CYCLE            {set feed_variable $cut_feed_var}
            ENGAGE            {set feed_variable $engage_feed_var}
            APPROACH        {set feed_variable $approach_feed_var}
            FIRSTCUT        {set feed_variable $firstcut_feed_var}
            RETRACT            {set feed_variable $retract_feed_var}
            RETURN            {set feed_variable $return_feed_var}
            RAPID            {set feed_variable $rapid_feed_var}
            STEPOVER        {set feed_variable $stepover_feed_var}
            DEPARTURE        {set feed_variable $departure_feed_var}
            default         {set feed_variable $cut_feed_var}
            }
    }
switch $mom_motion_event {
    #linear_move            {MOM_do_template linear_move_feed_var}
    #circular_move            {MOM_do_template circular_move_feed_var}
    helix_move            {MOM_do_template helix_move_feed_var}
}

} else {
    switch $mom_motion_event {
        #linear_move        {MOM_do_template linear_move}
        #circular_move        {MOM_do_template circular_move}
        helix_move        {MOM_do_template helix_move}
    }
}

set last_motion_type $mom_motion_type
}


#=============================================================
proc PB_CMD_Makro_perenos_OFF { } {
#=============================================================
global INIT_OS_B_C mom_oper_geom
global os_B_out_v_konce os_C_out_v_konce
global mom_out_angle_pos

if {$INIT_OS_B_C == "ON" && ![string match "*CENTER" $mom_oper_geom]} {
    MOM_output_literal "G52 X0 Y0 Z0"
}



}


#=============================================================
proc PB_CMD_OPERATION_END_NAME_OUTPUT { } {
#=============================================================
global mom_5axis_obr
global mom_rotate_axis_type mom_rotation_angle
global mom_next_oper_has_tool_change mom_current_oper_is_last_oper_in_program
global vivod_D200 INIT_OS_A INIT_OS_B_C
global mom_contour_control mom_control_level contour_control
global end_rotation_value EQ_is_zero
global mom_sys_leader cutcom_trailer vivod_X_cutcom vivod_Y_cutcom
global probing_operation
global os_B_out_v_konce
global os_C_out_v_konce
global mom_out_angle_pos
global a_zero_name
global mom_nxt_out_angle_pos
global mom_kin_read_ahead_next_motion

global adaptiv_flag
set adaptiv_flag 1

global 3D_comp_s_rad_z
set 3D_comp_s_rad_z 0

PB_CMD_ADAPTIVE_ROUGH_OUT_CYCLE

if {$vivod_Y_cutcom == 1} {
    set mom_sys_leader(Y) "Y"
    set cutcom_trailer ""
    set vivod_Y_cutcom 0
    MOM_enable_address G_cutcom
}

if {$vivod_D200 == 1} {
    MOM_output_literal "#13400=0.0"
    set vivod_D200 0
}

if {$mom_5axis_obr == 1} {
    MOM_disable_address fourth_axis fifth_axis
    #PB_CMD_Clamp_B
}


if {$contour_control == 1} {
    MOM_output_literal "G5.1 Q0"
    set contour_control 0
}
if {$mom_5axis_obr == 0} {
    PB_CMD_Makro_perenos_OFF
    PB_CMD_CycleDrillByMeasOutEnd
}

set os_B_out_v_konce $mom_out_angle_pos(0)
set os_C_out_v_konce $mom_out_angle_pos(1)

set mom_rotate_axis_type "AAXIS"
set mom_rotation_mode "ABSOLUTE"
set mom_rotation_direction "CLW"
set mom_rotation_angle 0
MOM_rotate

RenOff
if {$mom_current_oper_is_last_oper_in_program == "YES"} {

    #if {$probing_operation == "YES"} {MOM_output_literal "M83 (RENISHAW OFF)"}
    #PB_CMD_COOLANT_OFF
    #MOM_output_literal "M09"
    MOM_output_literal "M5"
    global prev_spindle_rpm
    set prev_spindle_rpm 0
    PB_CMD_Otskok_END_POS

    #if {$mom_5axis_obr == 0} {PB_CMD_Makro_perenos_OFF}

    if {$INIT_OS_B_C == "ON"} {
        if [EQ_is_zero $end_rotation_value] {
            set end_rotation_value "0"
        } else {
            set end_rotation_value [string trimright [format "%.3f" $end_rotation_value] "0"]
        }

        MOM_output_literal "G${a_zero_name} G0 G90 A${end_rotation_value}"

        #MOM_output_literal "G0C0"
        #PB_CMD_Clamp_B
        #PB_CMD_Clamp_C
    }
} else {
    if {$mom_next_oper_has_tool_change == "YES"} {
        #if {$probing_operation == "YES"} {MOM_output_literal "M83 (RENISHAW OFF)"}
        #MOM_coolant_off
        #PB_CMD_COOLANT_OFF
        #SPINDLE_OFF
        MOM_spindle_off
        MOM_output_literal "G90 G0 G53 Z0"

    }

    MOM_output_literal "M1"
    MOM_set_seq_off
    MOM_output_literal " "
}

global mom_cycle_status
set mom_cycle_status OFF

global nomer_cycla
set nomer_cycla 0

global razvorot_in_operation
set razvorot_in_operation 0

MOM_disable_address D

PB_CMD_COOLANT_INIT_OPER_END

global first_move_status
set first_move_status 1


3D_cut_initVarEndPath


}


#=============================================================
proc PB_CMD_OPERATION_START_NAME_OUTPUT { } {
#=============================================================
global mom_operation_name

MOM_output_literal "(START OPERATION: $mom_operation_name)"
}


#=============================================================
proc PB_CMD_OPREDELENIE_CUTCOM { } {
#=============================================================
#####################ISV###################
global mom_cutter_data_output_indicator mom_cutcom_type Cut_ISV
global mom_post_in_simulation mom_multi_channel_mode mom_postprocessing_mode process_type mom_kin_helical_arc_output_mode
global kor_rad

if {$Cut_ISV == 0} {
set Cut_ISV 1
#if {!([info exists mom_postprocessing_mode] && $mom_postprocessing_mode==1) && ([info exists mom_multi_channel_mode] && $mom_multi_channel_mode==1)} {
#      set process_type "1pre"
#       }
if {[info exists mom_cutcom_type] && ($mom_cutcom_type == 1 || $mom_cutcom_type == 2) && [info exists mom_cutter_data_output_indicator] && ($mom_cutter_data_output_indicator == 0)} {
 # if {[info exists mom_post_in_simulation] && ($mom_post_in_simulation == "CSE" || ($mom_post_in_simulation == "SYN" && [info exists process_type] && $process_type == "1pre"))} {
        MOM_output_literal "(Programma_na_centr_instrumenta)"
     #  }
}
if {[info exists mom_cutcom_type] && ($mom_cutcom_type == 1 || $mom_cutcom_type == 2) && [info exists mom_cutter_data_output_indicator] && ($mom_cutter_data_output_indicator == 1)} {
#  if {[info exists mom_post_in_simulation] && ($mom_post_in_simulation == "CSE" || ($mom_post_in_simulation == "SYN" && [info exists process_type] && $process_type == "1pre"))} {
        MOM_output_literal "(Programma_na_contur_detali)"
        set kor_rad 1
#       }
}
}
}


#=============================================================
proc PB_CMD_OPREDELENIE_FEED { } {
#=============================================================
global mom_feed_cut_unit
global cycle_flag

if {$cycle_flag == 0} {
    if {$mom_feed_cut_unit == "mmpr"} {
        MOM_output_literal "G95"
    } elseif {$mom_feed_cut_unit == "mmpm"} {
        MOM_output_literal "G94"
    }
MOM_force once F_user
}
}


#=============================================================
proc PB_CMD_OTKL_TOOL_VAR { } {
#=============================================================
global mom_SVH_850_OTKL_TOOL_VAR OTKL_TOOL_VAR
set OTKL_TOOL_VAR [string range $mom_SVH_850_OTKL_TOOL_VAR 0 0]
}


#=============================================================
proc PB_CMD_OTSKOK_PERETD_SMENOY { } {
#=============================================================


global pervii_perexod
if {$pervii_perexod != 1} {
    #SPINDLE_OFF
    MOM_output_literal "G90 G0 G53 Z0.0"
    #MOM_output_literal "G90 G0 G53 Y0.0"
    #MOM_output_literal "G90 G0 G53 X-800.0"
}
}


#=============================================================
proc PB_CMD_OTSKOK_POSLE_SMENI { } {
#=============================================================
MOM_output_literal "G90 G0 G53 Z0.0"


}


#=============================================================
proc PB_CMD_OTSKOK_V_NACHALE_PEREHODA { } {
#=============================================================
global otvody_bezopasnosti smena_instr smena_nulya
global mom_out_angle_pos mom_prev_out_angle_pos
global EQ_is_equal


if {$smena_instr == 0 && ($smena_nulya == 1 || ![EQ_is_equal $mom_prev_out_angle_pos(0) $mom_out_angle_pos(0)] || ![EQ_is_equal $mom_prev_out_angle_pos(1) $mom_out_angle_pos(1)])} {
    MOM_output_literal "G90 G0 G53 Z0.0"
    #if {$smena_instr == 0} {
       # MOM_output_literal "G90 G0 G53 X-800."
   # }
    #MOM_force once G_adjust H
}



}


#=============================================================
proc PB_CMD_OUTPUT_MODE { } {
#=============================================================
global mode_5_axis mom_tool_axis
global mom_operation_type
global mom_operation_name
global mom_kin_machine_type
global mom_kin_4th_axis_plane
global mom_kin_5th_axis_plane
global mom_kin_4th_axis_max_limit
global mom_kin_4th_axis_min_limit
global mom_kin_5th_axis_max_limit
global mom_kin_5th_axis_min_limit
global mom_kin_4th_axis_plane
global mom_kin_5th_axis_plane
global mom_kin_4th_axis_vector
global mom_kin_5th_axis_vector
global mom_kin_4th_axis_type
global mom_kin_5th_axis_type
global mom_kin_arc_output_mode
global mom_kin_helical_arc_output_mode
global B_axis_ude_min
global B_axis_ude_max
global C_axis
global 4th_axis_limit
global mom_lintol_status mom_kin_linearization_tol
global isincr increment_mode


if {[string match "Variable-axis*" $mom_operation_type ] || [string match "Sequential Mill*" $mom_operation_type ]  || [string match "Generic Motion*" $mom_operation_type ]} {

    set isincr ON
    set increment_mode 1

    #set isincr OFF
    #set increment_mode 0

    set mode_5_axis 1
    set mom_kin_machine_type                 "5_axis_dual_table"
    set mom_kin_spindle_axis(0)              "0"
    set mom_kin_spindle_axis(1)              "0"
    set mom_kin_spindle_axis(2)              "1"

    set mom_kin_5th_axis_min_limit           "0"
    set mom_kin_5th_axis_max_limit           "360"

###################################################################
    if { $4th_axis_limit == 0} {
    set mom_kin_4th_axis_min_limit           "0"
    set mom_kin_4th_axis_max_limit           "109"
    } else {
    set mom_kin_4th_axis_min_limit           "-109"
    set mom_kin_4th_axis_max_limit           "0"
    }
##################################################################

    set mom_kin_4th_axis_type                "Table"
    set mom_kin_4th_axis_plane               "YZ"
    set mom_kin_4th_axis_vector(0)           "1"
    set mom_kin_4th_axis_vector(1)           "0"
    set mom_kin_4th_axis_vector(2)           "0"
    set mom_kin_5th_axis_type                "Table"
    set mom_kin_5th_axis_plane               "XY"
    set mom_kin_5th_axis_vector(0)           "0"
    set mom_kin_5th_axis_vector(1)           "0"
    set mom_kin_5th_axis_vector(2)           "1"
    set mom_kin_arc_output_mode              "LINEAR"
    set mom_kin_helical_arc_output_mode      "LINEAR"

    MOM_reload_kinematics
    set mom_lintol_status                    "ON"
    set mom_kin_linearization_tol 0.0001
    MOM_lintol

} else {

    set isincr OFF
    set increment_mode 0

    set mode_5_axis 0
    set mom_kin_machine_type                 "5_axis_dual_table"
    set mom_kin_spindle_axis(0)              "0"
    set mom_kin_spindle_axis(1)              "0"
    set mom_kin_spindle_axis(2)              "1"
###################################################################
    if { $4th_axis_limit == 0} {
    set mom_kin_4th_axis_min_limit           "0"
    set mom_kin_4th_axis_max_limit           "109"
    } else {
    set mom_kin_4th_axis_min_limit           "-109"
    set mom_kin_4th_axis_max_limit           "0"
    }
##################################################################
    set mom_kin_4th_axis_type               "Table"
    set mom_kin_4th_axis_plane              "YZ"
    set mom_kin_4th_axis_vector(0)          "1"
    set mom_kin_4th_axis_vector(1)          "0"
    set mom_kin_4th_axis_vector(2)          "0"

    set mom_kin_5th_axis_type               "Table"
    set mom_kin_5th_axis_plane              "XY"
    set mom_kin_5th_axis_vector(0)          "0"
    set mom_kin_5th_axis_vector(1)          "0"
    set mom_kin_5th_axis_vector(2)          "1"
    set mom_kin_arc_output_mode             "FULL_CIRCLE"
    set mom_kin_helical_arc_output_mode     "FULL_CIRCLE"
}

MOM_reload_kinematics

global pervii_perexod
if {$pervii_perexod==0} {
   PB_CMD_SET_WCS
   MOM_do_template fixture_offset
}
}


#=============================================================
proc PB_CMD_OUTPUT_SUBPROG_P4300 { } {
#=============================================================
MOM_output_literal "(-------- PODPROGRAMMA KORR. NA DLINU ----------)"
MOM_output_literal ":4300"
MOM_output_literal "IF \[#11 LT 100\] GOTO 999999"
MOM_output_literal "#3000 = 1 (NOMER INSTRUMENTA > 100 NE DOPUSTIM !)"
MOM_output_literal "N999999"
MOM_output_literal "#650 = 3400 + #11"
MOM_output_literal "#660 = 2000 + #11"
MOM_output_literal "#670 = #\[#660\] + #\[#650\]"
MOM_output_literal "#2099 = #670"
MOM_output_literal "M99"
MOM_output_literal "(----------------------------------------------)"
}


#=============================================================
proc PB_CMD_Opstop { } {
#=============================================================
MOM_output_literal "G90 G0 G53 Z0.0"

global mom_opstop_text
if [info exists mom_opstop_text] {
    MOM_output_literal "M1 ($mom_opstop_text)"
    unset mom_opstop_text
} else {
    MOM_output_literal "M1"
}
}


#=============================================================
proc PB_CMD_Otskok_END_POS { } {
#=============================================================
MOM_output_literal "G90 G0 G53 Z0"
MOM_output_literal "G91 G28 Y0"
#MOM_output_literal "G90 G0 G53 Y0.0"
MOM_output_literal "G90 G0 G53 X400.0"

}


#=============================================================
proc PB_CMD_Otskok_START_POS { } {
#=============================================================
MOM_output_literal "G90 G0 G53 Z0"
#MOM_output_literal "G90 G0 G53 Y0.0"
#MOM_output_literal "G90 G0 G53 X-800.0"

PB_CMD_set_zero
#MOM_force once zero_offset
#MOM_do_template START_MOTION_OFFSET
MOM_set_seq_off
MOM_output_literal " "
}


#=============================================================
proc PB_CMD_Otskok_Z_HOME { } {
#=============================================================
MOM_output_literal "G90 G0 G53 Z0.0"

}


#=============================================================
proc PB_CMD_Out_linear_move { } {
#=============================================================

Vivod_3d_cut


}


#=============================================================
proc PB_CMD_PEREHOD_BEZ_OTVODOV { } {
#=============================================================
global perehod_bez_otvodov_vypolnen
    MOM_output_literal "M129"
    MOM_output_literal "G69"

    MOM_output_literal "M128 G43.4"
    MOM_force once X Y Z fourth_axis fifth_axis
    MOM_do_template GOTO_XYZBC

#MOM_output_literal "M0"
MOM_output_literal "(********* VNIMANIYE!!! OPASNOYE DVIZHENIYE !!! *********)"
MOM_do_template linear_move_perehod
MOM_output_literal "(********************************************************)"

set perehod_bez_otvodov_vypolnen 1
}


#=============================================================
proc PB_CMD_PODHOD_3_PLUS_2 { } {
#=============================================================
global mode_5_axis smena_instr pervoe_perem
global M_nol_v_nachale
global mom_out_angle_pos
global mom_tool_adjust_register

if {$mode_5_axis==0} {
    if {[EQ_is_zero $mom_out_angle_pos(0)] && [EQ_is_zero $mom_out_angle_pos(1)] } {

    MOM_output_literal "M129"
    MOM_output_literal "G69"
    MOM_force once fourth_axis fifth_axis
    MOM_do_template ROTATE_BC
    MOM_output_literal "G65 P4300 H$mom_tool_adjust_register"
    MOM_output_literal "G43 H99"
    #MOM_output_literal "M13 M35"
    #MOM_output_literal "M128 G43.4"

    MOM_force once X Y
    MOM_do_template GOTO_XY
    MOM_force once Z
    MOM_do_template GOTO_Z
    #MOM_output_literal "M129"
    #MOM_output_literal "M12 M34"

} else {
    MOM_output_literal "G69"
    MOM_force once fourth_axis fifth_axis
    MOM_do_template ROTATE_BC
    MOM_output_literal "G65 P4300 H$mom_tool_adjust_register"
    MOM_output_literal "G43 H99"
    MOM_output_literal "M128"
    MOM_force once X Y
    MOM_do_template GOTO_XY
    MOM_force once Z
    MOM_do_template GOTO_Z
    MOM_output_literal "M129"

    PB_CMD_WCS_ROTATE

    MOM_force once X Y
    MOM_do_template RAPID_POS_XY
    MOM_force once Z
    MOM_do_template RAPID_POS_Z
}
MOM_force once F
}
}


#=============================================================
proc PB_CMD_PREFUN { } {
#=============================================================
global mom_prefun
global mom_5axis_obr
global mom_tool_axis tool_axis_in_oper

if {$mom_prefun == 3} {set mom_prefun 5}

switch $mom_prefun {
###< Prefun5, операции 3X преобразуются в 5X и наоборот >###
    "5" {
        if {$mom_5axis_obr == 0} {
            set mom_5axis_obr 1
        } else {
            set mom_5axis_obr 0
        }
        set tool_axis_in_oper(0) $mom_tool_axis(0)
        set tool_axis_in_oper(1) $mom_tool_axis(1)
        set tool_axis_in_oper(2) $mom_tool_axis(2)
    }
###< По умолчанию выводится G-код со значением >###
    default {
        MOM_output_literal "G$mom_prefun"
    }
}

}


#=============================================================
proc PB_CMD_PREFUN5_CHECK_TOOL_AXIS_IN_OPER { } {
#=============================================================
    ###< Version 1 от 19.11.2020 >###
    ###< Prefun5. ПРОВЕРКА ИЗМЕНЕНИЯ ВЕКТОРА ОСИ ИНСРУМЕНТА ВНУТРИ ОПЕРАЦИИ >###
    ###< Для активации данной процедуры требуется: >###
    ###< 1) Активировать процедуру PB_CMD_PREFUN>###
    ###< 2) Скопировать название процедуры PB_CMD_PREFUN5_CHECK_TOOL_AXIS_IN_OPER в процедуру PB_CMD_before_motion >###

global mom_operation_name mom_warning_info
global mom_5axis_obr mom_prefun
global mom_tool_axis tool_axis_in_oper
    ###<Выход, если не применяется Prefun5 >###
if {![info exists mom_prefun] || ![info exists tool_axis_in_oper]} {return}

if {$mom_prefun != 5} {return}

if {![EQ_is_equal $tool_axis_in_oper(0) $mom_tool_axis(0)] || ![EQ_is_equal $tool_axis_in_oper(1) $mom_tool_axis(1)] || ![EQ_is_equal $tool_axis_in_oper(2) $mom_tool_axis(2)]} {
    set mom_warning_info "В операции \"$mom_operation_name\" изменяется вектор направления оси инструмента и используется Prefun5!!!"
    append mom_warning_info "\nPrefun5 (Событие пользователя \"Prefun\" со значением 5) позволяется вывести операцию"
    append mom_warning_info "\nс переменным вектором оси инструмента в формате операции с постоянным вектором оси инструмента и наоборот."
    append mom_warning_info "\nПри изменение формата вывода операции не допускается изменение вектора оси инструмента внутри операции."
    append mom_warning_info "\nТребуется переписать обработку чтобы вектор оси инструмента оставался постоянным."
    append mom_warning_info "\nили отказаться от использования Prefun5."
    MOM_output_to_listing_device $mom_warning_info
    MOM_abort "ERROR PREFUN5 CHANGE TOOL AXIS IN OPERATION!!!"
}

}


#=============================================================
proc PB_CMD_PRESELECT_TOOL { } {
#=============================================================
global mom_next_tool_status
global mom_post_in_simulation

if {$mom_post_in_simulation=="CSE"} {return}
if {[info exists mom_next_tool_status] && $mom_next_tool_status == "NEXT"} {
    MOM_do_template Tool_preselect
}

}


#=============================================================
proc PB_CMD_PROBE_ELEMENT { } {
#============================================================
PB_CMD_XXX_PROBE_ELEMENT
}


#=============================================================
proc PB_CMD_PROBE_ELEMENT_1 { } {
#============================================================
PB_CMD_XXX_PROBE_ELEMENT_1
}


#=============================================================
proc PB_CMD_PROBE_INIT_PROC { } {
#============================================================
PB_CMD_XXX_PROBE_INIT_PROC
}


#=============================================================
proc PB_CMD_PROBE_INIT_START_OF_PART { } {
#============================================================
PB_CMD_XXX_PROBE_INIT_START_OF_PART
}


#=============================================================
proc PB_CMD_PROBE_INIT_START_OF_PROG { } {
#============================================================
PB_CMD_XXX_PROBE_INIT_START_OF_PROG
}


#=============================================================
proc PB_CMD_PROBE_MOVE { } {
#============================================================
PB_CMD_XXX_PROBE_MOVE
}


#=============================================================
proc PB_CMD_PROBE_POINT { } {
#============================================================
PB_CMD_XXX_PROBE_POINT
}


#=============================================================
proc PB_CMD_PROBE_ProverkaFirstMove { } {
#============================================================
PB_CMD_XXX_PROBE_ProverkaFirstMove
}


#=============================================================
proc PB_CMD_PROBE_TOOL_CHANGE { } {
#=============================================================
MOM_tool_change

}


#=============================================================
proc PB_CMD_PROVERKA_HOLE_MAKING { } {
#=============================================================
####################---PROVERKA DOPUSTIMOSTI CYKLA V HOLE MAKING---####################

global mom_current_motion mom_operation_name mom_warning_info


if {[string match "tap_deep_move" $mom_current_motion]} {
    set mom_warning_info " В операции \"$mom_operation_name\" задан цикл нарезания резьбы - Сверление,Резьба,Глубокая."
        append mom_warning_info "\n Задайте цикл нарезания резьбы - Сверление,Резьба."
    MOM_output_to_listing_device $mom_warning_info
    MOM_abort "!!!!!!"
}

if {[string match "tap_float_move" $mom_current_motion]} {
    set mom_warning_info " В операции \"$mom_operation_name\" задан цикл нарезания резьбы - Сверление,Резьба,Плавающий."
        append mom_warning_info "\n Задайте цикл нарезания резьбы - Сверление,Резьба."
    MOM_output_to_listing_device $mom_warning_info
    MOM_abort "!!!!!!"
}

if {[string match "tap_break_chip_move" $mom_current_motion]} {
    set mom_warning_info " В операции \"$mom_operation_name\" задан цикл нарезания резьбы - Сверление,Резьба,С ломкой."
        append mom_warning_info "\n Задайте цикл нарезания резьбы - Сверление,Резьба."
    MOM_output_to_listing_device $mom_warning_info
    MOM_abort "!!!!!!"
}

}


#=============================================================
proc PB_CMD_PROVERKA_NOMERA_INSTRUMENTA { } {
#=============================================================
global mom_warning_info
global oper
global mom_tool_number
global smena_instr

if {$mom_tool_number == 0} {
    set mom_warning_info "В операции \"$oper\" не назначен номер инструмента!!!"
    MOM_output_to_listing_device $mom_warning_info
    MOM_abort "В операции \"$oper\" не назначен номер инструмента!!!"
}

if {$mom_tool_number > 24} {
    set mom_warning_info "В операции \"$oper\" недопустимый номер инструмента!!!"
    append mom_warning_info "\nДопустимые номера: от 1 до 24"
    MOM_output_to_listing_device $mom_warning_info
    MOM_abort "В операции \"$oper\" недопустимый номер инструмента!!! Допустимые номера: от 1 до 24"
}

return

global mom_tool_number mom_warning_info oper mom_tool_name
if {$mom_tool_number == 24 && [string match "PROBE*" $mom_tool_name]} {
    set mom_warning_info "В операции \"$oper\" недопустимый номер инструмента!!!"
    append mom_warning_info "\nПод данным номером инструмента на станке распологает измерительный щуп."
    append mom_warning_info "\nЕсли в данной операции используется измерительный щуп,"
    append mom_warning_info "\nто в начале имени инструмента требуется добавить \"PROBE...\"."
    append mom_warning_info "\nЕсли используется какой либо другой инструмент, то требуется изменить номер инструмента."
    MOM_output_to_listing_device $mom_warning_info
    MOM_abort "\"$oper\" - ERROR!!!"
}


}


#=============================================================
proc PB_CMD_Proverca_limita_1 { } {
#=============================================================
global oper
global EQ_is_equal EQ_is_ge EQ_is_gt EQ_is_le EQ_is_lt EQ_is_zero
global mom_tool_axis
global mom_warning_info
global mom_tool_axis

if {![EQ_is_zero $mom_tool_axis(0)]} {
    set mom_warning_info "Станок не может обеспечить требуемое положение оси инструмента !!!!!!(см. операцию $oper)"
    append mom_warning_info "\nВ процессе обработки проекция вектора оси инструмента на ось Х = $mom_tool_axis(0)"
    MOM_output_to_listing_device $mom_warning_info
    MOM_abort "Измените операцию !!!!!!"
}
}


#=============================================================
proc PB_CMD_Proverca_limita_2 { } {
#=============================================================
global mom_warning_info mom_out_angle_pos mom_kin_4th_axis_min_limit mom_kin_4th_axis_max_limit
global OS_LIMIT OS_IMPOSSIBLE mom_5axis_obr mom_seqnum mom_motion_type
global limit_i impas_i oper_i_1 oper_i_2 oper temp_oper_1 temp_oper_2 kadr_1 kadr_2

#MOM_output_literal "mom_warning_info $mom_warning_info"

if {($mom_warning_info == "Rotary axis limit violated, discontinuous motion may result")} {
if {$mom_5axis_obr==1} {
if {$mom_motion_type!="ENGAGE" && $mom_motion_type!="APPROACH"} {
set mom_warning_info ""
set OS_LIMIT 1
if {$temp_oper_1!=$oper} {
incr limit_i
set oper_i_1($limit_i) $oper
set kadr_1($limit_i) $mom_seqnum
set temp_oper_1 $oper
}
}
}
}

if {($mom_warning_info == "WARNING: unable to determine valid rotary positions")} {
set OS_IMPOSSIBLE 1
MOM_output_literal "$mom_warning_info"
if {$temp_oper_2!=$oper} {
incr impas_i
set oper_i_2($impas_i) $oper
set temp_oper_2 $oper
set kadr_2($impas_i) $mom_seqnum
}
}
}


#=============================================================
proc PB_CMD_RAPID_MOVE_INCR_MODE { } {
#=============================================================
global isincr
global increment_mode
global start_incr_mode

if {$start_incr_mode == 1} {

MOM_enable_address X Y Z fourth_axis_5x fifth_axis_5x
#MOM_output_literal "+"
MOM_do_template RAPID_MOVE_INCR_MODE
#MOM_output_literal "++"

}
}


#=============================================================
proc PB_CMD_RAZVOROT_IN_OPERATION_INIT { } {
#=============================================================
global mom_5axis_obr pervoe_perem
global EQ_is_equal
global mom_out_angle_pos mom_prev_out_angle_pos
global razvorot_in_operation

if {$mom_5axis_obr == 0 && $pervoe_perem == 0} {
    if {![EQ_is_equal $mom_prev_out_angle_pos(0) $mom_out_angle_pos(0)] || ![EQ_is_equal $mom_prev_out_angle_pos(1) $mom_out_angle_pos(1)]} {
        MOM_disable_address G_motion X Y Z I J K F Text
        if {$razvorot_in_operation == 1} {
            PB_CMD_RAZVOROT_IN_OPERATION_OUT
            set razvorot_in_operation 0
        } else {
            set razvorot_in_operation 2
        }
    } else {
        if {$razvorot_in_operation == 2} {
            PB_CMD_RAZVOROT_IN_OPERATION_OUT
            set razvorot_in_operation 0
        }
    }
}
}


#=============================================================
proc PB_CMD_RAZVOROT_IN_OPERATION_OUT { } {
#=============================================================
global razvorot_in_operation
global nomer_cycla G80
global INIT_OS_A mom_oper_geom
global INIT_OS_B_C

MOM_enable_address G_motion X Y Z I J K F Text

set now_cycle 0
if {$nomer_cycla != 0} {set now_cycle 1}

if {$nomer_cycla != 0 && $G80 == 0} {
    MOM_do_template cycle_G80
    set nomer_cycla 0
    set G80 1
}

global otvody_bezopasnosti
if {$otvody_bezopasnosti == 1} {
    MOM_output_literal "G90 G0 G53 Z0.0"
    #MOM_output_literal "G90 G0 G53 X-800.0"
}

MOM_set_seq_off
MOM_output_literal " "
MOM_set_seq_on


MOM_enable_address fourth_axis fifth_axis
MOM_force once fourth_axis fifth_axis
MOM_do_template axis_rotate_move

MOM_disable_address fourth_axis fifth_axis

if {$INIT_OS_B_C == "ON" && ![string match "*CENTER" $mom_oper_geom]} {
    MOM_force once Macro_B Macro_C
    MOM_do_template Makro_perenos
}


if {$razvorot_in_operation == 2} {
    MOM_force once G_motion G_adjust X Y Z H
    MOM_do_template Rapid_X_Y_prev
    MOM_do_template Rapid_Z_prev
} else {
    MOM_force once G_motion G_adjust X Y Z H
    MOM_do_template Rapid_X_Y
    if {$now_cycle == 0} {
        MOM_do_template Rapid_Z
    } else {
        MOM_do_template cycle_rapid_Z
    }
}

PB_CMD_ADAPTIV_FINISH_CUTING_INIT_MEMORY

MOM_force once D F

}


#=============================================================
proc PB_CMD_RAZVOROT_SK_BEZ_CIKLE { } {
#=============================================================
global mom_out_angle_pos mom_prev_out_angle_pos
global mom_tool_adjust_register Zmax corrector_H

global povorot_bez_cycla tool_number_template
global EQ_is_equal

if { ![EQ_is_equal $mom_prev_out_angle_pos(0) $mom_out_angle_pos(0)] || ![EQ_is_equal $mom_prev_out_angle_pos(1) $mom_out_angle_pos(1)]} {

            MOM_output_literal "(*** RAZVOROT_SK_BEZ_CIKLE ***)"
            PB_CMD_OTSKOK
            MOM_enable_address fourth_axis fifth_axis
            MOM_force once fourth_axis fifth_axis
            MOM_do_template ROTATE_AC
            MOM_disable_address fourth_axis fifth_axis
            MOM_force once X Y
            MOM_do_template RAPID_POS_XY
            MOM_force once Z
            MOM_force once G_adjust
            MOM_do_template RAPID_PREV_POS_Z
        }
}


#=============================================================
proc PB_CMD_RAZVOROT_SK_HOLE_M { } {
#=============================================================
global mom_out_angle_pos mom_prev_out_angle_pos
global fifth_axis mom_tool_adjust_register corrector_H
global povorot_bez_cycla tool_number_template
global EQ_is_equal
global Zmax C_axis Xmin
global mom_SAFE_RETRACT_INSIDE_HOLE_MAKING_CANCEL

set retract_cancel 0
#MOM_output_literal "mom_SAFE_RETRACT_INSIDE_HOLE_MAKING_CANCEL $mom_SAFE_RETRACT_INSIDE_HOLE_MAKING_CANCEL"
if {[info exists mom_SAFE_RETRACT_INSIDE_HOLE_MAKING_CANCEL] && $mom_SAFE_RETRACT_INSIDE_HOLE_MAKING_CANCEL == "ACTIVE"} {
    set retract_cancel 1
}


if { ![EQ_is_equal $mom_prev_out_angle_pos(0) $mom_out_angle_pos(0)] || ![EQ_is_equal $mom_prev_out_angle_pos(1) $mom_out_angle_pos(1)]} {

    if {$retract_cancel == 0} {
        MOM_disable_address X Y Z F I J K G_motion fourth_axis fifth_axis
        if {$C_axis == "OFF"} {MOM_disable_address fifth_axis}
    } else {
        if { $povorot_bez_cycla == 0} {
            #MOM_output_literal "G69"
            #MOM_output_literal "M129"
            #MOM_output_literal "G65 P4300 H$corrector_H"
            #MOM_output_literal "G43 H99"
            #MOM_output_literal "M128 G43.4"
        }
            MOM_enable_address X Y Z F I J K G_motion fourth_axis fifth_axis
            MOM_force once X Y Z fourth_axis fifth_axis
            MOM_do_template GOTO_XYZBC
            MOM_disable_address X Y Z F I J K G_motion fourth_axis fifth_axis
    }
    set povorot_bez_cycla 1
    } else {
        if {$povorot_bez_cycla==1} {
            MOM_output_literal "(*** RAZVOROT_SK_HOLE_M ***)"
            MOM_enable_address X Y Z F I J K G_motion fourth_axis fifth_axis
            if {$C_axis == "OFF"} {MOM_disable_address fifth_axis}
            if {$retract_cancel == 0} {
                PB_CMD_OTSKOK
            }
            MOM_output_literal "G53 G90 G0 X850.0"
            MOM_output_literal "G53 G90 G0 Y0.0"
            MOM_enable_address fourth_axis fifth_axis
            MOM_force once fourth_axis fifth_axis
            MOM_do_template ROTATE_AC
            MOM_disable_address fourth_axis fifth_axis
            MOM_force once X Y
            MOM_do_template RAPID_POS_XY
            MOM_force once Z
            MOM_force once G_adjust
            #MOM_do_template RAPID_POS_Z
            MOM_do_template RAPID_PREV_POS_Z




            set povorot_bez_cycla 0
        }
    }

            #MOM_enable_address fourth_axis fifth_axis
            #MOM_force once fourth_axis fifth_axis
            #MOM_do_template ROTATE_AC
            #MOM_disable_address fourth_axis fifth_axis
            #MOM_force once X Y
            #MOM_do_template RAPID_POS_XY
            #MOM_force once Z
            #MOM_force once G_adjust
            #MOM_do_template RAPID_POS_Z



            #MOM_enable_address fourth_axis fifth_axis
            #MOM_force once fourth_axis fifth_axis
            #MOM_do_template ROTATE_AC
            #MOM_disable_address fourth_axis fifth_axis
            #MOM_force once X Y
            #MOM_do_template RAPID_PREV_POS_XY

            #MOM_do_template GOTO_PREV_XY
            #MOM_force once Z
            #MOM_force once G_adjust
            #MOM_do_template RAPID_PREV_POS_Z
            #MOM_do_template GOTO_PREV_Z
            #MOM_force once G_motion X Y
            #MOM_do_template RAPID_PREV_POS_XY
            #MOM_force once G_motion Z
            #MOM_force once G_adjust
            #MOM_do_template RAPID_PREV_POS_Z
}


#=============================================================
proc PB_CMD_SET_WCS { } {
#=============================================================
global mom_fixture_offset_value
global tekushii_nol smena_nulya
global a_zero
global prev_WCS_number WCS_change WCS_number

if [info exists mom_fixture_offset_value] {
    if {$mom_fixture_offset_value==0} {
        set WCS_number 54
    } else {
        if {$mom_fixture_offset_value <= 6} {
            set WCS_number [expr $mom_fixture_offset_value+53]
        } else {
               if {$mom_fixture_offset_value >= 54 && $mom_fixture_offset_value <= 59} {
                set WCS_number $mom_fixture_offset_value
            } else {

         global mom_warning_info

        set mom_warning_info "Измените номер нулевой точки \n"
        append mom_warning_info "Номер нулевой точки в переходе \"$mom_operation_name\"  недопустим\n"
        append mom_warning_info "Установите номер нулевой точки от 1 до 6 либо от 54 до 59 \n"

        MOM_output_to_listing_device $mom_warning_info
        MOM_abort "!!!!!!"
        }
        }
    }
}


if {$prev_WCS_number!=$WCS_number} {
    set smena_nulya 1
    set prev_WCS_number $WCS_number
} else {
    set smena_nulya 0
}
}


#=============================================================
proc PB_CMD_SHIFT_BEFORE_MACRO { } {
#=============================================================
global mom_pos_macro
global mom_pos
global mom_mcs_goto

#MOM_output_literal "$mom_mcs_goto(0)"
#MOM_output_literal "$mom_mcs_goto(1)"
#MOM_output_literal "$mom_mcs_goto(2)"

MOM_force once G_motion X Y Z
MOM_do_template Rapid_X_Y_BEFORE_MACRO

}


#=============================================================
proc PB_CMD_SPINDLE { } {
#============================================================
PB_CMD_XXX_SPINDLE
}


#=============================================================
proc PB_CMD_START_OUT_G91 { } {
#=============================================================
global increment_mode start_incr_mode

if {$increment_mode==1} {
    MOM_output_literal "G91"
    set start_incr_mode 1
}
}


#=============================================================
proc PB_CMD_STOP_OUT_G91 { } {
#=============================================================
global increment_mode
global start_incr_mode
global isincr

if {$increment_mode==1} {
    MOM_output_literal "G90"
    set start_incr_mode 0
    set increment_mode 0
    set isincr OFF
    MOM_incremental OFF X Y Z fourth_axis fifth_axis
}
}


#=============================================================
proc PB_CMD_Start_modal_functions { } {
#=============================================================
#MOM_output_literal "G40G80G90"
#MOM_output_literal "G17G64G69G94"

MOM_do_template MODAL_STRING_1
MOM_do_template MODAL_STRING_2
MOM_output_literal "G52 X0 Y0 Z0"

}


#=============================================================
proc PB_CMD_TOOL_CHANGE { } {
#=============================================================
global smena_instr
set smena_instr 1

global count_toolchange
set count_toolchange [expr $count_toolchange + 1]

global manual_tool
set manual_tool 0

global tool_change_flag
set tool_change_flag 1
}


#=============================================================
proc PB_CMD_TOOL_VAR_OR_TOOL_NUMBER_OUT_SELECT { } {
#=============================================================
global mom_TOOL_VAR_OFF_UDE_status
global mom_tool_number
global corrector_H corrector_D
global tool_number_template OTKL_TOOL_VAR

if {$OTKL_TOOL_VAR==0} {
    MOM_disable_address "T_var"
    set corrector_H $mom_tool_number
    set corrector_D $mom_tool_number
}

if {$OTKL_TOOL_VAR==1} {
    MOM_disable_address "T"
    set corrector_H "#$tool_number_template"
    set corrector_D "#$tool_number_template"
}

MOM_enable_address D
}


#=============================================================
proc PB_CMD_UDE_disable_4_axis { } {
#=============================================================
global INIT_OS_B_C
set INIT_OS_B_C "OFF"

}


#=============================================================
proc PB_CMD_UDE_otvody_bezopasnosti { } {
#=============================================================
global mom_otvody_bezopasnosti otvody_bezopasnosti
set otvody_bezopasnosti [string range $mom_otvody_bezopasnosti 0 0]
}


#=============================================================
proc PB_CMD_UDE_rotating_support { } {
#=============================================================
global mom_position_rotating_support mom_state_quill
global mom_warning_info mom_operation_name
global mom_post_in_simulation

set rot_support_min 40
set rot_support_max 560
set rot_support_pos [User_format3 $mom_position_rotating_support]

if {[info exists mom_post_in_simulation] && $mom_post_in_simulation=="CSE"} {
    if {$mom_position_rotating_support >= $rot_support_min && $mom_position_rotating_support <= $rot_support_max} {
        MOM_output_literal "(ISV W3=$rot_support_pos)"
    } else {
        MOM_output_to_listing_device "В операции \"$mom_operation_name\"
                                    \nзадано неверное положение задней
                                    \nопоры $rot_support_pos
                                    \nРасстояние от задней опоры до планшайбы
                                    \nвыходит за допустимые пределы
                                    \n$rot_support_max..$rot_support_min мм"
        MOM_abort "В операции задано неверное положение задней опоры!!!"
    }

}
}


#=============================================================
proc PB_CMD_USER_MILL_TOOL { } {
#=============================================================
global mom_tool_type
global mom_tool_diameter
global mom_drive_point_diameter

######################## пользовательская фреза ################################

if {[string match "User Defined Mill Tool" $mom_tool_type]} {
    if [info exist mom_drive_point_diameter] {
        set mom_tool_diameter $mom_drive_point_diameter
    }
}

}


#=============================================================
proc PB_CMD_Unclamp_B { } {
#=============================================================
global mom_to_change_clamp_codes

if {$mom_to_change_clamp_codes == "FALSE"} {
    MOM_output_literal "M11"
} else {
    MOM_output_literal "M10"
}

}


#=============================================================
proc PB_CMD_Unclamp_C { } {
#=============================================================
global mom_to_change_clamp_codes

if {$mom_to_change_clamp_codes == "FALSE"} {
    MOM_output_literal "M69"
} else {
    MOM_output_literal "M68"
}

}


#=============================================================
proc PB_CMD_UserTypeEvent { } {
#=============================================================
########### Тип события

global user_type_event

if {[string equal -nocase "MOM_BEFORE_OUTPUT" [MOM_ask_event_type]]} {
    return
}

set user_type_event "[MOM_ask_event_type]"

#MOM_output_literal "user_type_event : $user_type_event"

}


#=============================================================
proc PB_CMD_Vivod_oborotov_posle_resbi { } {
#=============================================================
MOM_force once S M_spindle

}


#=============================================================
proc PB_CMD_WCS_ROTATE { } {
#=============================================================

global mom_out_angle_pos


#MOM_output_literal "G68.2 B[format "%.3f" $mom_out_angle_pos(0)] C[format "%.3f" $mom_out_angle_pos(1)]"
}


#=============================================================
proc PB_CMD_WCS_ROTATE_IN_CYCLE { } {
#=============================================================
global mom_out_angle_pos mom_prev_out_angle_pos
global mom_tool_adjust_register Zmax corrector_H

global povorot_bez_cycla tool_number_template
global EQ_is_equal

global mom_operation_type mom_cycle_status

if { ![EQ_is_equal $mom_prev_out_angle_pos(0) $mom_out_angle_pos(0)] || ![EQ_is_equal $mom_prev_out_angle_pos(1) $mom_out_angle_pos(1)]} {
            if {$mom_cycle_status!="OFF"} {
                MOM_do_template cycle_off
                }
            MOM_output_literal "(***************** WCS_ROTATE_IN_CYCLE *********************)"
            PB_CMD_OTSKOK
            MOM_enable_address fourth_axis fifth_axis
            MOM_force once fourth_axis fifth_axis
            MOM_do_template ROTATE_AC
            MOM_disable_address fourth_axis fifth_axis
            MOM_force once X Y
            MOM_do_template RAPID_POS_XY
            MOM_force once Z
            MOM_force once G_adjust
            MOM_do_template RAPID_PREV_POS_Z
        }
}


#=============================================================
proc PB_CMD_ZAPRET_FROM { } {
#=============================================================
global mom_warning_info mom_operation_name mom_tool_number
global mom_from_status

if {$mom_from_status==1} {
    set mom_warning_info "В операции ''$mom_operation_name'' недопустимо использовать подход из точки ''FROM'', используйте опцию ''Начальная точка''"
    MOM_output_to_listing_device $mom_warning_info
    MOM_abort "Нельзя использовать точку FROME!!!!!!"
}
}


#=============================================================
proc PB_CMD_Zapret_GOHOME { } {
#=============================================================
global zapret_GOHOME oper mom_warning_info

if {$zapret_GOHOME == 1} {
       set mom_warning_info "В операции \"$oper\" в конце стоит \"Событие в конце траектории - STOP\", то есть М0. При включении этой команды не допускается использовать точку маневрирования GOHOME. Пост сам выдаст отходы станка в безопасную точку."
       MOM_output_to_listing_device $mom_warning_info
       MOM_abort "Недопустимое маневрирование GOHOME!!!"
}
}


#=============================================================
proc PB_CMD__check_block_circular_move_1 { } {
#=============================================================
# This custom command should return
#   1 : Output BLOCK
#   0 : No output

   global mom_logname
   global mom_format_ij

if {$mom_format_ij == "FALSE"} {
 return 1
} else {
 return 0
}
}


#=============================================================
proc PB_CMD__check_block_circular_move_2 { } {
#=============================================================
# This custom command should return
#   1 : Output BLOCK
#   0 : No output

      global mom_format_ij

if {$mom_format_ij  == "TRUE"} {
 return 1
} else {
 return 0
}
}


#=============================================================
proc PB_CMD__check_block_cycle_tap { } {
#=============================================================
# This custom command should return
#   1 : Output BLOCK
#   0 : No output

   global mom_logname
   global mom_spindle_direction

if {$mom_spindle_direction == "CLW"} {

     return 1
} else {
     return 0
}
}


#=============================================================
proc PB_CMD__check_block_helix_move_1 { } {
#=============================================================
# This custom command should return
#   1 : Output BLOCK
#   0 : No output

   global mom_format_ij


if {$mom_format_ij == "FALSE"} {

 return 1
} else {
 return 0
}
}


#=============================================================
proc PB_CMD__check_block_helix_move_2 { } {
#=============================================================
# This custom command should return
#   1 : Output BLOCK
#   0 : No output

   global mom_format_ij


if {$mom_format_ij == "TRUE"} {

 return 1
} else {

return 0
}
}


#=============================================================
proc PB_CMD__check_block_linear_move { } {
#=============================================================
# This custom command should return
#   1 : Output BLOCK
#   0 : No output

global mom_logname
global increment_mode


if {$increment_mode == 1} {
 return 0
} else {
 return 1
}

}


#=============================================================
proc PB_CMD__check_block_rapid_traverse { } {
#=============================================================
# This custom command should return
#   1 : Output BLOCK
#   0 : No output

global mom_logname
global start_incr_mode


if {$start_incr_mode == 1} {

    return 0

} else {

    return 1

}

}


#=============================================================
proc PB_CMD__check_block_tap { } {
#=============================================================
# This custom command should return
#   1 : Output BLOCK
#   0 : No output

   global mom_logname
   global mom_spindle_direction

if {$mom_spindle_direction == "CCLW"} {
     return 1
} else {
     return 0
}
}


#=============================================================
proc PB_CMD__choose_preferred_solution { } {
#=============================================================
# ==> Do not rename this command!
#
#  This command will recompute rotary angles using the alternate solution
#  of a 5-axis motion based on the setting of "mom_preferred_zone_flag"
#  as the preferred delimiter.  The choices are:
#
#    [XPLUS | XMINUS | YPLUS | YMINUS | FOURTH | FIFTH]
#
#
#  => This command may be attached to Rapid Move or Cycle Plane Change
#     to influence the solution of the rotary axes.
#  => Initial rotary angle can be influenced by using a "Rotate" UDE.
#  => May need to recompute FRN, since length of travel may change.
#
#-------------------------------------------------------------
#<04-24-2014 gsl> Attempt to resolve PR#6738915
#<07-13-2015 gsl> Reworked logic for FOURTH & FIFTH cases
#
#return


  #----------------------------------------------------------
  # Preferred zone flag can be set via an UDE or other means.
  #
   #   EVENT preferred_solution
   #   {
   #     UI_LABEL "Preferred Solution"
   #     PARAM choose_preferred_zone
   #     {
   #        TYPE b
   #        DEFVAL "TRUE"
   #        UI_LABEL "Choose Preferred Zone"
   #     }
   #     PARAM preferred_zone_flag
   #     {
   #        TYPE o
   #        DEFVAL "YPLUS"
   #        OPTIONS "XPLUS","XMINUS","YPLUS","YMINUS","FOURTH","FIFTH"
   #        UI_LABEL "Preferred Zone"
   #     }
   #   }


   if { [info exists ::mom_preferred_zone_flag] } {

     # Only handle Rapid & Cycles for the time being,
     # user may add other cases as desired.
      if { [string compare "RAPID" $::mom_motion_type] &&\
           [string compare "CYCLE" $::mom_motion_type] } {
return
      }


      if { ![info exists ::mom_prev_out_angle_pos] } {
         array set ::mom_prev_out_angle_pos [array get ::mom_out_angle_pos]
         MOM_reload_variable -a mom_prev_out_angle_pos
return
      }


      set co "$::mom_sys_control_out"
      set ci "$::mom_sys_control_in"

      set __use_alternate 0

      switch $::mom_preferred_zone_flag {
         XPLUS  {
            if { !([EQ_is_gt $::mom_pos(0) 0.0] || [EQ_is_zero $::mom_pos(0)]) } {
               set __use_alternate 1
            }
         }
         XMINUS {
            if { !([EQ_is_le $::mom_pos(0) 0.0]) } {
               set __use_alternate 1
            }
         }
         YPLUS  {
            if { !([EQ_is_gt $::mom_pos(1) 0.0] || [EQ_is_zero $::mom_pos(1)]) } {
               set __use_alternate 1
            }
         }
         YMINUS {
            if { !([EQ_is_le $::mom_pos(1) 0.0]) } {
               set __use_alternate 1
            }
         }
         FOURTH {
            set del4 [expr abs( $::mom_out_angle_pos(0) - $::mom_prev_out_angle_pos(0) )]

            VMOV 5 ::mom_alt_pos ::mom_pos
            set out_angle_4th [ROTSET $::mom_pos(3) $::mom_prev_out_angle_pos(0) $::mom_kin_4th_axis_direction\
                                      $::mom_kin_4th_axis_leader ::mom_sys_leader(fourth_axis)\
                                      $::mom_kin_4th_axis_min_limit $::mom_kin_4th_axis_max_limit]

            set del4a [expr abs( $out_angle_4th - $::mom_prev_out_angle_pos(0) )]

            if [expr $del4 > $del4a] {
               set __use_alternate 1
            }
         }
         FIFTH  {
            set del5 [expr abs( $::mom_out_angle_pos(1) - $::mom_prev_out_angle_pos(1) )]

            VMOV 5 ::mom_alt_pos ::mom_pos
            set out_angle_5th [ROTSET $::mom_pos(4) $::mom_prev_out_angle_pos(1) $::mom_kin_5th_axis_direction\
                                      $::mom_kin_5th_axis_leader ::mom_sys_leader(fifth_axis)\
                                      $::mom_kin_5th_axis_min_limit $::mom_kin_5th_axis_max_limit]

            set del5a [expr abs( $out_angle_5th - $::mom_prev_out_angle_pos(1) )]

            if [expr $del5 > $del5a] {
               set __use_alternate 1
            }
         }
         default {
            CATCH_WARNING "$co Preferred delimiter \"$::mom_preferred_zone_flag\" is not available! $ci"
         }
      }


     # Recompute output when needed
      if { $__use_alternate } {

         set a4 $::mom_out_angle_pos(0)
         set a5 $::mom_out_angle_pos(1)

         VMOV 5 ::mom_alt_pos ::mom_pos
         set ::mom_out_angle_pos(0) [ROTSET $::mom_pos(3) $::mom_prev_out_angle_pos(0) $::mom_kin_4th_axis_direction\
                                            $::mom_kin_4th_axis_leader ::mom_sys_leader(fourth_axis)\
                                            $::mom_kin_4th_axis_min_limit $::mom_kin_4th_axis_max_limit]
         set ::mom_out_angle_pos(1) [ROTSET $::mom_pos(4) $::mom_prev_out_angle_pos(1) $::mom_kin_5th_axis_direction\
                                            $::mom_kin_5th_axis_leader ::mom_sys_leader(fifth_axis)\
                                            $::mom_kin_5th_axis_min_limit $::mom_kin_5th_axis_max_limit]

         MOM_reload_variable -a mom_out_angle_pos
         MOM_reload_variable -a mom_pos

         set msg "$co Use alternate solution : $::mom_preferred_zone_flag \
                      ($a4 / $a5) -> ($::mom_out_angle_pos(0) / $::mom_out_angle_pos(1)) $ci"

         CATCH_WARNING $msg
      }


     # Recompute output coords for cycles
      if { ![info exists ::mom_sys_cycle_after_initial] } {
         set ::mom_sys_cycle_after_initial "FALSE"
      }

      if { [string match "CYCLE" $::mom_motion_type] } {

         if { [string match "initial_move" $::mom_motion_event] } {
            set ::mom_sys_cycle_after_initial "TRUE"
return
         }

         if { [string match "TRUE" $::mom_sys_cycle_after_initial] } {
            set ::mom_pos(0) [expr $::mom_pos(0) - $::mom_cycle_rapid_to * $::mom_tool_axis(0)]
            set ::mom_pos(1) [expr $::mom_pos(1) - $::mom_cycle_rapid_to * $::mom_tool_axis(1)]
            set ::mom_pos(2) [expr $::mom_pos(2) - $::mom_cycle_rapid_to * $::mom_tool_axis(2)]
         }

         set ::mom_sys_cycle_after_initial "FALSE"

         if { [string match "Table" $::mom_kin_4th_axis_type] } {

           #<04-16-2014 gsl> "mom_spindle_axis" would have incorporated the direction of head attachment already.
            if [info exists ::mom_spindle_axis] {
               VMOV 3 ::mom_spindle_axis ::mom_sys_spindle_axis
            } else {
               VMOV 3 ::mom_kin_spindle_axis ::mom_sys_spindle_axis
            }

         } elseif { [string match "Table" $::mom_kin_5th_axis_type] } {

            VMOV 3 ::mom_tool_axis vec

            switch $::mom_kin_4th_axis_plane {
               XY {
                  set vec(2) 0.0
               }
               ZX {
                  set vec(1) 0.0
               }
               YZ {
                  set vec(0) 0.0
               }
            }

           #<04-16-2014 gsl> Reworked logic to prevent potential error
            set len [VEC3_mag vec]
            if { [EQ_is_gt $len 0.0] } {
               VEC3_unitize vec ::mom_sys_spindle_axis
            } else {
               set ::mom_sys_spindle_axis(0) 0.0
               set ::mom_sys_spindle_axis(1) 0.0
               set ::mom_sys_spindle_axis(2) 1.0
            }

         } else {

            VMOV 3 ::mom_tool_axis ::mom_sys_spindle_axis
         }

         set ::mom_cycle_feed_to_pos(0)    [expr $::mom_pos(0) + $::mom_cycle_feed_to    * $::mom_sys_spindle_axis(0)]
         set ::mom_cycle_feed_to_pos(1)    [expr $::mom_pos(1) + $::mom_cycle_feed_to    * $::mom_sys_spindle_axis(1)]
         set ::mom_cycle_feed_to_pos(2)    [expr $::mom_pos(2) + $::mom_cycle_feed_to    * $::mom_sys_spindle_axis(2)]

         set ::mom_cycle_rapid_to_pos(0)   [expr $::mom_pos(0) + $::mom_cycle_rapid_to   * $::mom_sys_spindle_axis(0)]
         set ::mom_cycle_rapid_to_pos(1)   [expr $::mom_pos(1) + $::mom_cycle_rapid_to   * $::mom_sys_spindle_axis(1)]
         set ::mom_cycle_rapid_to_pos(2)   [expr $::mom_pos(2) + $::mom_cycle_rapid_to   * $::mom_sys_spindle_axis(2)]

         set ::mom_cycle_retract_to_pos(0) [expr $::mom_pos(0) + $::mom_cycle_retract_to * $::mom_sys_spindle_axis(0)]
         set ::mom_cycle_retract_to_pos(1) [expr $::mom_pos(1) + $::mom_cycle_retract_to * $::mom_sys_spindle_axis(1)]
         set ::mom_cycle_retract_to_pos(2) [expr $::mom_pos(2) + $::mom_cycle_retract_to * $::mom_sys_spindle_axis(2)]
      }
   }
}


#=============================================================
proc PB_CMD__config_post_options { } {
#=============================================================
# <PB v10.03>
# This command should be called by Start-of-Program event;
# it enables users to set options (not via UI) that would
# affect the behavior and output of this post.
#
# Comment out next line to activate this command
return

  # <PB v10.03>
  # - Feed mode for RETRACT motion has been handled as RAPID,
  #   next option enables users to treat RETRACT as CONTOURing.
  #
   if { ![info exists ::mom_sys_retract_feed_mode] } {
      set ::mom_sys_retract_feed_mode  "CONTOUR"
   }
}


#=============================================================
proc PB_CMD__manage_part_attributes { } {
#=============================================================
# This command allows the user to manage the MOM variables
# generated for the part attributes, in case of conflicts.
#
# ==> This command is executed automatically when present in
#     the post. DO NOT add or call it in any event or command.
#

  # This command should only be called by MOM__part_attributes!
   if { ![CALLED_BY "MOM__part_attributes"] } {
return
   }

  #+++++++++++++++++++++++++++++++++++++
  # You may manage part attributes here
  #+++++++++++++++++++++++++++++++++++++
}


#=============================================================
proc PB_CMD__validate_motion { } {
#=============================================================
# Validate legitimate motion outputs of different post configurations -
# ==> Do not rename this command!
#
# For a 4-axis Table - The spindle axis (Vs) and tool axis (Vt) should be either co-linear or (||)
#                      BOTH on the plane of rotation (Vp).
# For a 4-axis Head  - The spindle axis (Vs) should be identical to the tool axis (Vt) and (&&)
#                      must lie ON the plane of rotation (Vp).
#
# - "mom_spindle_axis" has accounted for the direction change resulted from
#   the angled-head attachment added to the spindle.
# - The max/min of the rotary axis will further constraint the reachability.
# - Vectors' DOT product will be 0 or +/-1. (Vt.Vp => 0 || +/-1)
#
# ==> This command can be enhanced to validate outputs of other post configurations.
#
#   Return: 1 = Motion OK
#           0 = Motion Bad
#-------------------------------------------------------------
# 04-29-2015 gsl - New
#

# return 1


  # "mom_spindle_axis" would include transformation of head attachment.
   if [info exists ::mom_spindle_axis] {
      VMOV 3 ::mom_spindle_axis ::mom_sys_spindle_axis
   } else {
      VMOV 3 ::mom_kin_spindle_axis ::mom_sys_spindle_axis
   }

   if { [string match "4_axis_table" $::mom_kin_machine_type] } {

      if { !( [EQ_is_equal [expr abs([VEC3_dot ::mom_sys_spindle_axis ::mom_tool_axis])] 1.0] || \
              ( [EQ_is_equal [VEC3_dot ::mom_sys_spindle_axis ::mom_kin_4th_axis_vector] 0.0] && \
                [EQ_is_equal [VEC3_dot ::mom_tool_axis        ::mom_kin_4th_axis_vector] 0.0] ) ) } {

         CATCH_WARNING "Illegal motion for 4-axis table machine"
         return 0
      }
   }

   if { [string match "4_axis_head" $::mom_kin_machine_type] } {

      if { !( [EQ_is_equal [VEC3_dot ::mom_sys_spindle_axis ::mom_tool_axis] 1.0] && \
              [EQ_is_equal [VEC3_dot ::mom_sys_spindle_axis ::mom_kin_4th_axis_vector] 0.0] ) } {

         CATCH_WARNING "Illegal motion for 4-axis head machine"
         return 0
      }
   }

   return 1
}


#=============================================================
proc PB_CMD_abort_event { } {
#=============================================================
# This command can be called to abort an event based on the
# flag being set by other handler under certain conditions,
# such as an invalid tool axis vector.
#
# Users can set the global variable mom_sys_abort_next_event to
# different severity levels throughout the post and designate
# how to handle different conditions in this command.
#
# - Rapid, linear, circular and cycle move events have this trigger
#   built in by default in PB6.0.
#

   global mom_sys_abort_next_event

   if { [info exists mom_sys_abort_next_event] } {

      switch $mom_sys_abort_next_event {
        1 -
        2 {
           unset mom_sys_abort_next_event
           CATCH_WARNING "Event aborted!"

           MOM_abort_event
        }
        default {
           unset mom_sys_abort_next_event
           CATCH_WARNING "Event warned!"
        }
      }
   }
}


#=============================================================
proc PB_CMD_ask_machine_type { } {
#=============================================================
# Utility to return machine type per mom_kin_machine_type
#
# Revisions:
#-----------
# 02-26-09 gsl - Initial version
#
   global mom_kin_machine_type

   if { [string match "*wedm*" $mom_kin_machine_type] } {
return WEDM
   } elseif { [string match "*axis*" $mom_kin_machine_type] } {
return MILL
   } elseif { [string match "*lathe*" $mom_kin_machine_type] } {
return TURN
   } else {
return $mom_kin_machine_type
   }
}


#=============================================================
proc PB_CMD_before_motion { } {
#=============================================================
PB_CMD_MACHINE_TIME_RAPID_TIME
PB_CMD_RAZVOROT_IN_OPERATION_INIT
PB_CMD_Proverca_limita_1
PB_CMD_HOLE_MAKING_DRILL_CHECK_ENGAGE
PB_CMD_PREFUN5_CHECK_TOOL_AXIS_IN_OPER

3D_cut_calculate

global mom_motion_type
global mom_current_oper_is_last_oper_in_program
global mom_next_oper_has_tool_change
global mom_nxt_motion_type

if {$mom_motion_type == "DEPARTURE" && $mom_nxt_motion_type == "none" && ($mom_current_oper_is_last_oper_in_program == "YES" || $mom_next_oper_has_tool_change == "YES")} {
    MOM_coolant_off
    MOM_force Once M_coolant
}

#Вывод R для Helix_move
global user_type_event mom_motion_type
if {$mom_motion_type != "CYCLE"} {
    MOM_force Once R
}


global mom_cutcom_status mom_cutcom_mode vivod_400_adaptiv mom_cutcom_adjust_register mom_adaptiv_var

if {$mom_cutcom_status == $mom_cutcom_mode && $vivod_400_adaptiv == "ON" && $mom_adaptiv_var == 1} {
    set mom_cutcom_adjust_register "400"
    MOM_force Once D
    set vivod_400_adaptiv "OFF"
}

if {$mom_cutcom_status == "OFF" && $mom_cutcom_status != $mom_cutcom_mode && $mom_adaptiv_var == 1} {
    set vivod_400_adaptiv "ON"
}





}


#=============================================================
proc PB_CMD_before_output { } {
#=============================================================
# This command allows users to massage the NC code (mom_o_buffer) before
# it gets output.  If present in the post, this command is executed
# automatically by MOM_before_output.
#
# - DO NOT overload - MOM_before_output - All customization should be done here!
# - DO NOT call any MOM output commands in this command, it will become cyclicle!
# - DO NOT attach this command to any event marker!
#

global mom_o_buffer
global mom_sys_leader
global mom_sys_control_out mom_sys_control_in

if {[string match G0 $mom_o_buffer]} {
    set mom_o_buffer ""
}
set mom_o_buffer [TRANSLATE mom_o_buffer]

PB_CMD_ADAPTIVE_ROUGH_MEMORY
}


#=============================================================
proc PB_CMD_check_feed_tap { } {
#=============================================================
return
global mom_cycle_feed_rate_per_rev
MOM_output_literal "+++$mom_cycle_feed_rate_per_rev+++"
}


#=============================================================
proc PB_CMD_check_feed_var { } {
#=============================================================
global mom_SVH_850_A_axis_limit


if {[info exists mom_SVH_850_A_axis_limit] && $mom_SVH_850_A_axis_limit == "ACTIVE"} {
    MOM_disable_address F
    MOM_enable_address F_VAR
} else {
    MOM_disable_address F_VAR
    MOM_enable_address F
}
}


#=============================================================
proc PB_CMD_check_filename { } {
#=============================================================
global is_name_ok is_name_O
set is_name_ok "0"
set is_name_O  "0"

global mom_output_file_basename
global mom_warning_info
global kol_simvolov
set kol_simvolov 0

global mom_post_in_simulation
if {$mom_post_in_simulation=="CSE"} {return}

set is_name_ok [regexp -nocase -- {[a-n]} $mom_output_file_basename]
set is_name_ok [regexp -nocase -- {[p-z]} $mom_output_file_basename]

#if {$is_name_ok == "1"} {
#    set mom_warning_info "Недопустимое имя файла программы!!! Имя файла должно состоять из восьми цифр,"
 #   append mom_warning_info "\nвозможна подстановка символа О перед цифрами"
#    MOM_output_to_listing_device $mom_warning_info
#    MOM_abort "Недопустимое имя файла программы!!! Имя файла должно обозначаются через символ O, за которым следует набор из 8 цифр"
#}

set is_name_O [regexp -nocase -- {[o]} $mom_output_file_basename]

if {$is_name_O == "0"} {
    if {[string length $mom_output_file_basename] >> 8} {
        set mom_warning_info "Недопустимое имя файла программы!!! Имя файла может иметь набор из восьми цифр,"
        append mom_warning_info "\nи подстановки символа О перед цифрами"
        MOM_output_to_listing_device $mom_warning_info
        MOM_abort "Недопустимое имя файла программы!!! Имя файла должно обозначаются через символ O, за которым следует набор из 8 цифр"
    }
} else {
 if {[string length $mom_output_file_basename] >> 9} {
        set mom_warning_info "Недопустимое имя файла программы!!! Имя файла может иметь набор из восьми цифр,"
        append mom_warning_info "\nи подстановки символа О перед цифрами"
        MOM_output_to_listing_device $mom_warning_info
        MOM_abort "Недопустимое имя файла программы!!! Имя файла должно обозначаются через символ O, за которым следует набор из 8 цифр"
    }
}

return
if {[string match "O9*" $mom_output_file_basename]} {
    set mom_warning_info "Недопустимое имя файла программы!!! Имена O9000...O9999 зарезервированы для макропрограмм"
    MOM_output_to_listing_device $mom_warning_info
    MOM_abort "Недопустимое имя файла программы!!! Имена O9000...O9999 зарезервированы для макропрограмм"
}

if {[string match "o9*" $mom_output_file_basename]} {
    set mom_warning_info "Недопустимое имя файла программы!!! Имена O9000...O9999 зарезервированы для макропрограмм"
    MOM_output_to_listing_device $mom_warning_info
    MOM_abort "Недопустимое имя файла программы!!! Имена O9000...O9999 зарезервированы для макропрограмм"
}

if {[string match "9*" $mom_output_file_basename]} {
    set mom_warning_info "Недопустимое имя файла программы!!! Имена O9000...O9999 зарезервированы для макропрограмм"
    MOM_output_to_listing_device $mom_warning_info
    MOM_abort "Недопустимое имя файла программы!!! Имена O9000...O9999 зарезервированы для макропрограмм"
}
}


#=============================================================
proc PB_CMD_clamp_fifth_axis { } {
#=============================================================
#  This command is used by auto clamping to output the code
#  needed to clamp the fifth axis.
#
#  --> Do NOT attach this command to any event marker!
#  --> Do NOT change the name of this command!
#
   MOM_output_literal "M12"
}


#=============================================================
proc PB_CMD_clamp_fourth_axis { } {
#=============================================================
#  This command is used by auto clamping to output the code
#  needed to clamp the fourth axis.
#
#  --> Do NOT attach this command to any event marker!
#  --> Do NOT change the name of this command!
#
   MOM_output_literal "M10"
}


#=============================================================
proc PB_CMD_custom_command { } {
#=============================================================
MOM_output_literal "###########################CMD#############################"
}


#=============================================================
proc PB_CMD_custom_command_1 { } {
#=============================================================
MOM_force Once M_coolant
}


#=============================================================
proc PB_CMD_custom_command_2 { } {
#=============================================================
MOM_force Once R G_motion Z
}


#=============================================================
proc PB_CMD_cutcom_na_raznost_on { } {
#=============================================================
global mom_cutter_data_output_indicator mom_tool_number
global mom_tool_diameter korektor_radiys korektor_iznos korektor_shift vivod_D200
global mom_tool_adjust_register mom_cutcom_adjust_register mom_tool_number mom_operation_name
global mom_cutcom_text mom_sys_leader cutcom_trailer vivod_X_cutcom vivod_Y_cutcom
global mom_warning_info oper abs_cutcom_text

if {$vivod_Y_cutcom == 1} {MOM_abort_event}

if {![info exists mom_cutcom_adjust_register] || ([info exists mom_cutcom_adjust_register] && $mom_cutcom_adjust_register==0)} {
    set mom_cutcom_adjust_register $mom_tool_number
}

if {[info exists mom_cutcom_text] && [string is integer -strict $mom_cutcom_text]} {
    set abs_cutcom_text [expr abs($mom_cutcom_text)]
    if {$abs_cutcom_text < 41 || $abs_cutcom_text > 199} {
        set mom_warning_info "В операции \"$oper\" недопустимый номер специального корректора!!!"
        append mom_warning_info "\nПринимаются номера от -199 до -41 (материал слева) и от 41 до 199 (материал справа)"
        MOM_output_to_listing_device $mom_warning_info
        MOM_abort "В операции \"$oper\" недопустимый номер специального корректора!!! Принимаются номера от -199 до -41 и от 41 до 199"
    }
    set korektor_radiys [expr $mom_cutcom_adjust_register + 13000]
    set korektor_iznos [expr $mom_cutcom_adjust_register + 12000]
    set korektor_shift [expr $abs_cutcom_text + 13000]
    if {$mom_cutcom_text >= 0} {
        MOM_output_literal "\#13200=\#$korektor_shift+[format "%.2f" $mom_tool_diameter]\/2-\#$korektor_radiys-\#$korektor_iznos(MATERIAL RIGHT)"
    } else {
        MOM_output_literal "\#13200=-\#$korektor_shift-[format "%.2f" $mom_tool_diameter]\/2+\#$korektor_radiys+\#$korektor_iznos(MATERIAL LEFT)"
    }
    MOM_output_literal "G91 Y\[\#13200\]"
    MOM_output_literal "G90"
    set mom_sys_leader(Y) "Y\["
    set cutcom_trailer "+\#13200\]"
    set vivod_Y_cutcom 1
    MOM_disable_address G_cutcom
    MOM_abort_event
}

if {$mom_cutter_data_output_indicator == "0"} {

    if {$vivod_D200 == 0} {
        set korektor_radiys [expr $mom_cutcom_adjust_register + 13000]
        set korektor_iznos [expr $mom_cutcom_adjust_register + 12000]
        MOM_output_literal "\#13400=\#$korektor_radiys\+\#$korektor_iznos\-[format "%.2f" $mom_tool_diameter]\/2"
        set vivod_D200 1
    }

    set mom_cutcom_adjust_register "400"

}

MOM_enable_address D

#MOM_force once D
}


#=============================================================
proc PB_CMD_cycle_plane_change { } {
#=============================================================
global razvorot_in_operation
global mom_operation_type
global cycle_plane_change

if {$mom_operation_type == "Point to Point"} {
    set razvorot_in_operation 1
}


if {$mom_operation_type == "Drilling"} {
    set cycle_plane_change 1
}

}


#=============================================================
proc PB_CMD_enable_ball_center_output { } {
#=============================================================
# This command can be added to the Start-of-Program event marker
# to enable ball-center output for ANY milling operations that use
# one of the following 3 types (mom_tool_type) of tool:
#  a. "Milling Tool-Ball Mill"
#  b. "Spherical Mill"
#  c. "Milling Tool-5 Parameters" whose tool diameter is 2 times of the corner radius.
#
#  - Only qualified operations will cause NX/Post to produce ball-center outputs.
#  - The condition is verified for every operation.
#  - Ball centers are computed for every move including cutting and non-cutting motions in
#    either standard or turbo process mode.
#  - Legacy command "PB_CMD_center_of_ball_output", if present in the post, will be disabled.
#

   # This command should be called in the Start-of-Program event
   if { ![CALLED_BY "PB_start_of_program"] } {
return
   }

   # This command only works with NX9 & beyond.
   if { [expr [string trim [MOM_ask_env_var UGII_MAJOR_VERSION]] < 9] } {
      CATCH_WARNING "[info level 0] is only functional with NX9 and newer!"
return
   }

   # Disable legacy command
   if { [CMD_EXIST PB_CMD_center_of_ball_output] } {
    uplevel #0 {
      proc PB_CMD_center_of_ball_output { } { }
    }
   }


   # Enable new capability
   global mom_sys_enable_ball_center_output
   set mom_sys_enable_ball_center_output 1


   # Define event handler
   if $mom_sys_enable_ball_center_output {
    uplevel #0 {

      #-------------------------------------------------------------------------------
      proc MOM_ball_center_output { } {
         # This event will be triggered before Start-of-Path when
         # an operation is qualified to produce ball-center outputs.
         #
         # This command may be customized as needed.
         #
      }
      #-------------------------------------------------------------------------------

    }
   }

}


#=============================================================
proc PB_CMD_end_of_alignment_character { } {
#=============================================================
 # Return sequnece number back to orignal
 # This command may be used with the command "PM_CMD_start_of_alignment_character"

  global mom_sys_leader saved_seq_num
  if [info exists saved_seq_num] {
    set mom_sys_leader(N) $saved_seq_num
  }
}


#=============================================================
proc PB_CMD_fifth_axis_rotate_move { } {
#=============================================================
#  This command is used by the ROTATE ude command to output a
#  fifth axis rotary move.  You can use the NC Data Definitions
#  section of postbuilder to modify the fifth_axis_rotary_move
#  block template.
#
#  --> Do NOT attach this command to any event marker!
#  --> Do NOT change the name of this command!
#

   MOM_force once fifth_axis
   MOM_do_template fifth_axis_rotate_move
}


#=============================================================
proc PB_CMD_fix_RAPID_SET { } {
#=============================================================
# This command is provided to overwrite the system RAPID_SET
# in order to correct the problem with workplane change that
# doesn't account for +/- directions along X or Y principal axes.
# It also fixes the problem that the First Move was never
# identified to force the output of the 1st point.
#
# The original command has been renamed as ugpost_RAPID_SET.
#
# - This command may be attached to the "Start of Program" event marker.
#
#
# Revisions:
#-----------
# 02-18-08 gsl - Initial version
# 02-26-09 gsl - Used mom_kin_machine_type to derive machine mode when it's UNDEFINED.
#

  # Only redefine RAPID_SET once, since ugpost_base is only loaded once.
  #
   if { [llength [info commands ugpost_RAPID_SET]] == 0 } {
      if { [llength [info commands RAPID_SET]] } {
         rename RAPID_SET ugpost_RAPID_SET
      }
   } else {
return
   }


#***********
uplevel #0 {

#====================
proc RAPID_SET { } {
#====================

   if { [llength [info commands PB_CMD_set_cycle_plane]] > 0 } {
      PB_CMD_set_cycle_plane
   }


   global mom_cycle_spindle_axis mom_sys_work_plane_change
   global traverse_axis1 traverse_axis2 mom_motion_event mom_machine_mode
   global mom_pos mom_prev_pos mom_from_pos mom_last_pos mom_sys_home_pos
   global mom_sys_tool_change_pos
   global spindle_first rapid_spindle_inhibit rapid_traverse_inhibit

   if { ![info exists mom_from_pos($mom_cycle_spindle_axis)] && [info exists mom_sys_home_pos($mom_cycle_spindle_axis)] } {

      set mom_from_pos(0) $mom_sys_home_pos(0)
      set mom_from_pos(1) $mom_sys_home_pos(1)
      set mom_from_pos(2) $mom_sys_home_pos(2)

   } elseif { ![info exists mom_sys_home_pos($mom_cycle_spindle_axis)] && [info exists mom_from_pos($mom_cycle_spindle_axis)] } {

      set mom_sys_home_pos(0) $mom_from_pos(0)
      set mom_sys_home_pos(1) $mom_from_pos(1)
      set mom_sys_home_pos(2) $mom_from_pos(2)

   } elseif { ![info exists mom_sys_home_pos($mom_cycle_spindle_axis)] && ![info exists mom_from_pos($mom_cycle_spindle_axis)] } {

      set mom_from_pos(0) 0.0 ; set mom_sys_home_pos(0) 0.0
      set mom_from_pos(1) 0.0 ; set mom_sys_home_pos(1) 0.0
      set mom_from_pos(2) 0.0 ; set mom_sys_home_pos(2) 0.0
   }

   if { ![info exists mom_sys_tool_change_pos($mom_cycle_spindle_axis)] } {
      set mom_sys_tool_change_pos($mom_cycle_spindle_axis) 100000.0
   }

   set is_first_move 0
   if { [string match "MOM_first_move" [MOM_ask_event_type]] } {
      set is_first_move 1
   }

   if { ![info exists mom_motion_event] } { set mom_motion_event "" }

   if { [string match "initial_move" $mom_motion_event] || $is_first_move } {
      set mom_last_pos($mom_cycle_spindle_axis) $mom_sys_tool_change_pos($mom_cycle_spindle_axis)
   } else {
      if { [info exists mom_last_pos($mom_cycle_spindle_axis)] == 0 } {
         set mom_last_pos($mom_cycle_spindle_axis) $mom_sys_home_pos($mom_cycle_spindle_axis)
      }
   }


   if { $mom_machine_mode != "MILL" && $mom_machine_mode != "DRILL" } {
     # When machine mode is UNDEFINED, ask machine type
      if { ![string match "MILL" [PB_CMD_ask_machine_type]] } {
return
      }
   }


   WORKPLANE_SET

   set rapid_spindle_inhibit  FALSE
   set rapid_traverse_inhibit FALSE


   if { [EQ_is_lt $mom_pos($mom_cycle_spindle_axis) $mom_last_pos($mom_cycle_spindle_axis)] } {
      set going_lower 1
   } else {
      set going_lower 0
   }


   if { ![info exists mom_sys_work_plane_change] } {
      set mom_sys_work_plane_change 1
   }


  # Reverse workplane change direction per spindle axis
   global mom_spindle_axis

   if { [info exists mom_spindle_axis] } {

    #++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
    # User can temporarily disable the work plane change for rapid moves along non-principal
    # spindle axis even when work plane change has been set in the Rapid Move event.
    #
    # Work plane change, if set, will still be in effect for moves along principal axes.
    #
    # - This flag has no effect if the work plane change is not set.
    #

      set disable_non_principal_spindle 0


      switch $mom_cycle_spindle_axis {
         0 {
            if [EQ_is_lt $mom_spindle_axis(0) 0.0] {
               set going_lower [expr abs($going_lower - 1)]
            }
         }
         1 {
            if [EQ_is_lt $mom_spindle_axis(1) 0.0] {
               set going_lower [expr abs($going_lower - 1)]
            }
         }
         2 { ;# Multi-spindle machine
            if [EQ_is_lt $mom_spindle_axis(2) 0.0] {
               set going_lower [expr abs($going_lower - 1)]
            }
         }
      }


     # Per user's choice above, disable work plane change for non-principal spindle axis
     #
      if { $disable_non_principal_spindle } {

         if { ![EQ_is_equal $mom_spindle_axis(0) 1] && ![EQ_is_equal $mom_spindle_axis(1) 1] && ![EQ_is_equal $mom_spindle_axis(0) 1] } {

            global mom_user_work_plane_change
            global mom_user_spindle_first

            set mom_user_work_plane_change $mom_sys_work_plane_change
            set mom_sys_work_plane_change 0

            if [info exists spindle_first] {
               set mom_user_spindle_first $spindle_first
            } else {
               set mom_user_spindle_first NONE
            }
         }
      }
   }


   if { $mom_sys_work_plane_change } {

      if { $going_lower } {
         set spindle_first FALSE
      } else {
         set spindle_first TRUE
      }

     # Force output in Initial Move and First Move.
      if { ![string match "*initial_move*" $mom_motion_event] && !$is_first_move } {

         if { [EQ_is_equal $mom_pos($mom_cycle_spindle_axis) $mom_last_pos($mom_cycle_spindle_axis)] } {
            set rapid_spindle_inhibit TRUE
         } else {
            set rapid_spindle_inhibit FALSE
         }

         if { [EQ_is_equal $mom_pos($traverse_axis1) $mom_prev_pos($traverse_axis1)] && [EQ_is_equal $mom_pos($traverse_axis2) $mom_prev_pos($traverse_axis2)] && [EQ_is_equal $mom_pos(3) $mom_prev_pos(3)] && [EQ_is_equal $mom_pos(4) $mom_prev_pos(4)] } {

            set rapid_traverse_inhibit TRUE
         } else {
            set rapid_traverse_inhibit FALSE
         }
      }

   } else {
      set spindle_first NONE
   }

} ;# RAPID_SET

} ;# uplevel
#***********
}


#=============================================================
proc PB_CMD_force_FRN_F_code { } {
#=============================================================
#
#  This command can be used to force out F codes for FRN mode.
#  All F codes output with IPM or MMPM will still be  modal.
#
#
#  Import this command and place it at the start of your Linear Move
#  event.
#
#
   global feed_mode

   if { $feed_mode == "FRN" || $feed_mode == "INVERSE" } {
      MOM_force once F
   }
}


#=============================================================
proc PB_CMD_fourth_axis_rotate_move { } {
#=============================================================
#  This command is used by the ROTATE ude command to output a
#  fourth axis rotary move.  You can use the NC Data Definitions
#  section of postbuilder to modify the fourth_axis_rotary_move
#  block template.
#
#  --> Do NOT attach this command to any event marker!
#  --> Do NOT change the name of this command!
#

   MOM_force once fourth_axis
   MOM_do_template fourth_axis_rotate_move
}


#=============================================================
proc PB_CMD_handle_sync_event { } {
#=============================================================
  global mom_sync_code
  global mom_sync_index
  global mom_sync_start
  global mom_sync_incr
  global mom_sync_max


  set mom_sync_start     99
  set mom_sync_incr       1
  set mom_sync_max    199


  if {![info exists mom_sync_code] } {
    set mom_sync_code $mom_sync_start
  }

  set mom_sync_code [expr $mom_sync_code + $mom_sync_incr]

  MOM_output_literal "M$mom_sync_code"
}


#=============================================================
proc PB_CMD_init_cycle { } {
#=============================================================
global oper mom_warning_info
global mom_motion_event
global mom_cycle_step1 mom_cycle_option mom_cycle_delay
global Q_boreback mom_last_pos mom_cycle_rapid_to_pos


MOM_enable_address cycle_dwell

global nomer_cycla
incr nomer_cycla

switch -- $mom_motion_event {
    "drill_move" {
        if {$nomer_cycla == 1} {
            MOM_force Once G_motion X Y Z R F
        }
    }

    "drill_dwell_move" {
        if {$nomer_cycla == 1} {
            MOM_force Once G_motion X Y Z R cycle_dwell F
        }
    }

    "drill_deep_move" {
        if {$nomer_cycla == 1} {
            MOM_force Once G_motion X Y Z R cycle_dwell cycle_step F
        }
    }
    "drill_break_chip_move" {
        if {$mom_cycle_step1 == 0} {
            set mom_warning_info "В операции \"$oper\" не задан шаг сверления!!!"
            MOM_output_to_listing_device $mom_warning_info
            MOM_abort "В операции \"$oper\" не задан шаг сверления!!!"
        }
        if {$nomer_cycla == 1} {
            MOM_force Once G_motion X Y Z R cycle_step F
        }
    }
    "tap_move" {
        if {$nomer_cycla == 1} {
            MOM_force Once G_motion X Y Z R cycle_dwell F
            #MOM_do_template cycle_retract_Z
        }

        if {$nomer_cycla == 1 && (![info exists mom_cycle_option] || ([info exists mom_cycle_option] && $mom_cycle_option != "OPTION"))} {
            #MOM_output_literal "M29"
        }

    }
    "tap_float_move" {
        MOM_disable_address cycle_dwell
        #MOM_do_template cycle_retract_Z
    }
    "tap_deep_move" {
        MOM_disable_address cycle_dwell
        if {$nomer_cycla == 1} {
            MOM_force Once G_motion X Y Z R cycle_step cycle_dwell F
            #MOM_do_template cycle_retract_Z
            #MOM_output_literal "M29"
        }
    }
    "tap_break_chip_move" {
        if {$nomer_cycla == 1} {
            MOM_force Once G_motion X Y Z R cycle_step cycle_dwell F
            #MOM_do_template cycle_retract_Z
            #MOM_output_literal "M29"
        }
    }

    "bore_move" {
        if {$nomer_cycla == 1} {
            MOM_force Once G_motion X Y Z R F
        }
    }
    "bore_dwell_move" {
        if {$nomer_cycla == 1} {
            MOM_force Once G_motion X Y Z R cycle_dwell F
        }
    }
    "bore_drag_move" {
        if {$nomer_cycla == 1} {
            MOM_force Once G_motion X Y Z R F
        }
    }
    "bore_no_drag_move" {
        if {$nomer_cycla == 1} {
            MOM_force Once G_motion X Y Z R cycle_orient cycle_dwell F
        }
    }
    "bore_back_move" {
        if {$nomer_cycla == 1} {
            MOM_force Once G_motion X Y Z R cycle_orient cycle_dwell F
        }
    }
    "bore_manual_move" {
        if {$nomer_cycla == 1} {
            MOM_force Once G_motion X Y Z R F
        }
    }
    "bore_manual_dwell_move" {
        if {$nomer_cycla == 1} {
            MOM_force Once G_motion X Y Z R cycle_dwell F
        }
    }
}

#if {$nomer_cycla == 1} {MOM_force once cycle_dwell cycle_step F}

global G80
set G80 0

#MOM_force once G_return



}


#=============================================================
proc PB_CMD_init_helix { } {
#=============================================================
uplevel #0 {
#
# This ommand will be executed automatically at the start of program and
# anytime it is loaded as a slave post of a linked post.
#
# This procedure can be used to enable your post to output helix.
# You can choose from the following options to format the circle
# block template to output the helix parameters.
#

set mom_sys_helix_pitch_type    "rise_radian"

#
# The default setting for mom_sys_helix_pitch_type is "rise_radian".
# This is the most common.  Other choices are:
#
#    "rise_radian"              Measures the rise over one radian.
#    "rise_revolution"          Measures the rise over 360 degrees.
#    "none"                     Will suppress the output of pitch.
#    "other"                    Allows you to calculate the pitch
#                               using your own formula.
#
# This custom command uses the block template circular_move to output
# the helix block.  If your post uses a block template with a different
# name, you must edit the line that outputs the helix block.

#
#  The following variable deines the output mode for helical records.
#
#  FULL_CIRCLE  -- This mode will output a helix record for each 360
#                  degrees of the helix.
#  QUADRANT  --    This mode will output a helix record for each 90
#                  degrees of the helix.
#  LINEAR  --      This mode will output the entire helix as linear gotos.
#  END_POINT --    This mode will assume the control can define an entire
#                  helix in a single block.

#   set mom_kin_helical_arc_output_mode FULL_CIRCLE

   MOM_reload_kinematics



#=============================================================
proc MOM_helix_move { } {
#=============================================================
   global mom_pos_arc_plane
   global mom_sys_cir_vector
   global mom_sys_helix_pitch_type
   global mom_helix_pitch
   global mom_prev_pos mom_pos_arc_center
   global PI
   #global mom_VSV41N_A_axis_limit

   switch $mom_pos_arc_plane {
      XY { MOM_suppress once K ; set cir_index 2 }
      YZ { MOM_suppress once I ; set cir_index 0 }
      ZX { MOM_suppress once J ; set cir_index 1 }
   }

   switch $mom_sys_helix_pitch_type {
      none { }
      rise_revolution { set pitch $mom_helix_pitch }
      rise_radian { set pitch [expr $mom_helix_pitch / ($PI * 2.0)]}
      other {
#
#    Place your custom helix pitch code here
#
      }
      default { set mom_sys_helix_pitch_type "none" }
   }

   MOM_force once X Y Z

   if { [string compare "none" $mom_sys_helix_pitch_type] } {
      MOM_force once I J K

#<08-01-06 gsl>
      switch $mom_sys_cir_vector {
         "Vector - Arc Center to Start" {
            set mom_prev_pos($cir_index) $pitch
            set mom_pos_arc_center($cir_index) 0.0
         }
         "Vector - Arc Start to Center" -
         "Unsigned Vector - Arc Start to Center" {
            set mom_prev_pos($cir_index) 0.0
            set mom_pos_arc_center($cir_index) $pitch
         }
         "Vector - Absolute Arc Center" {
            set mom_pos_arc_center($cir_index) $pitch
         }
      }
   }


#
# You may need to edit this line if you output more than one block
# or if you have changed the name of your circular_move block template
#
MOM_force once G_motion
MOM_do_template helix_move_1

} ;# MOM_helix_move


} ;# uplevel
}


#=============================================================
proc PB_CMD_init_rotary { } {
#=============================================================
#
# Retract and Re-Engage Parameters
#
# This option is activated by setting the Axis Limit Violation
# Handling option on the Machine Tool dialog to Retract/Re-Engage.
#
# The sequence of actions that take place when a rotary limit violation
# occurs is a retract to the clearance geometry at the rapid feedrate,
# reposition the rotary axes so they do not violate, move back to
# the engage point at the retract feedrate and engage into the part again.
#
# You can set additional parameters that will control the retract
# and re-engage motion.
#
#
#  mom_kin_retract_type ------- specifies the method used to
#                               calculate the retract point.
#                               The method can be of
#
#    DISTANCE : The retract will be to a point at a fixed distance
#               along the spindle axis.
#
#    SURFACE  : For a 4-axis rotary head machine, the retract will
#               be to a cylinder.  For a 5-axis dual heads machine,
#               the retract will be to a sphere.  For machine with
#               only rotary table(s), the retract will be to a plane
#               normal & along the spindle axis.
#
#  mom_kin_retract_distance --- specifies the distance or radius for
#                               defining the geometry of retraction.
#
#  mom_kin_reengage_distance -- specifies the re-engage point above
#                               the part.
#
#=============================================================
# Revisions:
# 03-13-09 gsl - Use global declaration in place of "uplevel"
#=============================================================
#
   global mom_kin_retract_type
   global mom_kin_retract_distance
   global mom_kin_reengage_distance
   global mom_kin_spindle_axis
   global mom_sys_spindle_axis
   global mom_sys_lock_status


   set mom_kin_retract_type                "DISTANCE"
   set mom_kin_retract_distance            10.0
   set mom_kin_reengage_distance           .20

#
# The following parameters are used by UG Post.
# --> Do NOT change them unless you know what you are doing!
#
   if { ![info exists mom_kin_spindle_axis] } {
      set mom_kin_spindle_axis(0)                    0.0
      set mom_kin_spindle_axis(1)                    0.0
      set mom_kin_spindle_axis(2)                    1.0
   }

   set spindle_axis_defined 1
   if { ![info exists mom_sys_spindle_axis] } {
      set spindle_axis_defined 0
   } else {
      if { ![array exists mom_sys_spindle_axis] } {
         unset mom_sys_spindle_axis
         set spindle_axis_defined 0
      }
   }
   if !$spindle_axis_defined {
      set mom_sys_spindle_axis(0)                    0.0
      set mom_sys_spindle_axis(1)                    0.0
      set mom_sys_spindle_axis(2)                    1.0
   }

   set mom_sys_lock_status                        "OFF"
}


#=============================================================
proc PB_CMD_kin__MOM_lintol { } {
#=============================================================
   global mom_kin_linearization_flag
   global mom_kin_linearization_tol
   global mom_lintol_status
   global mom_lintol

   if { ![string compare "ON" $mom_lintol_status] } {
      set mom_kin_linearization_flag "TRUE"
      if { [info exists mom_lintol] } {
         set mom_kin_linearization_tol $mom_lintol
      }
   } elseif { ![string compare "OFF" $mom_lintol_status] } {
      set mom_kin_linearization_flag "FALSE"
   }
}


#=============================================================
proc PB_CMD_kin__MOM_rotate { } {
#============================================================
PB_CMD_XXX_kin__MOM_rotate
}


#=============================================================
proc PB_CMD_kin_abort_event { } {
#=============================================================
   if { [llength [info commands PB_CMD_abort_event]] } {
      PB_CMD_abort_event
   }
}


#=============================================================
proc PB_CMD_kin_before_motion { } {
#=============================================================
#  This custom command is used by UG Post to support Set/Lock,
#  rotary axis limit violation retracts and auto clamping.
#
#  --> Do not change this command!  If you want to improve
#      performance, you may comment out any of these commands.
#
   global mom_kin_machine_type

   if { [info exists mom_kin_machine_type] } {
      if { [string match "*3_axis_mill*" $mom_kin_machine_type] ||\
           [string match "*lathe*" $mom_kin_machine_type] } {
return
      }
   }


  # Validate legitimate motion
   if { ![VALIDATE_MOTION] } {

     # PB_CMD_abort_event should be revised to handle the new abort level.
     # To abort the motion completely, it should not unset mom_sys_abort_next_event immediately.

      set ::mom_sys_abort_next_event 3
      return
   }


  # Lock on and not circular move
   global mom_sys_lock_status  ;# Set in MOM_lock_axis
   global mom_current_motion
   if { [info exists mom_sys_lock_status] && ![string compare "ON" $mom_sys_lock_status] } {
      if { [info exists mom_current_motion] && [string compare "circular_move" $mom_current_motion] } {

         LOCK_AXIS_MOTION
      }
   }


  # Handle rotary over travel for linear moves (mom_sys_rotary_error set in PB_catch_warning)
   global mom_sys_rotary_error mom_motion_event
   if { [info exists mom_sys_rotary_error] } {
      if { $mom_sys_rotary_error != 0 && \
           [info exists mom_motion_event] && ![string compare "linear_move" $mom_motion_event] } {

         ROTARY_AXIS_RETRACT
      }

     # Error state s/b reset every time to avoid residual effect!
      UNSET_VARS mom_sys_rotary_error
   }


  # Auto clamp on
   global mom_sys_auto_clamp
   if { [info exists mom_sys_auto_clamp] && ![string compare "ON" $mom_sys_auto_clamp] } {

      AUTO_CLAMP
   }
}


#=============================================================
proc PB_CMD_kin_before_output { } {
#=============================================================
# Broker command ensuring PB_CMD_before_output, if present, gets executed
# by MOM_before_output.
#
# ==> DO NOT add anything here!
# ==> All customization must be done in PB_CMD_before_output!
# ==> PB_CMD_before_output MUST NOT call any "MOM_output" commands!
#
   if [llength [info commands PB_CMD_before_output] ] {
      PB_CMD_before_output
   }
}


#=============================================================
proc PB_CMD_kin_catch_warning { } {
#=============================================================
# Called by PB_catch_warning
#
# - String with "mom_warning_info" (come from event generator or handlers)
#   may be output by MOM_catch_warning to the message file.
#
# - "mom_warning_info" will be transfered to "mom_sys_rotary_error" for
#   PB_CMD_kin_before_motion to handle the error condition.
#

  global mom_sys_rotary_error mom_warning_info

   if { [string match "ROTARY CROSSING LIMIT." $mom_warning_info] } {
      set mom_sys_rotary_error $mom_warning_info
   }

   if { [string match "secondary rotary position being used" $mom_warning_info] } {
      set mom_sys_rotary_error $mom_warning_info
   }

   if { [string match "WARNING: unable to determine valid rotary positions" $mom_warning_info] } {

     # To abort the current event
     # - Whoever handles this condition MUST unset it to avoid any lingering effect!
     #
      global mom_sys_abort_next_event
      set mom_sys_abort_next_event 1
   }
}


#=============================================================
proc PB_CMD_kin_end_of_path { } {
#=============================================================
  # Record tool time for this operation.
   if { [llength [info commands PB_CMD_set_oper_tool_time] ] } {
      PB_CMD_set_oper_tool_time
   }

  # Clear tool holder angle used in operation
   global mom_use_b_axis
   UNSET_VARS mom_use_b_axis
}


#=============================================================
proc PB_CMD_kin_feedrate_set { } {
#============================================================
PB_CMD_XXX_kin_feedrate_set
}


#=============================================================
proc PB_CMD_kin_handle_sync_event { } {
#=============================================================
   PB_CMD_handle_sync_event
}


#=============================================================
proc PB_CMD_kin_init_new_iks { } {
#=============================================================
   global mom_kin_machine_type
   global mom_new_iks_exists

  # Revert legacy dual-head kinematic parameters when new IKS is absent.
   if { [string match "5_axis_dual_head" $mom_kin_machine_type] } {
      if { ![info exists mom_new_iks_exists] } {
         set ugii_version [string trim [MOM_ask_env_var UGII_VERSION]]
         if { ![string match "v3" $ugii_version] } {

            if { [CMD_EXIST PB_CMD_revert_dual_head_kin_vars] } {
               PB_CMD_revert_dual_head_kin_vars
            }
return
         }
      }
   }

  # Initialize new IKS parameters.
   if { [CMD_EXIST PB_init_new_iks] } {
      PB_init_new_iks
   }

  # Users can provide next command to modify or disable new IKS options.
   if { [CMD_EXIST PB_CMD_revise_new_iks] } {
      PB_CMD_revise_new_iks
   }

  # Revert legacy dual-head kinematic parameters when new IKS is disabled.
   if { [string match "5_axis_dual_head" $mom_kin_machine_type] } {
      global mom_kin_iks_usage
      if { $mom_kin_iks_usage == 0 } {
         if { [CMD_EXIST PB_CMD_revert_dual_head_kin_vars] } {
            PB_CMD_revert_dual_head_kin_vars
         }
      }
   }
}


#=============================================================
proc PB_CMD_kin_init_probing_cycles { } {
#=============================================================
   set cmd PB_CMD_init_probing_cycles
   if { [CMD_EXIST "$cmd"] } {
      eval $cmd
   }
}


#=============================================================
proc PB_CMD_kin_init_rotary { } {
#============================================================
PB_CMD_XXX_kin_init_rotary
}


#=============================================================
proc PB_CMD_kin_set_csys { } {
#=============================================================
# - For mill post -
#

  # Output NC code according to CSYS
   if { [CMD_EXIST PB_CMD_set_csys] } {
      PB_CMD_set_csys
   }

  # Overload IKS params from machine model.
   PB_CMD_reload_iks_parameters

  # In case Axis Rotation has been set to "reverse"
   if { [CMD_EXIST PB_CMD_reverse_rotation_vector] } {
      PB_CMD_reverse_rotation_vector
   }
}


#=============================================================
proc PB_CMD_kin_start_of_path { } {
#============================================================
PB_CMD_XXX_kin_start_of_path
}


#=============================================================
proc PB_CMD_kin_start_of_program { } {
#============================================================
PB_CMD_XXX_kin_start_of_program
}


#=============================================================
proc PB_CMD_linear_move { } {
#=============================================================
#  This command is executed automatically by other functions
#  to output a linear move.
#
#  --> Do NOT attach this command to any event marker!
#  --> Do NOT change the name of this command!
#
#
#  This command, when present in the post, will be used for
#     simulated cycles feed moves
#     mill/turn mill linearization
#     four and five axis retract and re-engage
#

   MOM_do_template linear_move
}


#=============================================================
proc PB_CMD_log_revisions { } {
#=============================================================
# Dummy command to log changes in this post --
#
# 02-26-09 gsl - Initial version
#
}


#=============================================================
proc PB_CMD_negate_R_value { } {
#=============================================================
# This command negates the value of radius when the included angle
# of an arc is greater than 180.
#
# ==> This comamnd may be added to the Circular Move event for a post
#     of Fanuc controller when the R-style circular output format is used.
#
# 10-05-11 gsl - (pb801 IR2178985) Initial version
#

   global mom_arc_angle mom_arc_radius

   if [expr $mom_arc_angle > 180.0] {
      set mom_arc_radius [expr -1*$mom_arc_radius]
   }
}


#=============================================================
proc PB_CMD_nurbs_end_of_program { } {
#=============================================================
  global nurbs_move_flag

  if {[info exists nurbs_move_flag]} {MOM_output_literal "G05 P0"}
}


#=============================================================
proc PB_CMD_nurbs_initialize { } {
#=============================================================
#
#  You will need to activate nurbs motion in Unigraphics CAM under
#  machine control to generate nurbs events.
#
#  This procedure is used to establish nurbs parameters.  It must be
#  placed in the Start of Program marker to output nurbs.
#

uplevel #0 {

  set mom_kin_nurbs_output_type              BSPLINE

  MOM_reload_kinematics

proc MOM_nurbs_move {} {
#_______________________________________________________________________________
# This procedure is executed for each nurbs move.
#_______________________________________________________________________________
  global mom_nurbs_knot_count
  global mom_nurbs_point_count
  global mom_nurbs_order

  global nurbs_knot_count
  global nurbs_precision
  global nurbs_move_flag
  global anchor_flag

  if {![info exists nurbs_move_flag]} {
    MOM_output_literal "G05 P10000"
    set nurbs_move_flag 1
  }

  FEEDRATE_SET
  if {![info exists anchor_flag]} {
    MOM_do_template anchor_point
    set anchor_flag 0
  }

  set nurbs_knot_count 0
  MOM_force once G_motion order X Y Z

  while {$nurbs_knot_count < $mom_nurbs_point_count} {
    MOM_do_template nurbs
    set nurbs_knot_count [expr $nurbs_knot_count + 1]
  }

  while {$nurbs_knot_count < $mom_nurbs_knot_count} {
    MOM_do_template knots
    set nurbs_knot_count [expr $nurbs_knot_count + 1]
  }
}




}
}


#=============================================================
proc PB_CMD_opredelenie_nomera_cycle { } {
#=============================================================
global nomer_cycla  mom_cycle_retract_mode mom_sys_cycle_ret_code
incr nomer_cycla

#MOM_output_literal "nomer_cycla $nomer_cycla"

#MOM_output_literal "mom_cycle_retract_mode $mom_cycle_retract_mode"
#MOM_output_literal "mom_sys_cycle_ret_code(mom_cycle_retract_mode) $mom_sys_cycle_ret_code($mom_cycle_retract_mode)"
}


#=============================================================
proc PB_CMD_opredelenie_oxlagdeniya { } {
#=============================================================
global mom_coolant_mode mom_coolant_status vkluchenie_SOG
global mom_sys_coolant_code M_cod_coolant M_cod_coolant_off


if {$vkluchenie_SOG==1} {
#set mom_sys_coolant_code($mom_coolant_status) "$M_cod_coolant"
set mom_sys_coolant_code(OFF)                  "$M_cod_coolant_off"
}
}


#=============================================================
proc PB_CMD_pause { } {
#=============================================================
  set cam_aux_dir  [MOM_ask_env_var UGII_CAM_AUXILIARY_DIR]

  if { [file exists ${cam_aux_dir}ugwish.exe] && [file exists ${cam_aux_dir}mom_pause.tcl] } {
    exec ${cam_aux_dir}ugwish.exe ${cam_aux_dir}mom_pause.tcl
  }
}


#=============================================================
proc PB_CMD_proverka_imeni_operacii { } {
#=============================================================
global mom_operation_name
global mom_warning_info oper

set oper $mom_operation_name

if {[string match "*COPY*" $mom_operation_name] || [string match "*~*" $mom_operation_name]} {
    set mom_warning_info "В имени операции ''$mom_operation_name'' недопустимо наличие COPY_COPY_COPY... или служебного символа ''~''."
    MOM_output_to_listing_device $mom_warning_info
    PB_CMD_Messages
    MOM_abort "Переименуйте операцию ''$mom_operation_name'' !!!!!!"
}

set mom_warning_info " "
}


#=============================================================
proc PB_CMD_proverka_nomera_instrumenta { } {
#=============================================================
global mom_warning_info oper mom_tool_number smena_instr

#if {$mom_tool_number >48} {
#    set mom_warning_info "В операции ''$oper'' недопустимое значение номера инструмента. Макс. допустимое значение 48"
#    MOM_output_to_listing_device $mom_warning_info
#    PB_CMD_Messages
#    MOM_abort "Привышение допустимого значения номера инструмента!!!!!!"
#}
set smena_instr 1
}


#=============================================================
proc PB_CMD_proverka_prefun_v_cikle { } {
#=============================================================
global mom_warning_info oper  mom_prefun mom_operation_type mom_cycle_status


if {[string match "Point to Point" $mom_operation_type] && $mom_prefun==5 && $mom_cycle_status=="ON"} {
    set mom_warning_info "В операции ''$oper'' выполняется осевой цикл."
        append mom_warning_info "\nПри использовании осевых циклов Prefun со значением 5 использовать не допустимо"
    MOM_output_to_listing_device $mom_warning_info
    PB_CMD_Messages
    MOM_abort "Не допустимо использовать Prefun со значением 5!!!!!!"
}

MOM_force once R
}


#=============================================================
proc PB_CMD_reload_iks_parameters { } {
#=============================================================
# This command overloads new IKS params from a machine model.(NX4)
# It will be executed automatically at the start of each path
# or when CSYS has changed.
#
return
   global mom_csys_matrix
   global mom_kin_iks_usage

  #----------------------------------------------------------
  # Set a classification to fetch kinematic parameters from
  # a particular set of K-components of a machine.
  # - Default is NONE.
  #----------------------------------------------------------
   set custom_classification NONE

   if { [info exists mom_kin_iks_usage] && $mom_kin_iks_usage == 1 } {
      if [info exists mom_csys_matrix] {
         if [llength [info commands MOM_validate_machine_model] ] {
            if { ![string compare "TRUE" [MOM_validate_machine_model]] } {
               MOM_reload_iks_parameters "$custom_classification"
               MOM_reload_kinematics
            }
         }
      }
   }
}


#=============================================================
proc PB_CMD_reposition_move { } {
#=============================================================
#  This command is used by rotary axis retract to reposition the
#  rotary axes after the tool has been fully retracted.
#
#  You can modify the this command to customize the reposition move.
#  If you need a custom command to be output with this block,
#  you must execute a call a the custom command either before or after
#  the MOM_do_template command.
#
   MOM_suppress once X Y Z
   MOM_do_template rapid_traverse
}


#=============================================================
proc PB_CMD_reprocess { } {
#=============================================================
global ptp_file_name mom_group_name mom_output_file_basename tool_i
global tool_p_a tool_p_b tool_p_c tool_p_d tool_p_e tool_p_f tool_p_g tool_p_h tool_p_i
global mom_output_file_basename mom_output_file_directory
global mom_group_name
global out_name_prg

global systemTime
set systemTime [clock seconds]

global mom_post_in_simulation
if {$mom_post_in_simulation=="CSE"} {return}

set tmp_file_name "${ptp_file_name}1"
set log_file "${mom_output_file_directory}$mom_output_file_basename.log"

#MOM_output_literal "YYYYYYYYY  $ptp_file_name"

if {[file exists $tmp_file_name]} {
    MOM_remove_file $tmp_file_name
}

MOM_close_output_file $ptp_file_name
file rename $ptp_file_name $tmp_file_name
set ifile [open $tmp_file_name r]
set ofile [open $ptp_file_name w]

puts $ofile "%"

global mom_machine_time mom_group_name mom_operation_name
global mom_tool_count mom_tool_use
global tool_data_name tool_data_diameter tool_data_corner1_radius
global mom_output_file_basename
global mom_logname mom_ug_version mom_date mom_part_name mom_machine_name
global machine serial_number_machine
global mom_parent_group_name
global mom_oper_program

global mom_operator_message_defined
global mom_operator_message
global operator_msg_start
global operator_msg_start_flag

global is_name_O
set is_name_O "%"
#set is_name_O "0"
#set is_name_O [regexp -nocase -- {[o]} $mom_output_file_basename]


if {[info exists mom_group_name]} {
    set out_name_prg "$mom_group_name"
} else {
    set out_name_prg "$mom_oper_program"
    #set out_name_prg " "
}

#if {$is_name_O == "0"} {puts $ofile "O$mom_output_file_basename\($out_name_prg\)"}
#if {$is_name_O == "1"} {puts $ofile "<$mom_output_file_basename>"}
puts $ofile "<$mom_output_file_basename>"

#if { [info exists mom_operator_message_defined] && $mom_operator_message_defined == 1 } {
#puts $ofile "+++++++++"

    if {$operator_msg_start_flag == "ON"} {
        puts $ofile "([string toupper $operator_msg_start])"
    }
#}

set machineStrLength [string length $machine]

for {set i 1} {$i <= $machineStrLength} {incr i} {
    regsub "_" $machine " " machine
}

puts $ofile "(DATE: [clock format $systemTime -format {%d.%m.%Y}] [clock format $systemTime -format {%H:%M:%S}] USER: [string toupper $mom_logname])"
#puts $ofile "(TIME - [clock format $systemTime -format {%H.%M.%S}])"
#puts $ofile "(USER - [string toupper $mom_logname])"
puts $ofile "(POSTPROCESSOR: [string toupper $machine])"

#----------------------------------------------------------------------------
global machine_time sum_all_time cut_time rapid_time m_time_tool_list
global tool_list
global tool_p_T tool_p_a tool_p_b tool_p_c tool_p_d tool_p_e tool_p_f tool_p_g tool_p_h

#puts $ofile "(MACHINE TIME - [format "%.3f" $machine_time] MIN)"
#puts $ofile "(CUTTING TIME - [format "%.3f" $sum_all_time] MIN)"
#puts $ofile "(MACHINE TIME: [format "%.3f" $machine_time] H)"

puts $ofile "(MACHINE TIME: [format "%.3f" [expr $machine_time/60]] H)"

puts $ofile "(CUTTING TIME - [format "%f" $sum_all_time] H)"

#puts $ofile "(KORREKCIA INSTRUMENTA NA KONTUR)"
#puts $ofile "(V TABLICE INSTRUMENTA RADIUS INSTRUMENTA)"

puts $ofile "(----------- TOOL LIST -----------)"
for { set nn 0 } { $nn < [llength $tool_list]} {incr nn} {
# вывод параметров инструмента с именем инструмента

#puts $ofile "(T[format "%.2d" $tool_p_T($nn)] [lindex $tool_list $nn] $tool_p_a($nn)$tool_p_d($nn) TIME: [format "%.3f" [expr $cut_time($nn)/60]] H)"

puts $ofile "(TOOL NAME - [format "%s %s%s%s%s%s%s%s%s" [lindex $tool_list $nn] $tool_p_a($nn) $tool_p_b($nn) $tool_p_c($nn) $tool_p_d($nn) $tool_p_e($nn) $tool_p_f($nn) $tool_p_g($nn) $tool_p_h($nn)])"
puts $ofile "(CUTTING TIME [format "%.3f" $cut_time($nn)] MIN  RAPID TIME [format "%.3f" $rapid_time($nn)] MIN)"
#puts $ofile "(CUTTING TIME [format "%.3f" $cut_time($nn)] H  RAPID TIME [format "%.3f" $rapid_time($nn)] H)"
#puts $ofile "(TOOL NUMBER - [format "%s %s%s%s%s%s%s%s%s" T$tool_p_T($nn) $tool_p_a($nn) $tool_p_b($nn) $tool_p_c($nn) $tool_p_d($nn) $tool_p_e($nn) $tool_p_f($nn) $tool_p_g($nn) $tool_p_h($nn)])"

}
puts $ofile "(--------- END TOOL LIST ---------)"
puts $ofile " "

while {[gets $ifile buf] > 0} {puts $ofile $buf}

puts $ofile "%"

close $ifile
close $ofile

MOM_remove_file $tmp_file_name
MOM_open_output_file $ptp_file_name

}


#=============================================================
proc PB_CMD_reprocess_1 { } {
#=============================================================
global ptp_file_name mom_definition_file_name  mom_tool_count mom_tool_use tool_data_name tool_data_diameter tool_data_corner1_radius
global tmp_mess_file name_operation mom_warning_info mom_output_file_directory
global mom_output_file_suffix mom_group_name mom_output_file_basename tool_i tool_array
global tool_p_a tool_p_b tool_p_c tool_p_d tool_p_e tool_p_f tool_p_g tool_p_h tool_p_i tool_p_T
global OTKL_TOOL_VAR Variable_TOOL
global mom_TOOL_VAR_OFF_UDE_status
global mom_SVH_850_UDE_PROGRAMM_HEADER_OFF_STATUS
global mom_post_in_simulation
global post_version

if {$mom_post_in_simulation == "CSE"} {return}

set tmp_file_name "${ptp_file_name}_"

if {[file exists $tmp_file_name]} {
    MOM_remove_file $tmp_file_name
}

MOM_close_output_file $ptp_file_name
file rename $ptp_file_name $tmp_file_name
set ifile [open $tmp_file_name r]
set ofile [open $ptp_file_name w]

global mom_machine_time mom_group_name mom_operation_name
global mom_tool_count mom_tool_use
global tool_data_name tool_data_diameter tool_data_corner1_radius
global mom_output_file_basename
global mom_logname mom_ug_version mom_date mom_part_name mom_machine_name

puts $ofile "%"
puts $ofile "<$mom_output_file_basename>"
if {[info exists mom_operation_name] == 0} { set mom_operation_name "" }
if {[info exists mom_group_name] == 0} { set mom_group_name $mom_operation_name }

if { ![info exists mom_SVH_850_UDE_PROGRAMM_HEADER_OFF_STATUS] || $mom_SVH_850_UDE_PROGRAMM_HEADER_OFF_STATUS == "INACTIVE"} {
    puts $ofile "(Date:$mom_date User:$mom_logname)"
    puts $ofile "(MACHINE: SELICA SVH-850 MITSUBISHI M70 KIROV AVITEK CEX 26; S/N:JH085240M OC-63)"
    puts $ofile "(POSTPROCESSOR CLIO-SOFT V$post_version)"
}

#==============================================================

global nomer_tool_spisok n mom_tool_number sum_all_time mom_event_time mom_tool_use
global sum_all_time_rapid cut_time rapid_time
global mom_kin_tool_change_time count_toolchange time_smen machine_time


for {set n 0} {$n < $tool_i} {incr n} {
set sum_all_time [expr $cut_time($n) + $sum_all_time]
}


for {set n 0} {$n < $tool_i} {incr n} {
set sum_all_time_rapid [expr $rapid_time($n) + $sum_all_time_rapid]
}


set time_smen [expr $count_toolchange * $mom_kin_tool_change_time * 0.0166666]

set machine_time [expr $sum_all_time + $sum_all_time_rapid + $time_smen ]
#=====================================================================

if { ![info exists mom_SVH_850_UDE_PROGRAMM_HEADER_OFF_STATUS] || $mom_SVH_850_UDE_PROGRAMM_HEADER_OFF_STATUS == "INACTIVE"} {

    puts $ofile "(MACHINE TIME: [format "%.3f" $machine_time] MIN)"
    puts $ofile "(CUTTING TIME: [format "%.3f" $sum_all_time] MIN)"

    puts $ofile "(---------------  TOOL LIST  ---------------)"

    for { set nn 0 } { $nn < $tool_i } {incr nn} {
            if {[hiset mom_tool_use($nn,0)] && [hiset mom_tool_use($nn,1)]} {
                set a [scan $mom_tool_use($nn,0) %d tn]
                set mom_tool_use($nn,1) [expr $mom_tool_use($nn,1) * 2]
          puts $ofile "(TOOL NUMBER: [format "%s %s%s%s%s%s%s%s%s" T$tool_p_T($nn) $tool_p_a($nn) $tool_p_b($nn) $tool_p_c($nn) $tool_p_d($nn) $tool_p_e($nn) $tool_p_f($nn) $tool_p_g($nn) $tool_p_h($nn)])"
                puts $ofile "(CUTTING TIME [format "%.3f" $cut_time($nn)] MIN || RAPID TIME [format "%.3f" $rapid_time($nn)] MIN )"
            }
    }
    puts $ofile "(-------------  END TOOL LIST  -------------)"
    puts $ofile " "
}

########   Вывод номера инструмента через переменные   ########
global OTKL_TOOL_VAR tool_data_name_1
if {$OTKL_TOOL_VAR==1} {
    puts $ofile "(----------  VARIABLES FOR TOOLS  ----------)"

    for { set nn 0 } { $nn < $tool_i } {incr nn} {
          if {[hiset mom_tool_use($nn,0)] && [hiset mom_tool_use($nn,1)]} {
            set a [scan $mom_tool_use($nn,0) %d tn]
            set mom_tool_use($nn,1) [expr $mom_tool_use($nn,1) * 2]
        puts $ofile "#$Variable_TOOL = [format "%.0f" $mom_tool_use($nn,0)]  ([format "%s %s%s%s%s%s%s%s%s" T$tool_p_T($nn) $tool_p_a($nn) $tool_p_b($nn) $tool_p_c($nn) $tool_p_d($nn) $tool_p_e($nn) $tool_p_f($nn) $tool_p_g($nn) $tool_p_h($nn)])"
          incr Variable_TOOL
      }
    }

    puts $ofile "(-------------------------------------------)"
}
###############################################################

while { [gets $ifile buf] > 0 } {
puts $ofile $buf
    }


    close $ifile
    close $ofile
    MOM_remove_file $tmp_file_name
    MOM_open_output_file $ptp_file_name
}


#=============================================================
proc PB_CMD_restore_work_plane_change { } {
#=============================================================
#<02-18-08 gsl> Restore work plane change flag, if being disabled due to a simulated cycle.

   global mom_user_work_plane_change mom_sys_work_plane_change
   global mom_user_spindle_first spindle_first

   if { [info exists mom_user_work_plane_change] } {
      set mom_sys_work_plane_change $mom_user_work_plane_change
      set spindle_first $mom_user_spindle_first
      unset mom_user_work_plane_change
      unset mom_user_spindle_first
   }
}


#=============================================================
proc PB_CMD_retract_move { } {
#=============================================================
#  This command is used by rotary axis retract to move away from
#  the part.  This move is a three axis move along the tool axis at
#  a retract feedrate.
#
#  You can modify the this command to customize the retract move.
#  If you need a custom command to be output with this block,
#  you must execute a call to the custom command either before or after
#  the MOM_do_template command.
#
#  If you need to modify the x,y or z locations you will need to do the
#  following.  (without the #)
#
#  global mom_pos
#  set mom_pos(0) 1.0
#  set mom_pos(1) 2.0
#  set mom_pos(2) 3.0

   MOM_do_template linear_move
}


#=============================================================
proc PB_CMD_reverse_rotation_vector { } {
#=============================================================
# This command fixes the vectors of rotary axes.
# It will be executed automatically when present in the post.
#
# --> Do not attach this command to any event marker!
#

   global mom_kin_iks_usage
   global mom_csys_matrix

   set reverse_vector 0

   if { [info exists mom_kin_iks_usage] && $mom_kin_iks_usage == 1 } {
      if { [info exists mom_csys_matrix] } {
         if { [llength [info commands MOM_validate_machine_model] ] } {
            if { ![string compare "TRUE" [MOM_validate_machine_model]] } {
               set reverse_vector 1
            }
         }
      }
   }

   if $reverse_vector {

     global mom_kin_4th_axis_vector mom_kin_5th_axis_vector
     global mom_kin_4th_axis_rotation mom_kin_5th_axis_rotation

      foreach axis { 4th_axis 5th_axis } {

         if { [info exists mom_kin_${axis}_rotation] && [string match "reverse" [set mom_kin_${axis}_rotation]] } {

            if { [info exists mom_kin_${axis}_vector] } {
               foreach i { 0 1 2 } {
                  set mom_kin_${axis}_vector($i) [expr -1 * [set mom_kin_${axis}_vector($i)]]
               }
            }
         }
      }

      MOM_reload_kinematics
   }
}


#=============================================================
proc PB_CMD_revert_dual_head_kin_vars { } {
#=============================================================
# Only dual-head 5-axis mill posts will be affected by this
# command.
#
# This command reverts kinematic parameters for dual-head 5-axis
# mill posts to maintain compatibility and to allow the posts
# to run in UG/Post prior to NX3.
#
# Attributes of the 4th & 5th Addresses, their locations in
# the Master Word Sequence and all the Blocks that use these
# Addresses will be reconditioned with call to
#
#     PB_swap_dual_head_elements
#
#-------------------------------------------------------------
# 04-15-05 gsl - Added for PB v3.4
#-------------------------------------------------------------

   global mom_kin_machine_type


   if { ![string match  "5_axis_dual_head"  $mom_kin_machine_type] } {
return
   }


   set var_list { ang_offset center_offset(0) center_offset(1) center_offset(2) direction incr_switch leader limit_action max_limit min_incr min_limit plane rotation zero }

   set center_offset_set 0

   foreach var $var_list {
     # Global declaration
      if { [string match "center_offset*" $var] } {
         if { !$center_offset_set } {
            global mom_kin_4th_axis_center_offset mom_kin_5th_axis_center_offset
            set center_offset_set 1
         }
      } else {
         global mom_kin_4th_axis_[set var] mom_kin_5th_axis_[set var]
      }

     # Swap values
      set val [set mom_kin_4th_axis_[set var]]
      set mom_kin_4th_axis_[set var] [set mom_kin_5th_axis_[set var]]
      set mom_kin_5th_axis_[set var] $val
   }

  # Update kinematic parameters
   MOM_reload_kinematics


  # Swap address leaders
   global mom_sys_leader

   set val $mom_sys_leader(fourth_axis)
   set mom_sys_leader(fourth_axis) $mom_sys_leader(fifth_axis)
   set mom_sys_leader(fifth_axis)  $val

  # Swap elements in definition file
   if { [llength [info commands PB_swap_dual_head_elements] ] } {
      PB_swap_dual_head_elements
   }
}


#=============================================================
proc PB_CMD_revise_new_iks { } {
#=============================================================
# This command is executed automatically, which allows you
# to change the default IKS parameters or disable the IKS
# service completely.
#
# *** Do not attach this command to any event marker! ***
#
   global mom_kin_iks_usage
   global mom_kin_rotary_axis_method
   global mom_kin_spindle_axis
   global mom_kin_4th_axis_vector
   global mom_kin_5th_axis_vector


  # Uncomment next statement to disable new IKS service
  set mom_kin_iks_usage           0


  # Uncomment next statement to change rotary solution method
  # set mom_kin_rotary_axis_method  "ZERO"


  # Uncomment next statement, if any parameter above has changed.
  MOM_reload_kinematics
}


#=============================================================
proc PB_CMD_run_postprocess { } {
#=============================================================
# This is an example showing how MOM_run_postprocess can be used.
# It can be called in the Start of Program event (or anywhere)
# to process the same objects being posted with a secondary post.
#
# ==> It's advisable NOT to use the active post and the same
#     output file for this secondary posting process.
# ==> Ensure legitimate and fully qualified post processor and
#     output file are specified with the command.
#

#+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
# CAUTION - Uncomment next line to activate this function!
return
#+++++++++++++++++++++++++++++++++++++++++++++++++++++++++

   MOM_run_postprocess "[file dirname $::mom_event_handler_file_name]/MORI_HORI_Sub.tcl"\
                       "[file dirname $::mom_event_handler_file_name]/MORI_HORI_Sub.def"\
                       "${::mom_output_file_directory}sub_program.out"
}


#=============================================================
proc PB_CMD_set_csys { } {
#=============================================================
#
#  This custom command will output the code needed to cause a
#  coordinate system transformation on the control.  Starting in NX2 a
#  MOM_set_csys event with a coordinate system type and matrix will be
#  output at the start of every tool path where the MCS changes.  If the
#  coordinate system type is CSYS, the coordinate system will be converted
#  into the rotations and translations needed.
#
#  This custom command can be modified to output the code needed for
#  a specific control. In this command, the codes are included for
#  Fanuc, Siemens, Heidenhain and Mazatrol controllers.
#
#  This custom command is used primarily for head/table or head/head
#  five-axis machines.
#
#
#  Import this command to the post. It will be executed automatically in
#  MOM_set_csys event handler.
#
#
#  Revisions
# 04-30-09 gsl - Retain current coordinate system type in mom_sys_coordinate_system_status
#

  return
  set type siemens

#
#  Choices are fanuc, siemens, heidenhain_iso, heidenhain_conv, mazatrol
#  These custom commands are intended for general cases.  You may find that
#  you need to make some adjustments to get the desired output.
#

  global mom_kin_coordinate_system_type
  global mom_sys_coordinate_system_status


  # Current MCS is not rotated
  if { [string compare "CSYS" $mom_kin_coordinate_system_type] } {

    # Issue instructions to cancel MCS rotation, if rotated previously.
    if { [info exists mom_sys_coordinate_system_status] && ![string compare "CSYS" $mom_sys_coordinate_system_status] } {

      if { ![string compare "fanuc" $type] } {

        MOM_output_literal "G69"

      } elseif { ![string compare "siemens" $type] } {

        #MOM_output_literal "TRANS X0.0 Y0.0 Z0.0"
        #MOM_output_literal "ROT X0.0 Y0.0 Z0.0"

      } elseif { ![string compare "heidenhain_iso" $type] } {

        #MOM_output_literal "G7 L1=1 X5 0.0 Y5 0.0 Z5 0.0 A5 0.0 B5 0.0 C5 0.0"

      } elseif { ![string compare "heidenhain_conv" $type] } {

        #MOM_output_literal "CYCL DEF 19.0"
        #MOM_output_literal "CYCL DEF 19.1 A0.0 B0.0 C0.0"
        #MOM_output_literal "CYCL DEF 19.0"
        #MOM_output_literal "CYCL DEF 19.1"
        #MOM_output_literal "CYCL DEF 7.0"
        #MOM_output_literal "CYCL DEF 7.1"
        #MOM_output_literal "CYCL DEF 7.2"
        #MOM_output_literal "CYCL DEF 7.3"

      } elseif { ![string compare "mazatrol" $type] } {

        #MOM_output_literal "G69.5"
      }
    }

return
  }


  # Retain current MCS type
  set mom_sys_coordinate_system_status  $mom_kin_coordinate_system_type


  set decimals 4
  set rotary_decimals 3


  global mom_csys_matrix
  global RAD2DEG

  set m0 $mom_csys_matrix(0)
  set m1 $mom_csys_matrix(1)
  set m3 $mom_csys_matrix(3)
  set m4 $mom_csys_matrix(4)
  set m6 $mom_csys_matrix(6)
  set m7 $mom_csys_matrix(7)
  set m8 $mom_csys_matrix(8)

  set cos_b_sq [expr $m0*$m0 + $m3*$m3]

  if { [EQ_is_equal $cos_b_sq 0.0] } {

    set cos_b 0.0
    set cos_c 1.0
    set cos_a $m4
    set sin_c 0.0

    if { $m6 < 0.0 } {

        set sin_b 1.0
        set sin_a $m1

    } else {

        set sin_b -1.0
        set sin_a [expr -$m3]

    }

  } else {

    set cos_b [expr sqrt($cos_b_sq)]
    set sin_b [expr -$m6]

    set cos_a [expr $m8/$cos_b]
    set sin_a [expr $m7/$cos_b]

    set cos_c [expr $m0/$cos_b]
    set sin_c [expr $m3/$cos_b]

  }

  set A [expr -atan2($sin_a,$cos_a)*$RAD2DEG]
  set B [expr -atan2($sin_b,$cos_b)*$RAD2DEG]
  set C [expr -atan2($sin_c,$cos_c)*$RAD2DEG]
  if { [EQ_is_lt $A 0.0] } { set A [expr $A+360.0] }
  if { [EQ_is_lt $B 0.0] } { set B [expr $B+360.0] }
  if { [EQ_is_lt $C 0.0] } { set C [expr $C+360.0] }

  set X [format "%.${decimals}f" $mom_csys_matrix(9)]
  set Y [format "%.${decimals}f" $mom_csys_matrix(10)]
  set Z [format "%.${decimals}f" $mom_csys_matrix(11)]
  set A [format "%.${rotary_decimals}f" $A]
  set B [format "%.${rotary_decimals}f" $B]
  set C [format "%.${rotary_decimals}f" $C]

  #MOM_output_literal "X=$X Y=$Y Z=$Z A=$A  B=$B  C=$C"

  #set m0 [format "%.3f" $mom_csys_matrix(0)]
  #set m1 [format "%.3f" $mom_csys_matrix(1)]
  #set m2 [format "%.3f" $mom_csys_matrix(2)]
  #set m3 [format "%.3f" $mom_csys_matrix(3)]
  #set m4 [format "%.3f" $mom_csys_matrix(4)]
  #set m5 [format "%.3f" $mom_csys_matrix(5)]
  #set m6 [format "%.3f" $mom_csys_matrix(6)]
  #set m7 [format "%.3f" $mom_csys_matrix(7)]
  #set m8 [format "%.3f" $mom_csys_matrix(8)]
  #MOM_output_literal "m0=$m0 m1=$m1 m2=$m2"
  #MOM_output_literal "m3=$m3 m4=$m4 m5=$m5"
  #MOM_output_literal "m6=$m6 m7=$m7 m8=$m8"

  global mom_kin_4th_axis_plane
  global mom_kin_5th_axis_plane
  global mom_kin_4th_axis_direction
  global mom_kin_5th_axis_direction
  global mom_kin_4th_axis_leader
  global mom_kin_5th_axis_leader
  global mom_kin_4th_axis_min_limit
  global mom_kin_4th_axis_max_limit
  global mom_kin_5th_axis_min_limit
  global mom_kin_5th_axis_max_limit
  global mom_out_angle_pos
  global mom_prev_out_angle_pos
  global mom_sys_leader
  global mom_pos
  global mom_warning_info

  switch $mom_kin_4th_axis_plane {
    XY { set mom_pos(3) $C }
    ZX { set mom_pos(3) $B }
    YZ { set mom_pos(3) $A }
  }

  switch $mom_kin_5th_axis_plane {
    XY { set mom_pos(4) $C }
    ZX { set mom_pos(4) $B }
    YZ { set mom_pos(4) $A }
  }

  if { ![info exists mom_prev_out_angle_pos(0)] } {
    set mom_prev_out_angle_pos(0) [MOM_ask_address_value fourth_axis]
    if { ![string compare "" $mom_prev_out_angle_pos(0)] } {
      set mom_prev_out_angle_pos(0) 0.0
    }
  }
  if { ![info exists mom_prev_out_angle_pos(1)] } {
    set mom_prev_out_angle_pos(1) [MOM_ask_address_value fifth_axis]
    if { ![string compare "" $mom_prev_out_angle_pos(1)] } {
      set mom_prev_out_angle_pos(1) 0.0
    }
  }

  set mom_out_angle_pos(0) [ROTSET $mom_pos(3) $mom_prev_out_angle_pos(0)  $mom_kin_4th_axis_direction  $mom_kin_4th_axis_leader  mom_sys_leader(fourth_axis)  $mom_kin_4th_axis_min_limit  $mom_kin_4th_axis_max_limit]

  set mom_out_angle_pos(1) [ROTSET $mom_pos(4) $mom_prev_out_angle_pos(1)  $mom_kin_5th_axis_direction   $mom_kin_5th_axis_leader   mom_sys_leader(fifth_axis)  $mom_kin_5th_axis_min_limit  $mom_kin_5th_axis_max_limit]

  PB_CMD_fourth_axis_rotate_move
  PB_CMD_fifth_axis_rotate_move

  if { ![string compare "siemens" $type] } {

    MOM_output_literal "TRANS X$X Y$Y Z$Z"
    set rot ""

    if { [string compare "undefined" $A] } { set rot "ROT X$A" }
    if { [string compare "undefined" $B] } { set rot "$rot ROT Y$B" }
    if { [string compare "undefined" $C] } { set rot "$rot ROT Z$C" }

    if { [string compare "" $rot] } {
      MOM_output_literal $rot
    }

  } elseif { ![string compare "fanuc" $type] } {

    if { ![EQ_is_equal $A 0.0] && ![EQ_is_equal $B 0.0] && ![EQ_is_equal $C 0.0] } {
      set mom_warning_info "Invalid coordinate system.  Unable to determine correct rotations."
      MOM_catch_warning
    } else {
      set a 0
      set b 0
      if { ![EQ_is_equal $A 0.0] } {
        MOM_output_literal "G68 X$X Y$Y Z$Z I1 J0 K0 R$A"
        set a 1
      }
      if { ![EQ_is_equal $B 0.0] } {
        if {$a == 0} {
          MOM_output_literal "G68 X$X Y$Y Z$Z I0 J1 K0 R$B"
        } else {
          MOM_output_literal "G68 I0 J1 K0 R$B"
        }
        set b 1
      }
      if { ![EQ_is_equal $C 0.0] } {
        if {$a == 0 && $b == 0} {
          MOM_output_literal "G68 X$X Y$Y Z$Z I0 J0 K1 R$C"
        } else {
          MOM_output_literal "G68 I0 J0 K1 R$C"
        }
      }
    }

  } elseif { ![string compare "heidenhain_iso" $type] } {

    MOM_output_literal "G7 L1=1 X5 $X Y5 $Y Z5 $Z A5 $A B5 $B C5 $C"

  } elseif { ![string compare "heidenhain_conv" $type] } {

    MOM_output_literal "CYCL DEF 19.0"
    MOM_output_literal "CYCL DEF 19.1 A0.0 B0.0 C0.0"
    MOM_output_literal "CYCL DEF 19.0"
    MOM_output_literal "CYCL DEF 19.1"
    MOM_output_literal "CYCL DEF 7.0"
    MOM_output_literal "CYCL DEF 7.1"
    MOM_output_literal "CYCL DEF 7.2"
    MOM_output_literal "CYCL DEF 7.3"
    MOM_output_literal "L Z0.0 F MAX M92"
    MOM_output_literal "L X0.0 Y0.0 F MAX M92"
    MOM_output_literal "CYCL DEF 7.0"
    MOM_output_literal "CYCL DEF 7.1 #1"
    MOM_output_literal "CYCL DEF 7.0"
    MOM_output_literal "CYCL DEF 7.1 X$X"
    MOM_output_literal "CYCL DEF 7.2 Y$Y"
    MOM_output_literal "CYCL DEF 7.3 Z$Z"
    MOM_output_literal "CYCL DEF 19.0"
    MOM_output_literal "CYCL DEF 19.1 A$A B$B C$C"
    MOM_output_literal "L B+Q121 C+Q122 F MAX"

  } elseif { ![string compare "mazatrol" $type] } {

#
#  This is only valid on an Integrex type B axis.  The A and C axes
#  cannot be used.
#
    if { ![EQ_is_equal $A 0.0] || ![EQ_is_equal $C 0.0] } {
      global mom_warning_info
      set mom_warning_info "Invalid coordinate system.  Unable to configure G125 blocks."
      MOM_catch_warning
    } elseif { ![EQ_is_equal $B 0.0] } {
      MOM_output_literal "G125 X$X Y$Y Z$Z B$B R1 S0"
    }
  }
}


#=============================================================
proc PB_CMD_set_cycle_plane { } {
#=============================================================
#
# Use this command to determine and output proper plane code
# when G17/18/19 is used in the cycle definition.
#


 #+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 # Next option can be set to 1, if the address of cycle's
 # principal axis needs to be suppressed. (Ex. siemens controller)
 #+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
  set suppress_principal_axis 0


 #++++++++++++++++++++++++++++++++++++++++++++++++++++++
 # Next option can be set to 1, if the plane code needs
 # to be forced out @ the start of every set of cycles.
 #++++++++++++++++++++++++++++++++++++++++++++++++++++++
  set force_plane_code 0


  global mom_kin_machine_type
  global mom_kin_4th_axis_type mom_kin_4th_axis_plane
  global mom_kin_5th_axis_type
  global mom_tool_axis mom_sys_spindle_axis mom_kin_spindle_axis
  global mom_pos
  global mom_cycle_spindle_axis mom_cutcom_plane mom_pos_arc_plane


 # Default cycle spindle axis to Z
  set mom_cycle_spindle_axis 2


  if { ![string match "*3_axis_mill*" $mom_kin_machine_type] } {

    if { ![string compare "Head" $mom_kin_4th_axis_type] } {

      if [EQ_is_equal [expr abs($mom_tool_axis(0))] 1.0] {
        set mom_cycle_spindle_axis 0
      }

      if [EQ_is_equal [expr abs($mom_tool_axis(1))] 1.0] {
        set mom_cycle_spindle_axis 1
      }

      if { ![string compare "Table" $mom_kin_5th_axis_type] } {

        if [EQ_is_equal [expr abs($mom_pos(3))] 90.0] {

          switch $mom_kin_4th_axis_plane {
            "YZ" {
              set mom_cycle_spindle_axis 1
            }
            "ZX" {
              set mom_cycle_spindle_axis 0
            }
          }
        }
      }
    }
  }


  switch $mom_cycle_spindle_axis {
    0 {
      set mom_cutcom_plane  YZ
      set mom_pos_arc_plane YZ
      set principal_axis X
    }
    1 {
      set mom_cutcom_plane  ZX
      set mom_pos_arc_plane ZX
      set principal_axis Y
    }
    2 {
      set mom_cutcom_plane  XY
      set mom_pos_arc_plane XY
      set principal_axis Z
    }
    default {
      set mom_cutcom_plane  UNDEFINED
      set mom_pos_arc_plane UNDEFINED
      set principal_axis ""
    }
  }


  if { $suppress_principal_axis && [string length $principal_axis] > 0 } {
    MOM_suppress once $principal_axis
  }


  if { $force_plane_code } {
    global cycle_init_flag

    if { [info exists cycle_init_flag] && [string match "TRUE" $cycle_init_flag] } {
      MOM_force once G_plane
    }
  }
}


#=============================================================
proc PB_CMD_set_principal_axis { } {
#=============================================================
# This command can be used to determine the principal axis.
#
# => It can be used to determine a proper work plane when the
#    "Work Plane" parameter is not specified with an operation.
#
#
# <06-22-09 gsl> - Extracted from PB_CMD_set_cycle_plane
# <10-09-09 gsl> - Do not define mom_pos_arc_plane unless it doesn't exist.
# <03-10-10 gsl> - Respect tool axis for 3-axis & XZC cases
# <01-21-11 gsl> - Enhance header description
# <07-12-12 gsl> - Find principal axis for XZC-mill from the spindle axis
#

   global mom_cycle_spindle_axis
   global mom_spindle_axis
   global mom_cutcom_plane mom_pos_arc_plane


  # Initialization spindle axis
   global mom_kin_spindle_axis
   global mom_sys_spindle_axis
   if { ![info exists mom_kin_spindle_axis] } {
      set mom_kin_spindle_axis(0) 0.0
      set mom_kin_spindle_axis(1) 0.0
      set mom_kin_spindle_axis(2) 1.0
   }
   if { ![info exists mom_sys_spindle_axis] } {
      VMOV 3 mom_kin_spindle_axis mom_sys_spindle_axis
   }
   if { ![info exists mom_spindle_axis] } {
      VMOV 3 mom_sys_spindle_axis mom_spindle_axis
   }


  # Default cycle spindle axis to Z
   set mom_cycle_spindle_axis 2


  # Respect tool axis only for 3-axis mill
   global mom_kin_machine_type mom_tool_axis
   if [string match "3_axis_mill" $mom_kin_machine_type] {
      VMOV 3 mom_tool_axis spindle_axis
   } else {
      VMOV 3 mom_spindle_axis spindle_axis
   }


   if { [EQ_is_equal [expr abs($spindle_axis(0))] 1.0] } {
      set mom_cycle_spindle_axis 0
   }

   if { [EQ_is_equal [expr abs($spindle_axis(1))] 1.0] } {
      set mom_cycle_spindle_axis 1
   }


   switch $mom_cycle_spindle_axis {
      0 {
         set mom_cutcom_plane  YZ
      }
      1 {
         set mom_cutcom_plane  ZX
      }
      2 {
         set mom_cutcom_plane  XY
      }
      default {
         set mom_cutcom_plane  UNDEFINED
      }
   }

  # Set arc plane when it's not defined
   if { ![info exists mom_pos_arc_plane] || $mom_pos_arc_plane == "" } {
      set mom_pos_arc_plane $mom_cutcom_plane
   }
}


#=============================================================
proc PB_CMD_set_zero { } {
#=============================================================
global mom_fixture_offset_value
global a_zero tekushii_nol smena_nulya
global mom_warning_info oper
global mom_operation_name
global a_zero_name zero_number

set a_zero $mom_fixture_offset_value

if {$a_zero <= 6 && $a_zero >= 1} {
    #MOM_output_literal "G[expr $a_zero + 53]"
    set a_zero_name "[expr $a_zero + 53]"
    #set a_zero_name $a_zero
} elseif {$a_zero >= 101 && $a_zero <= 148} {
     #MOM_output_literal "G54.1P[expr $a_zero - 100]"
     set a_zero_name "54.1P[expr $a_zero - 100]"
} else {
    set mom_warning_info "В операции \"$mom_operation_name\" недопустимый номер нулевой точки!!!"
    append mom_warning_info "\nДопускаются значения:"
    append mom_warning_info "\nот 1 до 6, что соответствует G54 - G59"
    append mom_warning_info "\nот 101 до 148, что соответствует G54.1 P1 - G54.1 P48"
    MOM_output_to_listing_device $mom_warning_info
    MOM_abort "В операции \"$mom_operation_name\" недопустимый номер нулевой точки!!! Допускаются значения: от 1 до 6 и от 101 до 148"
}

if {$tekushii_nol != $a_zero} {
    set smena_nulya 1
    set tekushii_nol $a_zero
} else {
    set smena_nulya 0
}

set zero_number $a_zero
}


#=============================================================
proc PB_CMD_set_zero_1 { } {
#=============================================================
global mom_fixture_offset_value
global a_zero tekushii_nol smena_nulya
global mom_warning_info oper


set a_zero $mom_fixture_offset_value

if {$tekushii_nol != $a_zero} {
    set smena_nulya 1
    set tekushii_nol $a_zero

    if {$a_zero <= 6 && $a_zero >= 1} {
        MOM_output_literal "G[expr $a_zero + 53]"
    } elseif {$a_zero >= 101 && $a_zero <= 148} {
        MOM_output_literal "G54.1P[expr $a_zero - 100]"
    } else {
        set mom_warning_info "В операции \"$oper\" недопустимый номер нулевой точки!!!"
        append mom_warning_info "\nДопускаются значения:"
        append mom_warning_info "\nот 1 до 6, что соответствует G54 - G59"
        append mom_warning_info "\nот 101 до 148, что соответствует G54 P1 - G54 P48"
        MOM_output_to_listing_device $mom_warning_info
        MOM_abort "В операции \"$oper\" недопустимый номер нулевой точки!!! Допускаются значения: от 1 до 6 и от 101 до 148"
}

} else {
    set smena_nulya 0
}

}


#=============================================================
proc PB_CMD_set_zero_OUT { } {
#=============================================================
global mom_fixture_offset_value
global a_zero tekushii_nol smena_nulya
global mom_warning_info oper


set a_zero $mom_fixture_offset_value

    set smena_nulya 1
    set tekushii_nol $a_zero

    if {$a_zero <= 6 && $a_zero >= 1} {
        MOM_output_literal "G[expr $a_zero + 53]"
    } elseif {$a_zero >= 101 && $a_zero <= 148} {
        MOM_output_literal "G54.1P[expr $a_zero - 100]"
    } else {
        set mom_warning_info "В операции \"$oper\" недопустимый номер нулевой точки!!!"
        append mom_warning_info "\nДопускаются значения:"
        append mom_warning_info "\nот 1 до 6, что соответствует G54 - G59"
        append mom_warning_info "\nот 101 до 148, что соответствует G54 P1 - G54 P48"
        MOM_output_to_listing_device $mom_warning_info
        MOM_abort "В операции \"$oper\" недопустимый номер нулевой точки!!! Допускаются значения: от 1 до 6 и от 101 до 148"
}


}


#=============================================================
proc PB_CMD_spindle_off { } {
#=============================================================
# This command is used to avoid to trigger spindle for some operation. i.e. Deep Hole Drilling, Back Countersinking.
#
# 2015-11-23 szl - Initial implementation

  if { [info exists ::mom_spindle_startup_status] && [info exists ::mom_spindle_direction] } {
     if { ![string compare "OFF" $::mom_spindle_startup_status] &&\
          ![string compare "OFF" $::mom_spindle_status] } {

        set ::mom_spindle_direction "OFF"
     }
  }

set ::mom_spindle_direction "OFF"

}


#=============================================================
proc PB_CMD_spindle_range_select { } {
#============================================================
PB_CMD_XXX_spindle_range_select
}


#=============================================================
proc PB_CMD_spindle_rpm_check { } {
#=============================================================
#
# This procedure will verify that the speficied RPM falls
# within the limits defined for that spindle range.
#
# This procedure should be placed in an event marker after
# the range has been determined and before the spindle code
# is output.
#

   global mom_sys_spindle_param
   global mom_spindle_mode
   global mom_spindle_rpm
   global mom_spindle_speed
   global mom_spindle_range
   global mom_warning_info


   if { ![info exist mom_sys_spindle_param] } {
return
   }

   if { ![info exist mom_spindle_range] } {
return
   }

   if { [info exist mom_spindle_rpm] && $mom_spindle_rpm > 0.0 } {
      set speed $mom_spindle_rpm
   } else {
      set speed $mom_spindle_speed
   }

   if {$speed < $mom_sys_spindle_param($mom_spindle_range,min)} {
      set mom_warning_info "Spindle RPM less than minimum"
      MOM_catch_warning
   } elseif {$speed > $mom_sys_spindle_param($mom_spindle_range,max)} {
      set mom_warning_info "Spindle RPM greater than maximum"
      MOM_catch_warning
   }
}


#=============================================================
proc PB_CMD_spindle_rpm_range_select { } {
#=============================================================
return [PB_CMD_spindle_range_select]
}


#=============================================================
proc PB_CMD_spindle_sfm_range_select { } {
#=============================================================
return [PB_CMD_spindle_range_select]
}


#=============================================================
proc PB_CMD_spindle_table { } {
#============================================================
PB_CMD_XXX_spindle_table
}


#=============================================================
proc PB_CMD_start_of_alignment_character { } {
#=============================================================
 # This command can be used to output a special sequence number character.
 # Replace the ":" with any character that you require.
 # You must use the command "PB_CMD_end_of_alignment_character" to reset
 # the sequence number back to the original setting.

  global mom_sys_leader saved_seq_num

  set saved_seq_num $mom_sys_leader(N)
  set mom_sys_leader(N) ":"
}


#=============================================================
proc PB_CMD_start_of_operation_force_addresses { } {
#=============================================================
  MOM_force once M_spindle S X Y Z F R fourth_axis fifth_axis
}


#=============================================================
proc PB_CMD_suppress_linear_block_plane_code { } {
#=============================================================
# This command is to be called in the linear move event to suppress
# G_plane address when the cutcom status has not changed.
# -- Assuming G_cutcom address is modal and G_plane exists in the block
#
#<10-11-09 gsl> - New
#<01-20-11 gsl> - Force out plane code for the 1st linear move when CUTCOM is on
#<03-16-12 gsl> - Added use of CALLED_BY
#

  # Restrict this command to be executed only by MOM_linear_move
   if { ![CALLED_BY "MOM_linear_move"] } {
return
   }


   global mom_cutcom_status mom_user_prev_cutcom_status

   if { ![info exists mom_cutcom_status] } {
      set mom_cutcom_status UNDEFINED
   }

   if { ![info exists mom_user_prev_cutcom_status] } {
      set mom_user_prev_cutcom_status UNDEFINED
   }


  # Suppress plane code when no change of CUTCOM status
   if { [string match "UNDEFINED" $mom_cutcom_status] ||\
        [string match $mom_user_prev_cutcom_status $mom_cutcom_status] } {

      MOM_suppress once G_plane

   } else {

     # Force out plane code for the 1st CUTCOM activation of an operation,
     # otherwise plane code will only come out when work plane has changed
     # since last activation.
     #

      set force_1st_plane_code  "1"


      if { $force_1st_plane_code } {

        # This var should have been set in PB_first_linear_move
         global mom_sys_first_linear_move

         if { ![info exists mom_sys_first_linear_move] || $mom_sys_first_linear_move } {

            if { [string match "LEFT"  $mom_cutcom_status] ||\
                 [string match "RIGHT" $mom_cutcom_status] ||\
                 [string match "ON"    $mom_cutcom_status] } {

               MOM_force once G_plane
               set mom_sys_first_linear_move 0
            }
         }
      }
   }


   if { ![string match $mom_user_prev_cutcom_status $mom_cutcom_status] } {
      set mom_user_prev_cutcom_status $mom_cutcom_status
   }
}


#=============================================================
proc PB_CMD_tap_option_detect { } {
#=============================================================
global pop_cycle_hole_counter
global mom_cycle_option
global mom_spindle_speed

incr pop_cycle_hole_counter

if { $pop_cycle_hole_counter == 1 } {
    if { [info exists mom_cycle_option] && $mom_cycle_option == "OPTION" } {

        MOM_force once user_add_M29
        MOM_do_template sync_tap_invoke

    }
}
}


#=============================================================
proc PB_CMD_tapping_g_code_string_determine { } {
#=============================================================
global mom_spindle_direction
global mom_cycle_option
global final_tap_mode


if { $mom_spindle_direction == "CLW" } {
    if { [info exists mom_cycle_option] && $mom_cycle_option == "OPTION" } {
       set final_tap_mode "84.2"
    } else {
        set final_tap_mode "84"
    }

 } elseif { $mom_spindle_direction == "CCLW" } {
    if { [info exists mom_cycle_option] && $mom_cycle_option == "OPTION" } {
        set final_tap_mode "84.3"
    } else {
        set final_tap_mode "74"
    }
}
}


#=============================================================
proc PB_CMD_tool_change_force_addresses { } {
#=============================================================
  MOM_force once G_adjust H S
}


#=============================================================
proc PB_CMD_tool_datas { } {
#============================================================
PB_CMD_XXX_tool_datas
}


#=============================================================
proc PB_CMD_unclamp_fifth_axis { } {
#=============================================================
#  This command is used by auto clamping to output the code
#  needed to unclamp the fifth axis.
#
#  --> Do NOT attach this command to any event marker!
#  --> Do NOT change the name of this command!
#
   MOM_output_literal "M13"
}


#=============================================================
proc PB_CMD_unclamp_fourth_axis { } {
#=============================================================
#  This command is used by auto clamping to output the code
#  needed to unclamp the fourth axis.
#
#  --> Do NOT attach this command to any event marker!
#  --> Do NOT change the name of this command!
#
   MOM_output_literal "M11"
}


#=============================================================
proc PB_CMD_vikluchenie_SOG { } {
#=============================================================
global vkluchenie_SOG M_cod_coolant_off
global mom_coolant_mode mom_coolant_status mom_sys_coolant_code

#MOM_output_literal "M$M_cod_coolant_off"
set vkluchenie_SOG 0

set mom_coolant_mode "FLOOD"
set mom_coolant_status "FLOOD"
set mom_sys_coolant_code($mom_coolant_status) "8"
set mom_sys_coolant_code(OFF)  "9"
}


#=============================================================
proc PB_CMD_vkluchenie_SOG { } {
#=============================================================
global mom_coolant_mode mom_coolant_status vkluchenie_SOG
global pervii_perexod M_cod_coolant M_cod_coolant_off

set vkluchenie_SOG 1
if {$vkluchenie_SOG==1 && $pervii_perexod==0} {
MOM_output_literal "M$M_cod_coolant_off"
set vkluchenie_SOG 0
}

 switch $mom_coolant_mode {
          "" {
set M_cod_coolant 8
set M_cod_coolant_off 9
set vkluchenie_SOG 1
#MOM_output_literal "ON"
             }
     "FLOOD" {
set M_cod_coolant 8
set M_cod_coolant_off 9
set vkluchenie_SOG 1
#MOM_output_literal "FLOOD"
             }
     "MIST" {
set M_cod_coolant 7
set M_cod_coolant_off 69
set vkluchenie_SOG 1
#MOM_output_literal "MIST"
             }
     "TAP" {
set M_cod_coolant 10
set M_cod_coolant_off 9
set vkluchenie_SOG 1
#MOM_output_literal "TAP"
             }
     "THRU" {
set M_cod_coolant 10
set M_cod_coolant_off 9
set vkluchenie_SOG 1
#MOM_output_literal "THRU"
             }

 }
}


#=============================================================
proc ACCOUNT_HEAD_OFFSETS { POS flag } {
#=============================================================
# Command to account for the offsets of angled-head attachment.
# There'll be no effect, if head attachment is not in use or
# offsets are zeros.
#
# - Called by LOCK_AXIS & UNLOCK_AXIS
#
# Inputs:
#
#   POS  : Array name (reference) of a position
#   flag : Type of operation
#           1 = Add offsets
#           0 = Remove offsets
#
# Outputs:
#   Updated POS
#
#<04-16-2014 gsl> Inception
#

   upvar $POS pos

   global mom_kin_machine_type
   global mom_head_gauge_point

   if { [info exists mom_head_gauge_point] } {
      set len [VEC3_mag mom_head_gauge_point]

      if [EQ_is_gt $len 0.0] {
         switch $flag {
            1 {
              # Adding offsets
               VEC3_add pos mom_head_gauge_point pos
            }

            0 -
            default {
              # Subtract offsets
               VEC3_sub pos mom_head_gauge_point pos
            }
         }
      }
   }
}


#=============================================================
proc ANGLE_CHECK { a axis } {
#=============================================================
# called by ROTARY_AXIS_RETRACT
#
#   Return:
#     1: Within limits
#    -1: Out of limits
#     0: Special condition (0 ~ 360 & MAGNITUDE_DETERMINES_DIRECTION)
#

   upvar $a ang

   global mom_kin_4th_axis_max_limit
   global mom_kin_5th_axis_max_limit
   global mom_kin_4th_axis_min_limit
   global mom_kin_5th_axis_min_limit
   global mom_kin_4th_axis_direction
   global mom_kin_5th_axis_direction

   if { $axis == 4 } {
      set min $mom_kin_4th_axis_min_limit
      set max $mom_kin_4th_axis_max_limit
      set dir $mom_kin_4th_axis_direction
   } else {
      set min $mom_kin_5th_axis_min_limit
      set max $mom_kin_5th_axis_max_limit
      set dir $mom_kin_5th_axis_direction
   }

   if { [EQ_is_equal $min 0.0] && [EQ_is_equal $max 360.0] &&\
       ![string compare "MAGNITUDE_DETERMINES_DIRECTION" $dir] } {

      return 0

   } else {

      while { $ang > $max && $ang > [expr $min + 360.0] } { set ang [expr $ang - 360.0] }
      while { $ang < $min && $ang < [expr $max - 360.0] } { set ang [expr $ang + 360.0] }

      if { $ang > $max || $ang < $min } {

         return -1

      } else {

         return 1
      }
   }
}


#=============================================================
proc ARCTAN { y x } {
#=============================================================
   global PI

   if { [EQ_is_zero $y] } { set y 0 }
   if { [EQ_is_zero $x] } { set x 0 }

   if { [expr $y == 0] && [expr $x == 0] } {
      return 0
   }

   set ang [expr atan2($y,$x)]

   if { $ang < 0 } {
      return [expr $ang + $PI*2]
   } else {
      return $ang
   }
}


#=============================================================
proc ARR_sort_array_to_list { ARR {by_value 0} } {
#=============================================================
# This command will sort and build a list of elements of an array.
#
#   ARR      : Array Name
#   by_value : 0 Sort elements by names (default)
#              1 Sort elements by values
#
#   Return a list of {name value} couplets
#
   upvar $ARR arr

   set list [list]
   foreach { e v } [array get arr] {
      lappend list "$e $v"
   }

   set val [lindex [lindex $list 0] $by_value]

   if [string is integer "$val"] {
      set list [lsort -integer    -decreasing -index $by_value $list]
   } elseif [string is double "$val"] {
      set list [lsort -real       -decreasing -index $by_value $list]
   } else {
      set list [lsort -dictionary -decreasing -index $by_value $list]
   }

return $list
}


#=============================================================
proc AUTO_CLAMP {  } {
#=============================================================
#  This command is used to automatically output clamp and unclamp
#  codes.  This command must be called in the the command
#  << PB_CMD_kin_before_motion >>.  By default this command will
#  output M10 or M11 to do clamping or unclamping for the 4th axis or
#  M12 or M13 for the 5th axis.
#

  # Must be called by PB_CMD_kin_before_motion
   if { ![CALLED_BY "PB_CMD_kin_before_motion"] } {
return
   }


   global mom_pos
   global mom_prev_pos

   global mom_sys_auto_clamp

   if { ![info exists mom_sys_auto_clamp] || ![string match "ON" $mom_sys_auto_clamp] } {
return
   }

   set rotary_out [EQ_is_equal $mom_pos(3) $mom_prev_pos(3)]

   AUTO_CLAMP_1 $rotary_out

   set rotary_out [EQ_is_equal $mom_pos(4) $mom_prev_pos(4)]

   AUTO_CLAMP_2 $rotary_out
}


#=============================================================
proc AUTO_CLAMP_1 { out } {
#=============================================================
# called by AUTO_CLAMP & MOM_rotate

   global clamp_rotary_fourth_status

   if { ![info exists clamp_rotary_fourth_status] ||\
       ( $out == 0 && ![string match "UNCLAMPED" $clamp_rotary_fourth_status] ) } {

      PB_CMD_unclamp_fourth_axis
      set clamp_rotary_fourth_status "UNCLAMPED"

   } elseif { $out == 1 && ![string match "CLAMPED" $clamp_rotary_fourth_status] } {

      PB_CMD_clamp_fourth_axis
      set clamp_rotary_fourth_status "CLAMPED"
   }
}


#=============================================================
proc AUTO_CLAMP_2 { out } {
#=============================================================
# called by AUTO_CLAMP & MOM_rotate

   global mom_kin_machine_type

   set machine_type [string tolower $mom_kin_machine_type]
   switch $machine_type {
      5_axis_dual_table -
      5_axis_dual_head  -
      5_axis_head_table { }

      default           {
return
      }
   }

   global clamp_rotary_fifth_status

   if { ![info exists clamp_rotary_fifth_status] ||\
        ( $out == 0 && ![string match "UNCLAMPED" $clamp_rotary_fifth_status] ) } {

      PB_CMD_unclamp_fifth_axis
      set clamp_rotary_fifth_status "UNCLAMPED"

   } elseif { $out == 1 && ![string match "CLAMPED" $clamp_rotary_fifth_status] } {

      PB_CMD_clamp_fifth_axis
      set clamp_rotary_fifth_status "CLAMPED"
   }
}


#=============================================================
proc AXIS_SET { axis } {
#=============================================================
# Called by MOM_rotate & SET_LOCK to detect if the given axis is the 4th or 5th rotary axis.
# It returns 0, if no match has been found.
#

  global mom_sys_leader

   if { ![string compare "[string index $mom_sys_leader(fourth_axis) 0]AXIS" $axis] } {
      return 3
   } elseif { ![string compare "[string index $mom_sys_leader(fifth_axis) 0]AXIS" $axis] } {
      return 4
   } else {
      return 0
   }
}


#=============================================================
proc CALC_CYLINDRICAL_RETRACT_POINT { refpt axis dist ret_pt } {
#=============================================================
# called by ROTARY_AXIS_RETRACT

  upvar $refpt rfp ; upvar $axis ax ; upvar $ret_pt rtp

#
# Return 0: parallel or lies on plane
#        1: unique intersection
#


#
# Create plane canonical form
#
   VMOV 3 ax plane
   set plane(3) $dist

   set num [expr $plane(3) - [VEC3_dot rfp plane]]
   set dir [VEC3_dot ax plane]

   if { [EQ_is_zero $dir] } {
return 0
   }

   for { set i 0 } { $i < 3 } { incr i } {
      set rtp($i) [expr $rfp($i) + $ax($i)*$num/$dir]
   }

return [RETRACT_POINT_CHECK rfp ax rtp]
}


#=============================================================
proc CALC_SPHERICAL_RETRACT_POINT { refpt axis cen_sphere rad_sphere int_pts } {
#=============================================================
# called by ROTARY_AXIS_RETRACT

  upvar $refpt rp ; upvar $axis ta ; upvar $cen_sphere cs
  upvar $int_pts ip

   set rad [expr $rad_sphere*$rad_sphere]
   VEC3_sub rp cs v1

   set coeff(2) 1.0
   set coeff(1) [expr ($v1(0)*$ta(0) + $v1(1)*$ta(1) + $v1(2)*$ta(2))*2.0]
   set coeff(0) [expr $v1(0)*$v1(0) + $v1(1)*$v1(1) + $v1(2)*$v1(2) - $rad]

   set num_sol [SOLVE_QUADRATIC coeff roots iroots status degree]
   if { $num_sol == 0 } { return 0 }

   if { [expr $roots(0)] > [expr $roots(1)] || $num_sol == 1 } {
      set d $roots(0)
   } else {
      set d $roots(1)
   }

   set ip(0) [expr $rp(0) + $d*$ta(0)]
   set ip(1) [expr $rp(1) + $d*$ta(1)]
   set ip(2) [expr $rp(2) + $d*$ta(2)]

return [RETRACT_POINT_CHECK rp ta ip]
}


#=============================================================
proc CALLED_BY { caller {out_warn 0} args } {
#=============================================================
# This command can be used in the beginning of a command
# to designate a specific caller for the command in question.
#
# - Users can set the optional flag "out_warn" to "1" to output
#   warning message when a command is being called by a
#   non-designated caller. By default, warning message is suppressed.
#
#  Syntax:
#    if { ![CALLED_BY "cmd_string"] } { return ;# or do something }
#  or
#    if { ![CALLED_BY "cmd_string" 1] } { return ;# To output warning }
#
# Revisions:
#-----------
# 05-25-10 gsl - Initial implementation
# 03-09-11 gsl - Enhanced description
#

   if { ![string compare "$caller" [info level -2] ] } {
return 1
   } else {
      if { $out_warn } {
         CATCH_WARNING "\"[info level -1]\" can not be executed in \"[info level -2]\". \
                        It must be called by \"$caller\"!"
      }
return 0
   }
}


#=============================================================
proc CATCH_WARNING { msg {output 1} } {
#=============================================================
# This command is called in a post to spice up the message to be output to the warning file.
#
   global mom_warning_info
   global mom_motion_event
   global mom_event_number
   global mom_motion_type
   global mom_operation_name


   if { $output == 1 } {

      set level [info level]
      set call_stack ""
      for { set i 1 } { $i < $level } { incr i } {
         set call_stack "$call_stack\[ [lindex [info level $i] 0] \]"
      }

      global mom_o_buffer
      if { ![info exists mom_o_buffer] } {
         set mom_o_buffer ""
      }

      if { ![info exists mom_motion_event] } {
         set mom_motion_event ""
      }

      if { [info exists mom_operation_name] && [string length $mom_operation_name] } {
         set mom_warning_info "$msg\n\  Operation $mom_operation_name - Event $mom_event_number [MOM_ask_event_type] :\
                               $mom_motion_event ($mom_motion_type)\n\    $mom_o_buffer\n\      $call_stack"
      } else {
         set mom_warning_info "$msg\n\  Event $mom_event_number [MOM_ask_event_type] :\
                               $mom_motion_event ($mom_motion_type)\n\    $mom_o_buffer\n\      $call_stack"
      }

      MOM_catch_warning
   }

   # Restore mom_warning_info for subsequent use
   set mom_warning_info $msg
}


#=============================================================
proc CHECK_LOCK_ROTARY_AXIS { axis mtype } {
#=============================================================
# called by SET_LOCK

   global mom_sys_leader

   set is_valid 0
   set lock_axis_leader ""

   if { $mtype == 4 } {
      # For 4-axis machine, the locked rotary axis must be the fourth axis.
      if { [string match "FIFTH" $axis] } {
         return $is_valid
      }

      set lock_axis_leader [string index $mom_sys_leader(fourth_axis) 0]

   } elseif { $mtype == 5 } {
      # For 5-axis machine, the locked rotary axis must be the fifth axis.
      if { [string match "FOURTH" $axis] } {
         return $is_valid
      }

      set lock_axis_leader [string index $mom_sys_leader(fifth_axis) 0]

   } else {

      return $is_valid
   }

   # Handle the case when axis is "AAXIS", "BAXIS" or "CAXIS"
   set cur_axis_leader [string index $axis 0]
   switch $cur_axis_leader {
      A -
      B -
      C {
         if { [string match $lock_axis_leader $cur_axis_leader] } {
            # The specified rotary axis is valid
            set is_valid 1
         }
      }
      default {
         set is_valid 1
      }
   }

   return $is_valid
}


#=============================================================
proc CMD_EXIST { cmd {out_warn 0} args } {
#=============================================================
# This command can be used to detect the existence of a command
# before executing it.
# - Users can set the optional flag "out_warn" to "1" to output
#   warning message when a command to be called doesn't exist.
#   By default, warning message is suppressed.
#
#  Syntax:
#    if { [CMD_EXIST "cmd_string"] } { cmd_string }
#  or
#    if { [CMD_EXIST "cmd_string" 1] } { cmd_string ;# To output warning }
#
# Revisions:
#-----------
# 05-25-10 gsl - Initial implementation
# 03-09-11 gsl - Enhanced description
#

   if { [llength [info commands "$cmd"] ] } {
return 1
   } else {
      if { $out_warn } {
         CATCH_WARNING "Command \"$cmd\" called by \"[info level -1]\" does not exist!"
      }
return 0
   }
}


#=============================================================
proc DELAY_TIME_SET {  } {
#=============================================================
  global mom_sys_delay_param mom_delay_value
  global mom_delay_revs mom_delay_mode delay_time

   # post builder provided format for the current mode:
    if {[info exists mom_sys_delay_param(${mom_delay_mode},format)] != 0} {
      MOM_set_address_format dwell $mom_sys_delay_param(${mom_delay_mode},format)
    }

    switch $mom_delay_mode {
      SECONDS {set delay_time $mom_delay_value}
      default {set delay_time $mom_delay_revs}
    }
}


#=============================================================
proc EQ_is_equal { s t } {
#=============================================================
   global mom_system_tolerance

   if { [info exists mom_system_tolerance] } {
      set tol $mom_system_tolerance
   } else {
      set tol 0.0000001
   }

   if { [expr abs($s - $t) <= $tol] } { return 1 } else { return 0 }
}


#=============================================================
proc EQ_is_zero { s } {
#=============================================================
   global mom_system_tolerance

   if { [info exists mom_system_tolerance] } {
      set tol $mom_system_tolerance
   } else {
      set tol 0.0000001
   }

   if { [expr abs($s) <= $tol] } { return 1 } else { return 0 }
}


#=============================================================
proc EXEC { command_string {__wait 1} } {
#=============================================================
# This command can be used in place of the intrinsic Tcl "exec" command
# of which some problems have been reported under Win64 O/S and multi-core
# processors environment.
#
#
# Input:
#   command_string -- command string
#   __wait         -- optional flag
#                     1 (default)   = Caller will wait until execution is complete.
#                     0 (specified) = Caller will not wait.
#
# Return:
#   Results of execution
#
#
# Revisions:
#-----------
# 05-19-10 gsl - Initial implementation
#

   global tcl_platform


   if { $__wait } {

      if { [string match "windows" $tcl_platform(platform)] } {

         global env mom_logname

        # Create a temporary file to collect output
         set result_file "$env(TEMP)/${mom_logname}__EXEC_[clock clicks].out"

        # Clean up existing file
         regsub -all {\\} $result_file {/}  result_file
        #regsub -all { }  $result_file {\ } result_file

         if { [file exists "$result_file"] } {
            file delete -force "$result_file"
         }

        #<11-05-2013> Escape spaces
         set cmd [concat exec $command_string > \"$result_file\"]
         regsub -all {\\} $cmd {\\\\} cmd
         regsub -all { }  $result_file {\\\ } result_file

         eval $cmd

        # Return results & clean up temporary file
         if { [file exists "$result_file"] } {
            set fid [open "$result_file" r]
            set result [read $fid]
            close $fid

            file delete -force "$result_file"

           return $result
         }

      } else {

         set cmd [concat exec $command_string]

        return [eval $cmd]
      }

   } else {

      if { [string match "windows" $tcl_platform(platform)] } {

         set cmd [concat exec $command_string &]
         regsub -all {\\} $cmd {\\\\} cmd

        return [eval $cmd]

      } else {

        return [exec $command_string &]
      }
   }
}




#=============================================================
proc GET_SPINDLE_AXIS { input_tool_axis } {
#=============================================================
# called by ROTARY_AXIS_RETRACT

   upvar $input_tool_axis axis

   global mom_kin_4th_axis_type
   global mom_kin_4th_axis_plane
   global mom_kin_5th_axis_type
   global mom_kin_spindle_axis
   global mom_sys_spindle_axis

   if { ![string compare "Table" $mom_kin_4th_axis_type] } {
      VMOV 3 mom_kin_spindle_axis mom_sys_spindle_axis
   } elseif { ![string compare "Table" $mom_kin_5th_axis_type] } {
      VMOV 3 axis vec
      if { ![string compare "XY" $mom_kin_4th_axis_plane] } {
         set vec(2) 0.0
      } elseif { ![string compare "ZX" $mom_kin_4th_axis_plane] } {
         set vec(1) 0.0
      } elseif { ![string compare "YZ" $mom_kin_4th_axis_plane] } {
         set vec(0) 0.0
      }
      set len [VEC3_unitize vec mom_sys_spindle_axis]
      if { [EQ_is_zero $len] } { set mom_sys_spindle_axis(2) 1.0 }
   } else {
      VMOV 3 axis mom_sys_spindle_axis
   }
}


#=============================================================
proc INFO { args } {
#=============================================================
   MOM_output_to_listing_device [join $args]
}


#=============================================================
proc LIMIT_ANGLE { a } {
#=============================================================
   set a [expr fmod($a,360)]
   set a [expr ($a < 0) ? ($a + 360) : $a]

return $a
}


#=============================================================
proc LINEARIZE_LOCK_MOTION {  } {
#=============================================================
# called by LOCK_AXIS_MOTION
#
#  This command linearizes the move between two positions that
#  have both linear and rotary motion.  The rotary motion is
#  created by LOCK_AXIS from the coordinates in the locked plane.
#  The combined linear and rotary moves result in non-linear
#  motion.  This command will break the move into shorter moves
#  that do not violate the tolerance.
#
#<04-08-2014 gsl> - Corrected error with use of mom_outangle_pos.
#<12-03-2014 gsl> - Declaration of global unlocked_pos & unlocked_prev_pos were commented out in pb903.
#
   global mom_pos
   global mom_prev_pos
   global unlocked_pos
   global unlocked_prev_pos
   global mom_kin_linearization_tol
   global mom_kin_machine_resolution
   global mom_out_angle_pos

   VMOV 5 mom_pos locked_pos
   VMOV 5 mom_prev_pos locked_prev_pos

   UNLOCK_AXIS locked_pos unlocked_pos
   UNLOCK_AXIS locked_prev_pos unlocked_prev_pos

   VMOV 5 unlocked_pos save_unlocked_pos
   VMOV 5 locked_pos save_locked_pos

   set loop 0
   set count 0

   set tol $mom_kin_linearization_tol

   while { $loop == 0 } {

      for { set i 3 } { $i < 5 } { incr i } {
         set del [expr $locked_pos($i) - $locked_prev_pos($i)]
         if { $del > 180.0 } {
            set locked_prev_pos($i) [expr $locked_prev_pos($i) + 360.0]
         } elseif { $del < -180.0 } {
            set locked_prev_pos($i) [expr $locked_prev_pos($i) - 360.0]
         }
      }

      set loop 1

      for { set i 0 } { $i < 5 } { incr i } {
         set mid_unlocked_pos($i) [expr ( $unlocked_pos($i) + $unlocked_prev_pos($i) )/2.0]
         set mid_locked_pos($i) [expr ( $locked_pos($i) + $locked_prev_pos($i) )/2.0]
      }

      UNLOCK_AXIS mid_locked_pos temp

      VEC3_sub temp mid_unlocked_pos work

      set error [VEC3_mag work]

      if { $count > 20 } {

         VMOV 5 locked_pos mom_pos
         VMOV 5 unlocked_pos mom_prev_pos

         LINEARIZE_LOCK_OUTPUT $count

      } elseif { $error < $tol } {

         VMOV 5 locked_pos mom_pos
         VMOV 5 unlocked_pos mom_prev_pos

         LINEARIZE_LOCK_OUTPUT $count

         VMOV 5 unlocked_pos unlocked_prev_pos
         VMOV 5 locked_pos locked_prev_pos

         if { $count != 0 } {
            VMOV 5 save_unlocked_pos unlocked_pos
            VMOV 5 save_locked_pos locked_pos
            set loop 0
            set count 0
         }

      } else {

         if { $error < $mom_kin_machine_resolution } {
            set error $mom_kin_machine_resolution
         }

         set error [expr sqrt( $tol*.98/$error )]

         if { $error < .5 } { set error .5 }

         for { set i 0 } { $i < 5 } { incr i } {
            set locked_pos($i)   [expr $locked_prev_pos($i)   + ( $locked_pos($i)   - $locked_prev_pos($i)   )*$error]
            set unlocked_pos($i) [expr $unlocked_prev_pos($i) + ( $unlocked_pos($i) - $unlocked_prev_pos($i) )*$error]
         }

        #<04-08-2014 gsl> mom_out_angle_pos was mom_outangle_pos.
         LOCK_AXIS unlocked_pos locked_pos mom_out_angle_pos

         set loop 0
         incr count
      }
   }

#<04-08-2014 gsl> Didn't make difference
#   MOM_reload_variable -a mom_pos
#   MOM_reload_variable -a mom_prev_pos
#   MOM_reload_variable -a mom_out_angle_pos
}


#=============================================================
proc LINEARIZE_LOCK_OUTPUT { count } {
#=============================================================
# called by LOCK_AXIS_MOTION & LINEARIZE_LOCK_MOTION
#
# Jul-16-2013 - pb1003

   global mom_out_angle_pos
   global mom_pos
   global mom_prev_rot_ang_4th
   global mom_prev_rot_ang_5th
   global mom_kin_4th_axis_direction
   global mom_kin_5th_axis_direction
   global mom_kin_4th_axis_leader
   global mom_kin_5th_axis_leader
   global mom_sys_leader
   global mom_prev_pos
   global mom_mcs_goto
   global mom_prev_mcs_goto
   global mom_motion_distance
   global mom_feed_rate_number
   global mom_feed_rate
   global mom_kin_machine_resolution
   global mom_kin_max_frn
   global mom_kin_machine_type
   global mom_kin_4th_axis_min_limit mom_kin_4th_axis_max_limit
   global mom_kin_5th_axis_min_limit mom_kin_5th_axis_max_limit
   global mom_out_angle_pos
   global unlocked_pos unlocked_prev_pos


   set mom_out_angle_pos(0)  [ROTSET $mom_pos(3) $mom_prev_rot_ang_4th $mom_kin_4th_axis_direction\
                                     $mom_kin_4th_axis_leader mom_sys_leader(fourth_axis)\
                                     $mom_kin_4th_axis_min_limit $mom_kin_4th_axis_max_limit]

   if { [string match "5_axis*" $mom_kin_machine_type] } {
      set mom_out_angle_pos(1)  [ROTSET $mom_pos(4) $mom_prev_rot_ang_5th $mom_kin_5th_axis_direction\
                                        $mom_kin_5th_axis_leader mom_sys_leader(fifth_axis)\
                                        $mom_kin_5th_axis_min_limit $mom_kin_5th_axis_max_limit]
   }

#
#  Re-calcualte the distance and feed rate number
#
   if { $count < 0 } {
      VEC3_sub mom_mcs_goto mom_prev_mcs_goto delta
   } else {
      VEC3_sub unlocked_pos unlocked_prev_pos delta
   }

   set mom_motion_distance [VEC3_mag delta]

   if { [EQ_is_lt $mom_motion_distance $mom_kin_machine_resolution] } {
      set mom_feed_rate_number $mom_kin_max_frn
   } else {
      set mom_feed_rate_number [expr $mom_feed_rate / $mom_motion_distance]
   }

   set mom_pos(3) $mom_out_angle_pos(0)

  # Is it only needed for a 5-axis?
   set mom_pos(4) $mom_out_angle_pos(1)

   FEEDRATE_SET

   if { $count > 0 } { PB_CMD_linear_move }
}


#=============================================================
proc LOCK_AXIS { input_point output_point output_rotary } {
#=============================================================
# called by LOCK_AXIS_MOTION & LINEARIZE_LOCK_MOTION
#
# (pb903)
# 09-06-13 Allen - PR6932644 - implement lock axis for 4 axis machine.
# 04-16-14 gsl - Account for offsets resulted from right-angled head attachment

   upvar $input_point in_pos ; upvar $output_point out_pos ; upvar $output_rotary or

   global mom_kin_4th_axis_center_offset
   global mom_kin_5th_axis_center_offset
   global mom_sys_lock_value
   global mom_sys_lock_plane
   global mom_sys_lock_axis
   global mom_sys_unlocked_axis
   global mom_sys_4th_axis_index
   global mom_sys_5th_axis_index
   global mom_sys_linear_axis_index_1
   global mom_sys_linear_axis_index_2
   global mom_sys_rotary_axis_index
   global mom_kin_machine_resolution
   global mom_prev_lock_angle
   global mom_out_angle_pos
   global mom_prev_rot_ang_4th
   global mom_prev_rot_ang_5th
   global positive_radius
   global DEG2RAD
   global RAD2DEG
   global mom_kin_4th_axis_rotation
   global mom_kin_5th_axis_rotation
   global mom_kin_machine_type

   if { ![info exists positive_radius] } { set positive_radius 0 }

   if { $mom_sys_rotary_axis_index == 3 } {
      if { ![info exists mom_prev_rot_ang_4th] } { set mom_prev_rot_ang_4th 0.0 }
      set mom_prev_lock_angle $mom_prev_rot_ang_4th
   } else {
      if { ![info exists mom_prev_rot_ang_5th] } { set mom_prev_rot_ang_5th 0.0 }
      set mom_prev_lock_angle $mom_prev_rot_ang_5th
   }

  #<04-16-2014 gsl> Add offsets of angled-head attachment to input point
   VMOV 5 in_pos ip
   ACCOUNT_HEAD_OFFSETS ip 1

   if { ![info exists mom_kin_4th_axis_center_offset] } {
      set temp(0) $ip(0)
      set temp(1) $ip(1)
      set temp(2) $ip(2)
   } else {
      VEC3_sub ip mom_kin_4th_axis_center_offset temp
   }

   if { [info exists mom_kin_5th_axis_center_offset] } {
      VEC3_sub temp mom_kin_5th_axis_center_offset temp
   }

   set temp(3) $ip(3)
   set temp(4) $ip(4)

   if { $mom_sys_lock_axis > 2 } {
      set angle [expr ($mom_sys_lock_value - $temp($mom_sys_lock_axis))*$DEG2RAD]
      ROTATE_VECTOR $mom_sys_lock_plane $angle temp temp1
      VMOV 3 temp1 temp
      set temp($mom_sys_lock_axis) $mom_sys_lock_value
   } else {
      if { ![string compare $mom_sys_lock_plane $mom_sys_5th_axis_index] } {
         set angle [expr ($temp(4))*$DEG2RAD]

         # <03-11-10 wbh> 6308668 Check the rotation mode
         if [string match "reverse" $mom_kin_5th_axis_rotation] {
            set angle [expr -$angle]
         }

         ROTATE_VECTOR $mom_sys_5th_axis_index $angle temp temp1
         VMOV 3 temp1 temp
         set temp(4) 0.0
      }


      #<09-06-13 Allen> Fix PR6932644 to implement lock axis for 4 axis machine.
      #<11-15-2013 gsl> ==> Rotation seemed to be reversed!
      if { [string match "4_axis_*" $mom_kin_machine_type] } {
         if { ![string compare $mom_sys_lock_plane $mom_sys_4th_axis_index] } {
            set angle [expr $temp(3)*$DEG2RAD]
            if [string match "reverse" $mom_kin_4th_axis_rotation] {
               set angle [expr -$angle]
            }

            ROTATE_VECTOR $mom_sys_4th_axis_index $angle temp temp1

            VMOV 3 temp1 temp
            set temp(3) 0.0
         }
      }


      set rad [expr sqrt($temp($mom_sys_linear_axis_index_1)*$temp($mom_sys_linear_axis_index_1) +\
                         $temp($mom_sys_linear_axis_index_2)*$temp($mom_sys_linear_axis_index_2))]

      set angle [ARCTAN $temp($mom_sys_linear_axis_index_2) $temp($mom_sys_linear_axis_index_1)]

      # <03-11-10 wbh> 6308668 Check the rotation mode
      if { ![string compare $mom_sys_lock_plane $mom_sys_5th_axis_index] } {
         if [string match "reverse" $mom_kin_5th_axis_rotation] {
            set angle [expr -$angle]
         }
      } elseif { ![string compare $mom_sys_lock_plane $mom_sys_4th_axis_index] } {
         if [string match "reverse" $mom_kin_4th_axis_rotation] {
            set angle [expr -$angle]
         }
      }

      if { $rad < [expr abs($mom_sys_lock_value) + $mom_kin_machine_resolution] } {
         if { $mom_sys_lock_value < 0.0 } {
            set temp($mom_sys_lock_axis) [expr -$rad]
         } else {
            set temp($mom_sys_lock_axis) $rad
         }
      } else {
         set temp($mom_sys_lock_axis) $mom_sys_lock_value
      }

      set temp($mom_sys_unlocked_axis)  [expr sqrt($rad*$rad - $temp($mom_sys_lock_axis)*$temp($mom_sys_lock_axis))]

      VMOV 5 temp temp1
      set temp1($mom_sys_unlocked_axis) [expr -$temp($mom_sys_unlocked_axis)]
      set ang1 [ARCTAN $temp($mom_sys_linear_axis_index_2)  $temp($mom_sys_linear_axis_index_1)]
      set ang2 [ARCTAN $temp1($mom_sys_linear_axis_index_2) $temp1($mom_sys_linear_axis_index_1)]
      set temp($mom_sys_rotary_axis_index)  [expr ($angle - $ang1)*$RAD2DEG]
      set temp1($mom_sys_rotary_axis_index) [expr ($angle - $ang2)*$RAD2DEG]
      set ang1 [LIMIT_ANGLE [expr $mom_prev_lock_angle - $temp($mom_sys_rotary_axis_index)]]
      set ang2 [LIMIT_ANGLE [expr $mom_prev_lock_angle - $temp1($mom_sys_rotary_axis_index)]]

      if { $ang1 > 180.0 } { set ang1 [LIMIT_ANGLE [expr -$ang1]] }
      if { $ang2 > 180.0 } { set ang2 [LIMIT_ANGLE [expr -$ang2]] }

      if { $positive_radius == 0 } {
         if { $ang1 > $ang2 } {
            VMOV 5 temp1 temp
            set positive_radius "-1"
         } else {
            set positive_radius "1"
         }
      } elseif { $positive_radius == -1 } {
         VMOV 5 temp1 temp
      }

     #+++++++++++++++++++++++++++++++++++++++++
     # NOT needed!!! <= will cause misbehavior
     # VMOV 5 temp1 temp
   }

   if { [info exists mom_kin_4th_axis_center_offset] } {
      VEC3_add temp mom_kin_4th_axis_center_offset op
   } else {
      set op(0) $temp(0)
      set op(1) $temp(1)
      set op(2) $temp(2)
   }

   if { [info exists mom_kin_5th_axis_center_offset] } {
      VEC3_add op mom_kin_5th_axis_center_offset op
   }

   if { ![info exists or] } {
      set or(0) 0.0
      set or(1) 0.0
   }

   set mom_prev_lock_angle $temp($mom_sys_rotary_axis_index)
   set op(3) $temp(3)
   set op(4) $temp(4)

  #<04-16-2014 gsl> Remove offsets of angled-head attachment from output point
   ACCOUNT_HEAD_OFFSETS op 0
   VMOV 5 op out_pos
}


#=============================================================
proc LOCK_AXIS_INITIALIZE {  } {
#=============================================================
# called by MOM_lock_axis
# ==> It's only used by MOM_lock_axis, perhaps it should be defined within.

   global mom_sys_lock_plane
   global mom_sys_lock_axis
   global mom_sys_unlocked_axis
   global mom_sys_unlock_plane
   global mom_sys_4th_axis_index
   global mom_sys_5th_axis_index
   global mom_sys_linear_axis_index_1
   global mom_sys_linear_axis_index_2
   global mom_sys_rotary_axis_index
   global mom_kin_4th_axis_plane
   global mom_kin_5th_axis_plane
   global mom_kin_machine_type

   if { $mom_sys_lock_plane == -1 } {
      if { ![string compare "XY" $mom_kin_4th_axis_plane] } {
         set mom_sys_lock_plane 2
      } elseif { ![string compare "ZX" $mom_kin_4th_axis_plane] } {
         set mom_sys_lock_plane 1
      } elseif { ![string compare "YZ" $mom_kin_4th_axis_plane] } {
         set mom_sys_lock_plane 0
      }
   }

   set mom_sys_4th_axis_index -1
   if { ![string compare "XY" $mom_kin_4th_axis_plane] } {
      set mom_sys_4th_axis_index 2
   } elseif { ![string compare "ZX" $mom_kin_4th_axis_plane] } {
      set mom_sys_4th_axis_index 1
   } elseif { ![string compare "YZ" $mom_kin_4th_axis_plane] } {
      set mom_sys_4th_axis_index 0
   }


  # Check whether the machine type is 5-axis.
   set mom_sys_5th_axis_index -1
   if { [string match "5_axis_*" $mom_kin_machine_type] && [info exists mom_kin_5th_axis_plane] } {
      if { ![string compare "XY" $mom_kin_5th_axis_plane] } {
         set mom_sys_5th_axis_index 2
      } elseif { ![string compare "ZX" $mom_kin_5th_axis_plane] } {
         set mom_sys_5th_axis_index 1
      } elseif { ![string compare "YZ" $mom_kin_5th_axis_plane] } {
         set mom_sys_5th_axis_index 0
      }
   }


   if { $mom_sys_lock_plane == 0 } {
      set mom_sys_linear_axis_index_1 1
      set mom_sys_linear_axis_index_2 2
   } elseif { $mom_sys_lock_plane == 1 } {
      set mom_sys_linear_axis_index_1 2
      set mom_sys_linear_axis_index_2 0
   } elseif { $mom_sys_lock_plane == 2 } {
      set mom_sys_linear_axis_index_1 0
      set mom_sys_linear_axis_index_2 1
   }

   # Can only lock the last rotary axis
   if { $mom_sys_5th_axis_index == -1 } {
      set mom_sys_rotary_axis_index 3
   } else {
      set mom_sys_rotary_axis_index 4
   }

   set mom_sys_unlocked_axis [expr $mom_sys_linear_axis_index_1 +\
                                   $mom_sys_linear_axis_index_2 -\
                                   $mom_sys_lock_axis]


#MOM_output_text "( >>> mom_sys_lock_plane          : $mom_sys_lock_plane )"
#MOM_output_text "( >>> mom_sys_lock_axis           : $mom_sys_lock_axis )"
#MOM_output_text "( >>> mom_sys_unlocked_axis       : $mom_sys_unlocked_axis )"
#MOM_output_text "( >>> mom_sys_4th_axis_index      : $mom_sys_4th_axis_index )"
#MOM_output_text "( >>> mom_sys_5th_axis_index      : $mom_sys_5th_axis_index )"
#MOM_output_text "( >>> mom_sys_linear_axis_index_1 : $mom_sys_linear_axis_index_1 )"
#MOM_output_text "( >>> mom_sys_linear_axis_index_2 : $mom_sys_linear_axis_index_2 )"
#MOM_output_text "( >>> mom_sys_rotary_axis_index   : $mom_sys_rotary_axis_index )"
#MOM_output_text "( >>> mom_kin_4th_axis_plane      : $mom_kin_4th_axis_plane )"
#MOM_output_text "( >>> mom_kin_5th_axis_plane      : $mom_kin_5th_axis_plane )"
#MOM_output_text "( >>> mom_kin_machine_type        : $mom_kin_machine_type )"
}


#=============================================================
proc LOCK_AXIS_MOTION {  } {
#=============================================================
# called by PB_CMD_kin_before_motion
#
#  The UDE lock_axis must be specified in the tool path
#  for the post to lock the requested axis.  The UDE lock_axis may only
#  be used for four and five axis machine tools.  A four axis post may
#  only lock an axis in the plane of the fourth axis.  For five axis
#  posts, only the fifth axis may be locked.  Five axis will only
#  output correctly if the fifth axis is rotated so it is perpendicular
#  to the spindle axis.
#
# Jul-16-2015 - Of pb1003
#

  # Must be called by PB_CMD_kin_before_motion
   if { ![CALLED_BY "PB_CMD_kin_before_motion"] } {
return
   }


   if { [string match "circular_move" $::mom_current_motion] } {
return
   }



   global mom_sys_lock_status

   if { [string match "ON" $mom_sys_lock_status] } {

      global mom_pos mom_out_angle_pos
      global mom_motion_type
      global mom_cycle_feed_to_pos
      global mom_cycle_feed_to mom_tool_axis
      global mom_motion_event
      global mom_cycle_rapid_to_pos
      global mom_cycle_retract_to_pos
      global mom_cycle_rapid_to
      global mom_cycle_retract_to
      global mom_prev_pos
      global mom_kin_4th_axis_type
      global mom_kin_spindle_axis
      global mom_kin_5th_axis_type
      global mom_kin_4th_axis_plane
      global mom_sys_cycle_after_initial
      global mom_kin_4th_axis_min_limit
      global mom_kin_4th_axis_max_limit
      global mom_kin_5th_axis_min_limit
      global mom_kin_5th_axis_max_limit
      global mom_prev_rot_ang_4th
      global mom_prev_rot_ang_5th
      global mom_kin_4th_axis_direction
      global mom_kin_5th_axis_direction
      global mom_kin_4th_axis_leader
      global mom_kin_5th_axis_leader
      global mom_kin_machine_type


      if { ![info exists mom_sys_cycle_after_initial] } {
         set mom_sys_cycle_after_initial "FALSE"
      }

      if { [string match "FALSE" $mom_sys_cycle_after_initial] } {
         LOCK_AXIS mom_pos mom_pos mom_out_angle_pos
      }

      if { [string match "CYCLE" $mom_motion_type] } {
#<lll>
if 0 {
         if { [string match "initial_move" $mom_motion_event] } {
            set mom_sys_cycle_after_initial "TRUE"
return
         }

         if { [string match "TRUE" $mom_sys_cycle_after_initial] } {
            set mom_pos(0) [expr $mom_pos(0) - $mom_cycle_rapid_to * $mom_tool_axis(0)]
            set mom_pos(1) [expr $mom_pos(1) - $mom_cycle_rapid_to * $mom_tool_axis(1)]
            set mom_pos(2) [expr $mom_pos(2) - $mom_cycle_rapid_to * $mom_tool_axis(2)]
         }

         set mom_sys_cycle_after_initial "FALSE"
}

         if { [string match "Table" $mom_kin_4th_axis_type] } {

           # "mom_spindle_axis" would have the head attachment incorporated.
            global mom_spindle_axis
            if [info exists mom_spindle_axis] {
               VMOV 3 mom_spindle_axis mom_sys_spindle_axis
            } else {
               VMOV 3 mom_kin_spindle_axis mom_sys_spindle_axis
            }

         } elseif { [string match "Table" $mom_kin_5th_axis_type] } {

            VMOV 3 mom_tool_axis vec

            switch $mom_kin_4th_axis_plane {
               XY {
                  set vec(2) 0.0
               }
               ZX {
                  set vec(1) 0.0
               }
               YZ {
                  set vec(0) 0.0
               }
            }

           # Reworked logic to prevent potential error
            set len [VEC3_mag vec]
            if { [EQ_is_gt $len 0.0] } {
               VEC3_unitize vec mom_sys_spindle_axis
            } else {
               set mom_sys_spindle_axis(0) 0.0
               set mom_sys_spindle_axis(1) 0.0
               set mom_sys_spindle_axis(2) 1.0
            }

         } else {

            VMOV 3 mom_tool_axis mom_sys_spindle_axis
         }

         set mom_cycle_feed_to_pos(0)    [expr $mom_pos(0) + $mom_cycle_feed_to    * $mom_sys_spindle_axis(0)]
         set mom_cycle_feed_to_pos(1)    [expr $mom_pos(1) + $mom_cycle_feed_to    * $mom_sys_spindle_axis(1)]
         set mom_cycle_feed_to_pos(2)    [expr $mom_pos(2) + $mom_cycle_feed_to    * $mom_sys_spindle_axis(2)]

         set mom_cycle_rapid_to_pos(0)   [expr $mom_pos(0) + $mom_cycle_rapid_to   * $mom_sys_spindle_axis(0)]
         set mom_cycle_rapid_to_pos(1)   [expr $mom_pos(1) + $mom_cycle_rapid_to   * $mom_sys_spindle_axis(1)]
         set mom_cycle_rapid_to_pos(2)   [expr $mom_pos(2) + $mom_cycle_rapid_to   * $mom_sys_spindle_axis(2)]

         set mom_cycle_retract_to_pos(0) [expr $mom_pos(0) + $mom_cycle_retract_to * $mom_sys_spindle_axis(0)]
         set mom_cycle_retract_to_pos(1) [expr $mom_pos(1) + $mom_cycle_retract_to * $mom_sys_spindle_axis(1)]
         set mom_cycle_retract_to_pos(2) [expr $mom_pos(2) + $mom_cycle_retract_to * $mom_sys_spindle_axis(2)]
      }


      global mom_kin_linearization_flag

     #<lll> Removed RETARCT and add CYCLE & rapid_move
      if { ![string compare "TRUE"       $mom_kin_linearization_flag] &&\
            [string compare "RAPID"      $mom_motion_type]            &&\
            [string compare "CYCLE"      $mom_motion_type]            &&\
            [string compare "rapid_move" $mom_motion_event] } {

         LINEARIZE_LOCK_MOTION

        # Only needed after linearization
         MOM_reload_variable -a mom_pos

      } else {

         if { ![info exists mom_prev_rot_ang_4th] } { set mom_prev_rot_ang_4th 0.0 }
         if { ![info exists mom_prev_rot_ang_5th] } { set mom_prev_rot_ang_5th 0.0 }

        # Add condition to march along shortest route
         set __reload_kin 0
         if [string match "5_axis_*table" $mom_kin_machine_type] {

           #<gsl> Not to reload during contouring
            if { [string compare "initial_move" $mom_motion_event] &&\
                 [string compare "first_move"   $mom_motion_event] &&\
                 [string compare "linear_move"  $mom_motion_event] &&\
                 [string compare "APPROACH"     $mom_motion_type]  &&\
                 [string compare "DEPARTURE"    $mom_motion_type] } {

               set save_kin_5th_axis_direction $mom_kin_5th_axis_direction
               set mom_kin_5th_axis_direction "SHORTEST_DISTANCE" ;# Will cause ROTSET not to do anything
               set __reload_kin 1
            }
         }

         if [string match "4_axis_table" $mom_kin_machine_type] {

            set save_kin_4th_axis_direction $mom_kin_4th_axis_direction
            set mom_kin_4th_axis_direction "SHORTEST_DISTANCE" ;# Will cause ROTSET not to do anything
            set __reload_kin 1
         }

         if { $__reload_kin } { MOM_reload_kinematics }


         LINEARIZE_LOCK_OUTPUT -1


         set __reload_kin 0
         if { [info exists save_kin_5th_axis_direction] } {
            set mom_kin_5th_axis_direction $save_kin_5th_axis_direction
            unset save_kin_5th_axis_direction
            set __reload_kin 1
         }

         if { [info exists save_kin_4th_axis_direction] } {
            set mom_kin_4th_axis_direction $save_kin_4th_axis_direction
            unset save_kin_4th_axis_direction
            set __reload_kin 1
         }

         if { $__reload_kin } { MOM_reload_kinematics }


         #<09-15-09 wbh> We must call ROTSET only one time for the 4th and/or 5th axis.
         # Since ROTSET was called in LINEARIZE_LOCK_OUTPUT,
         # we should reload mom_prev_rot_ang_5th if it exists.
         #
         if [string match "5_axis_*table" $mom_kin_machine_type] {

           #<04-08-2014 gsl> Add condition to reverse table rotation
            if { [string match "MAGNITUDE_DETERMINES_DIRECTION" $mom_kin_5th_axis_direction] &&\
                 [string match "Table" $mom_kin_5th_axis_type] } {

              # ==> DOT tool axis vector with table axis vector to reverse rotation
               global mom_kin_5th_axis_vector
               set sign [expr ([VEC3_dot mom_tool_axis mom_kin_5th_axis_vector] > 0) ? 1 : -1]
               set mom_out_angle_pos(1) [expr $sign*$mom_out_angle_pos(1)]
            }

            set mom_prev_rot_ang_5th $mom_out_angle_pos(1)
            MOM_reload_variable mom_prev_rot_ang_5th
         }
      }

      set mom_prev_rot_ang_4th $mom_out_angle_pos(0)
      MOM_reload_variable mom_prev_rot_ang_4th


     #VVVVVVVVVVVVVVVVVVVVVVVVVVVVVVV
     # > Do not reload mom_pos here!
     # MOM_reload_variable -a mom_pos
   }
}


#=============================================================
proc LOCK_AXIS_SUB { axis } {
#=============================================================
# called by SET_LOCK

  global mom_pos mom_lock_axis_value_defined mom_lock_axis_value

   if { $mom_lock_axis_value_defined == 1 } {
      return $mom_lock_axis_value
   } else {
      return $mom_pos($axis)
   }
}


#=============================================================
proc MAXMIN_ANGLE { a max min {tol_flag 0} } {
#=============================================================
   if { $tol_flag == 0 } { ;# Direct comparison

      while { $a < $min } { set a [expr $a + 360.0] }
      while { $a > $max } { set a [expr $a - 360.0] }

   } else { ;# Tolerant comparison

      while { [EQ_is_lt $a $min] } { set a [expr $a + 360.0] }
      while { [EQ_is_gt $a $max] } { set a [expr $a - 360.0] }
   }

return $a
}


#=============================================================
proc OPERATOR_MSG { msg {seq_no 0} } {
#=============================================================
   foreach s [split $msg \n] {
      if { !$seq_no } {
         MOM_output_text "$::mom_sys_control_out $s $::mom_sys_control_in"
      } else {
         MOM_output_literal "$::mom_sys_control_out $s $::mom_sys_control_in"
      }
   }

   set ::mom_o_buffer ""
}


#=============================================================
proc PAUSE { args } {
#=============================================================
# Revisions:
#-----------
# 05-19-10 gsl - Use EXEC command
#

   global env

   if { [info exists env(PB_SUPPRESS_UGPOST_DEBUG)]  &&  $env(PB_SUPPRESS_UGPOST_DEBUG) == 1 } {
  return
   }


   global gPB

   if { [info exists gPB(PB_disable_MOM_pause)]  &&  $gPB(PB_disable_MOM_pause) == 1 } {
  return
   }


   global tcl_platform

   set cam_aux_dir  [MOM_ask_env_var UGII_CAM_AUXILIARY_DIR]

   if { [string match "*windows*" $tcl_platform(platform)] } {
      set ug_wish "ugwish.exe"
   } else {
      set ug_wish ugwish
   }

   if { [file exists ${cam_aux_dir}$ug_wish]  &&  [file exists ${cam_aux_dir}mom_pause.tcl] } {

      set title ""
      set msg ""

      if { [llength $args] == 1 } {
         set msg [lindex $args 0]
      }

      if { [llength $args] > 1 } {
         set title [lindex $args 0]
         set msg [lindex $args 1]
      }

      set command_string [concat \"${cam_aux_dir}$ug_wish\" \"${cam_aux_dir}mom_pause.tcl\" \"$title\" \"$msg\"]

      set res [EXEC $command_string]


      switch [string trim $res] {
         no {
            set gPB(PB_disable_MOM_pause) 1
         }
         cancel {
            set gPB(PB_disable_MOM_pause) 1

            uplevel #0 {
               MOM_abort "*** User Abort Post Processing *** "
            }
         }
         default {
            return
         }
      }

   } else {

      CATCH_WARNING "PAUSE not executed -- \"$ug_wish\" or \"mom_pause.tcl\" not found"
   }
}


#=============================================================
proc PAUSE_win64 { args } {
#=============================================================
   global env
   if { [info exists env(PB_SUPPRESS_UGPOST_DEBUG)]  &&  $env(PB_SUPPRESS_UGPOST_DEBUG) == 1 } {
  return
   }

   global gPB
   if { [info exists gPB(PB_disable_MOM_pause)]  &&  $gPB(PB_disable_MOM_pause) == 1 } {
  return
   }


   set cam_aux_dir  [MOM_ask_env_var UGII_CAM_AUXILIARY_DIR]
   set ug_wish "ugwish.exe"

   if { [file exists ${cam_aux_dir}$ug_wish] &&\
        [file exists ${cam_aux_dir}mom_pause_win64.tcl] } {

      set title ""
      set msg ""

      if { [llength $args] == 1 } {
         set msg [lindex $args 0]
      }

      if { [llength $args] > 1 } {
         set title [lindex $args 0]
         set msg [lindex $args 1]
      }


     ######
     # Define a scratch file and pass it to mom_pause_win64.tcl script -
     #
     #   A separated process will be created to construct the Tk dialog.
     #   This process will communicate with the main process via the state of a scratch file.
     #   This scratch file will collect the messages that need to be conveyed from the
     #   child process to the main process.
     ######
      global mom_logname
      set pause_file_name "$env(TEMP)/${mom_logname}_mom_pause_[clock clicks].txt"


     ######
     # Path names should be per unix style for "open" command
     ######
      regsub -all {\\} $pause_file_name {/}  pause_file_name
      regsub -all { }  $pause_file_name {\ } pause_file_name
      regsub -all {\\} $cam_aux_dir {/}  cam_aux_dir
      regsub -all { }  $cam_aux_dir {\ } cam_aux_dir

      if [file exists $pause_file_name] {
         file delete -force $pause_file_name
      }


     ######
     # Note that the argument order for mom_pasue.tcl has been changed
     # The assumption at this point is we will always have the communication file as the first
     # argument and optionally the title and message as the second and third arguments
     ######
      open "|${cam_aux_dir}$ug_wish ${cam_aux_dir}mom_pause_win64.tcl ${pause_file_name} {$title} {$msg}"


     ######
     # Waiting for the mom_pause to complete its process...
     # - This is indicated when the scratch file materialized and became read-only.
     ######
      while { ![file exists $pause_file_name] || [file writable $pause_file_name] } { }


     ######
     # Delay a 100 milli-seconds to ensure that sufficient time is given for the other process to complete.
     ######
      after 100


     ######
     # Open the scratch file to read and process the information.  Close it afterward.
     ######
      set fid [open "$pause_file_name" r]

      set res [string trim [gets $fid]]
      switch $res {
         no {
            set gPB(PB_disable_MOM_pause) 1
         }
         cancel {
            close $fid
            file delete -force $pause_file_name

            set gPB(PB_disable_MOM_pause) 1

            uplevel #0 {
               MOM_abort "*** User Abort Post Processing *** "
            }
         }
         default {}
      }


     ######
     # Delete the scratch file
     ######
      close $fid
      file delete -force $pause_file_name
   }
}


#=============================================================
proc PAUSE_x { args } {
#=============================================================
   global env
   if { [info exists env(PB_SUPPRESS_UGPOST_DEBUG)]  &&  $env(PB_SUPPRESS_UGPOST_DEBUG) == 1 } {
  return
   }

   global gPB
   if { [info exists gPB(PB_disable_MOM_pause)]  &&  $gPB(PB_disable_MOM_pause) == 1 } {
  return
   }



  #==========
  # Win64 OS
  #
   global tcl_platform

   if { [string match "*windows*" $tcl_platform(platform)] } {
      global mom_sys_processor_archit

      if { ![info exists mom_sys_processor_archit] } {
         set pVal ""
         set env_vars [array get env]
         set idx [lsearch $env_vars "PROCESSOR_ARCHITE*"]
         if { $idx >= 0 } {
            set pVar [lindex $env_vars $idx]
            set pVal [lindex $env_vars [expr $idx + 1]]
         }
         set mom_sys_processor_archit $pVal
      }

      if { [string match "*64*" $mom_sys_processor_archit] } {

         PAUSE_win64 $args
  return
      }
   }



   set cam_aux_dir  [MOM_ask_env_var UGII_CAM_AUXILIARY_DIR]


   if { [string match "*windows*" $tcl_platform(platform)] } {
     set ug_wish "ugwish.exe"
   } else {
     set ug_wish ugwish
   }

   if { [file exists ${cam_aux_dir}$ug_wish] && [file exists ${cam_aux_dir}mom_pause.tcl] } {

      set title ""
      set msg ""

      if { [llength $args] == 1 } {
         set msg [lindex $args 0]
      }

      if { [llength $args] > 1 } {
         set title [lindex $args 0]
         set msg [lindex $args 1]
      }

      set res [exec ${cam_aux_dir}$ug_wish ${cam_aux_dir}mom_pause.tcl $title $msg]
      switch $res {
         no {
            set gPB(PB_disable_MOM_pause) 1
         }
         cancel {
            set gPB(PB_disable_MOM_pause) 1

            uplevel #0 {
               MOM_abort "*** User Abort Post Processing *** "
            }
         }
         default { return }
      }
   }
}


#=============================================================
proc PREFERRED_SOLUTION {  } {
#=============================================================
# To be called by PB_CMD_kin_before_motion
# ==> Perhaps, after the 4-axis output validation!
# ==> Not yet released officially
#
#  UDE "Set Preferred Solution" can be specified with the operation in question.
#  This event will be handled before "Lock Axis" to choose, possibly,
#  the alternate solution of a 5-axis motion based on the perferred
#  delimiter (mom_preferred_zone_flag) such as X/Y-plus(or minus) or
#  4th/5th-angle etc. Choices can be
#
#    [XPLUS | XMINUS | YPLUS | YMINUS | FOURTH | FIFTH].
#
#
#  => Should this flag be in effect forever until cancelled by
#     another instance of the same UDE that turns it off?
#  => Initial rotary angle can be influenced by using a "Rotate" UDE.
#
#
   if [CMD_EXIST PB_CMD__choose_preferred_solution] {
      PB_CMD__choose_preferred_solution
   }
}


#=============================================================
proc REPOSITION_ERROR_CHECK { warn } {
#=============================================================
# not called in this script

   global mom_kin_4th_axis_max_limit mom_kin_4th_axis_min_limit
   global mom_kin_5th_axis_max_limit mom_kin_5th_axis_min_limit
   global mom_pos mom_prev_pos mom_alt_pos mom_alt_prev_pos
   global mom_sys_rotary_error mom_warning_info mom_kin_machine_type

   if { [string compare "secondary rotary position being used" $warn] || [string index $mom_kin_machine_type 0] != 5 } {
      set mom_sys_rotary_error $warn
return
   }

   set mom_sys_rotary_error 0

   set a4 [expr $mom_alt_pos(3)+360.0]
   set a5 [expr $mom_alt_pos(4)+360.0]

   while { [expr $a4-$mom_kin_4th_axis_min_limit] > 360.0 } { set a4 [expr $a4-360.0] }
   while { [expr $a5-$mom_kin_5th_axis_min_limit] > 360.0 } { set a5 [expr $a5-360.0] }

   if { $a4 <= $mom_kin_4th_axis_max_limit && $a5 <= $mom_kin_5th_axis_max_limit } {
return
   }

   for { set i 0 } { $i < 2 } { incr i } {
      set rot($i) [expr $mom_pos([expr $i+3]) - $mom_prev_pos([expr $i+3])]
      while { $rot($i) > 180.0 } { set rot($i) [expr $rot($i)-360.0] }
      while { $rot($i) < 180.0 } { set rot($i) [expr $rot($i)+360.0] }
      set rot($i) [expr abs($rot($i))]

      set rotalt($i) [expr $mom_alt_pos([expr $i+3]) - $mom_prev_pos([expr $i+3])]
      while { $rotalt($i) > 180.0 } { set rotalt($i) [expr $rotalt($i)-360.0] }
      while { $rotalt($i) < 180.0 } { set rotalt($i) [expr $rotalt($i)+360.0] }
      set rotalt($i) [expr abs($rotalt($i))]
   }

   if { [EQ_is_equal [expr $rot(0)+$rot(1)] [expr $rotalt(0)+$rotalt(1)]] } {
return
   }

   set mom_sys_rotary_error $warn
}


#=============================================================
proc RESET_ROTARY_SIGN { ang pre_ang axis } {
#=============================================================
# Called by ROTARY_AXIS_RETRACT
#
# The input parameters "ang" & "pre_ang" must use same unit. (Both in degree or radian)

   global mom_kin_4th_axis_direction mom_kin_5th_axis_direction
   global mom_kin_4th_axis_rotation mom_kin_5th_axis_rotation
   global mom_rotary_direction_4th mom_rotary_direction_5th

   set abs_ang [expr abs($ang)]
   set abs_pre [expr abs($pre_ang)]
   if { $axis == 3 && ![string compare "SIGN_DETERMINES_DIRECTION" $mom_kin_4th_axis_direction] } {
    # The fourth axis.
      if { $abs_ang > $abs_pre } {
         set mom_rotary_direction_4th 1
      } elseif { $abs_ang < $abs_pre } {
         set mom_rotary_direction_4th -1
      }
   } elseif { $axis == 4 && ![string compare "SIGN_DETERMINES_DIRECTION" $mom_kin_5th_axis_direction] } {
    # The fifth axis.
      if { $abs_ang > $abs_pre } {
         set mom_rotary_direction_5th 1
      } elseif { $abs_ang < $abs_pre } {
         set mom_rotary_direction_5th -1
      }
   }
}


#=============================================================
proc RETRACT_POINT_CHECK { refpt axis retpt } {
#=============================================================
# called by CALC_SPHERICAL_RETRACT_POINT & CALC_CYLINDRICAL_RETRACT_POINT

  upvar $refpt rfp ; upvar $axis ax ; upvar $retpt rtp

#
#  determine if retraction point is "below" the retraction plane
#  if the tool is already in a safe position, do not retract
#
#  return 0    no retract needed
#         1     retraction needed
#

   VEC3_sub rtp rfp vec
   if { [VEC3_is_zero vec] } {
return 0
   }

   set x [VEC3_unitize vec vec1]
   set dir [VEC3_dot ax vec1]

   if { $dir <= 0.0 } {
return 0
   } else {
return 1
   }
}


#=============================================================
proc ROTARY_AXIS_RETRACT {  } {
#=============================================================
# called by PB_CMD_kin_before_motion

#  This command is used by four and five axis posts to retract
#  from the part when the rotary axis become discontinuous.  This
#  command is activated by setting the axis limit violation
#  action to "retract / re-engage".
#

  #(pb903) Removed restriction below; command may be used in other situations
  # Must be called by PB_CMD_kin_before_motion
  if 0 {
   if { ![CALLED_BY "PB_CMD_kin_before_motion"] } {
 return
   }
  }

   global mom_sys_rotary_error
   global mom_motion_event


   if { ![info exists mom_sys_rotary_error] } {
return
   }

   set rotary_error_code $mom_sys_rotary_error

  # Make sure mom_sys_rotary_error is always unset.
   unset mom_sys_rotary_error


   if { [info exists mom_motion_event] } {
      if { $rotary_error_code != 0 && ![string compare "linear_move" $mom_motion_event] } {
        #<06-25-12 gsl> The above conditions have been checked in PB_CMD_kin_before_motion already.
        #               We should consider removing these conditions for performance sake!!!
         global mom_kin_reengage_distance
         global mom_kin_rotary_reengage_feedrate
         global mom_kin_rapid_feed_rate
         global mom_pos
         global mom_prev_pos
         global mom_prev_rot_ang_4th mom_prev_rot_ang_5th
         global mom_kin_4th_axis_direction mom_kin_4th_axis_leader
         global mom_out_angle_pos mom_kin_5th_axis_direction mom_kin_5th_axis_leader
         global mom_kin_4th_axis_center_offset mom_kin_5th_axis_center_offset
         global mom_sys_leader mom_tool_axis mom_prev_tool_axis mom_kin_4th_axis_type
         global mom_kin_spindle_axis
         global mom_alt_pos mom_prev_alt_pos mom_feed_rate
         global mom_kin_rotary_reengage_feedrate
         global mom_feed_engage_value mom_feed_cut_value
         global mom_kin_4th_axis_limit_action mom_warning_info
         global mom_kin_4th_axis_min_limit mom_kin_4th_axis_max_limit
         global mom_kin_5th_axis_min_limit mom_kin_5th_axis_max_limit

        #
        #  Check for the limit action being warning only.  If so, issue warning and leave
        #
         if { ![string compare "Warning" $mom_kin_4th_axis_limit_action] } {
            CATCH_WARNING "Rotary axis limit violated, discontinuous motion may result."
            return
         } elseif { ![string compare "User Defined" $mom_kin_4th_axis_limit_action] } {
          #<04-17-09 wbh> add the case for user defined
            PB_user_def_axis_limit_action
            return
         }

        #
        #  The previous rotary info is only available after the first motion.
        #
         if { ![info exists mom_prev_rot_ang_4th] } {
            set mom_prev_rot_ang_4th [MOM_ask_address_value fourth_axis]
         }
         if { ![info exists mom_prev_rot_ang_5th] } {
            set mom_prev_rot_ang_5th [MOM_ask_address_value fifth_axis]
         }

        #
        #  Determine the type of rotary violation encountered.  There are
        #  three distinct possibilities.
        #
        #  "ROTARY CROSSING LIMIT" and a four axis machine tool.  The fourth
        #      axis will be repositioned by either +360 or -360 before
        #      re-engaging. (roterr = 0)
        #
        #  "ROTARY CROSSING LIMIT" and a five axis machine tool.  There are two
        #      possible solutions.  If the axis that crossed a limit can be
        #      repositioned by adding or subtracting 360, then that solution
        #      will be used.  (roterr = 0) If there is only one position available and it is
        #      not in the valid travel limits, then the alternate position will
        #      be tested.  If valid, then the "secondary rotary position being used"
        #      method will be used. (roterr = 2)
        #      If the aternate position cannot be used a warning will be given.
        #
        #  "secondary rotary position being used".  Can only occur with a five
        #      axis machine tool.  The tool will reposition to the alternate
        #      current rotary position and re-engage to the alternate current
        #      linear position.  (roterr = 1)
        #
        #
        #    roterr = 0 :
        #      Rotary Reposition : mom_prev_pos(3,4) +- 360
        #      Linear Re-Engage :  mom_prev_pos(0,1,2)
        #      Final End Point :   mom_pos(0-4)
        #
        #    roterr = 1 :
        #      Rotary Reposition : mom_prev_alt_pos(3,4)
        #      Linear Re-Engage :  mom_prev_alt_pos(0,1,2)
        #      Final End Point :   mom_pos(0-4)
        #
        #    roterr = 2 :
        #      Rotary Reposition : mom_prev_alt_pos(3,4)
        #      Linear Re-Engage :  mom_prev_alt_pos(0,1,2)
        #      Final End Point :   mom_alt_pos(0-4)
        #
        #    For all cases, a warning will be given if it is not possible to
        #    to cut from the re-calculated previous position to move end point.
        #    For all valid cases the tool will, retract from the part, reposition
        #    the rotary axis and re-engage back to the part.
        #

         if { ![string compare "ROTARY CROSSING LIMIT." $rotary_error_code] } {
            global mom_kin_machine_type

            set machine_type [string tolower $mom_kin_machine_type]
            switch $machine_type {
               5_axis_dual_table -
               5_axis_dual_head  -
               5_axis_head_table {

                  set d [expr $mom_out_angle_pos(0) - $mom_prev_rot_ang_4th]

                  if { [expr abs($d)] > 180.0 } {
                     set min $mom_kin_4th_axis_min_limit
                     set max $mom_kin_4th_axis_max_limit
                     if { $d > 0.0 } {
                        set ang [expr $mom_prev_rot_ang_4th + 360.0]
                     } else {
                        set ang [expr $mom_prev_rot_ang_4th - 360.0]
                     }
                  } else {
                     set min $mom_kin_5th_axis_min_limit
                     set max $mom_kin_5th_axis_max_limit
                     set d [expr $mom_out_angle_pos(1) - $mom_prev_rot_ang_5th]
                     if { $d > 0.0 } {
                        set ang [expr $mom_prev_rot_ang_5th + 360.0]
                     } else {
                        set ang [expr $mom_prev_rot_ang_5th - 360.0]
                     }
                  }

                  if { $ang >= $min && $ang <= $max } { ;# ==> 5th axis min/max will be used here(?)
                     set roterr 0
                  } else {
                     set roterr 2
                  }
               }

               default { set roterr 0 }
            }
         } else {

            set roterr 1
         }

        #
        #  Retract from part
        #
         VMOV 5 mom_pos save_pos
         VMOV 5 mom_prev_pos save_prev_pos
         VMOV 2 mom_out_angle_pos save_out_angle_pos
         set save_feedrate $mom_feed_rate

         global mom_kin_output_unit mom_part_unit
         if { ![string compare $mom_kin_output_unit $mom_part_unit] } {
            set mom_sys_unit_conversion "1.0"
         } elseif { ![string compare "IN" $mom_kin_output_unit] } {
            set mom_sys_unit_conversion [expr 1.0/25.4]
         } else {
            set mom_sys_unit_conversion 25.4
         }

        #<01-07-10 wbh> Fix pr6192146.
        # Declare/Set the variables used to convert the feed rate from MMPR/IPR to MMPM/IPM.
         global mom_spindle_rpm
         global mom_feed_approach_unit mom_feed_cut_unit
         global mom_feed_engage_unit mom_feed_retract_unit
         set mode_convert_scale "1.0"
         if { [info exists mom_spindle_rpm] && [EQ_is_gt $mom_spindle_rpm 0.0] } {
            set mode_convert_scale $mom_spindle_rpm
         }

         global mom_sys_spindle_axis
         GET_SPINDLE_AXIS mom_prev_tool_axis

         global mom_kin_retract_type
         global mom_kin_retract_distance
         global mom_kin_retract_plane

         if { ![info exists mom_kin_retract_distance] } {
            if { [info exists mom_kin_retract_plane] } {
              # Convert legacy variable
               set mom_kin_retract_distance $mom_kin_retract_plane
            } else {
               set mom_kin_retract_distance 10.0
            }
         }

         if { ![info exists mom_kin_retract_type] } {
            set mom_kin_retract_type "DISTANCE"
         }

        #
        #  Pre-release type conversion
        #
         if { [string match "PLANE" $mom_kin_retract_type] } {
            set mom_kin_retract_type "SURFACE"
         }

         switch $mom_kin_retract_type {
            SURFACE {
               set cen(0) 0.0
               set cen(1) 0.0
               set cen(2) 0.0
               if { [info exists mom_kin_4th_axis_center_offset] } {
                  VEC3_add cen mom_kin_4th_axis_center_offset cen
               }

               if { ![string compare "Table" $mom_kin_4th_axis_type] } {
                  set num_sol [CALC_CYLINDRICAL_RETRACT_POINT mom_prev_pos mom_kin_spindle_axis\
                                                              $mom_kin_retract_distance ret_pt]
               } else {
                  set num_sol [CALC_SPHERICAL_RETRACT_POINT   mom_prev_pos mom_prev_tool_axis cen\
                                                              $mom_kin_retract_distance ret_pt]
               }
               if {$num_sol != 0} {VEC3_add ret_pt cen mom_pos}
            }

            DISTANCE -
            default {
               set mom_pos(0) [expr $mom_prev_pos(0) + $mom_kin_retract_distance*$mom_sys_spindle_axis(0)]
               set mom_pos(1) [expr $mom_prev_pos(1) + $mom_kin_retract_distance*$mom_sys_spindle_axis(1)]
               set mom_pos(2) [expr $mom_prev_pos(2) + $mom_kin_retract_distance*$mom_sys_spindle_axis(2)]
               set num_sol 1
            }
         }


         global mom_motion_distance
         global mom_feed_rate_number
         global mom_feed_retract_value
         global mom_feed_approach_value


         set dist [expr $mom_kin_reengage_distance*2.0]

         if { $num_sol != 0 } {

        #
        #  Retract from the part at rapid feed rate.  This is the same for all conditions.
        #
            MOM_suppress once fourth_axis fifth_axis
            set mom_feed_rate [expr $mom_feed_retract_value*$mom_sys_unit_conversion]
           #<01-07-10 wbh> Convert the feed rate from MMPR/IPR to MMPM/IPM
            if { [info exists mom_feed_retract_unit] && [string match "*pr" $mom_feed_retract_unit] } {
               set mom_feed_rate [expr $mom_feed_rate * $mode_convert_scale]
            }
            if { [EQ_is_equal $mom_feed_rate 0.0] } {
               set mom_feed_rate [expr $mom_kin_rapid_feed_rate*$mom_sys_unit_conversion]
            }
            VEC3_sub mom_pos mom_prev_pos del_pos
            set dist [VEC3_mag del_pos]

           #<03-13-08 gsl> Replaced next call
           # global mom_sys_frn_factor
           # set mom_feed_rate_number [expr ($mom_sys_frn_factor*$mom_feed_rate)/ $dist]
            set mom_feed_rate_number [SET_FEEDRATE_NUMBER $dist $mom_feed_rate]
            FEEDRATE_SET
            set retract "yes"
         } else {
            CATCH_WARNING "Retraction geometry is defined inside of the current point.\n\
                           No retraction will be output. Set the retraction distance to a greater value."
            set retract "no"
         }

         if { $roterr == 0 } {
#
#  This section of code handles the case where a limit forces a reposition to an angle
#  by adding or subtracting 360 until the new angle is within the limits.
#  This is either a four axis case or a five axis case where it is not a problem
#  with the inverse kinematics forcing a change of solution.
#  This is only a case of "unwinding" the table.
#
            if { ![string compare "yes"  $retract] } {
               PB_CMD_retract_move
            }

           #
           #  Move to previous rotary position
           #  <04-01-2013 gsl> mom_rev_pos(3,4) may have not been affected, we may just borrow them
           #                   as mom_out_angle_pos for subsequent output instead of recomputing them thru ROTSET(?)
           #
            if { [info exists mom_kin_4th_axis_direction] } {
               set mom_out_angle_pos(0) [ROTSET $mom_prev_pos(3) $mom_out_angle_pos(0) $mom_kin_4th_axis_direction\
                                                $mom_kin_4th_axis_leader mom_sys_leader(fourth_axis)\
                                                $mom_kin_4th_axis_min_limit $mom_kin_4th_axis_max_limit]
            }
            if { [info exists mom_kin_5th_axis_direction] } {
               set mom_out_angle_pos(1) [ROTSET $mom_prev_pos(4) $mom_out_angle_pos(1) $mom_kin_5th_axis_direction\
                                                $mom_kin_5th_axis_leader mom_sys_leader(fifth_axis)\
                                                $mom_kin_5th_axis_min_limit $mom_kin_5th_axis_max_limit]
            }

            PB_CMD_reposition_move

           #
           #  Position back to part at approach feed rate
           #
            GET_SPINDLE_AXIS mom_prev_tool_axis
            for { set i 0 } { $i < 3 } { incr i } {
               set mom_pos($i) [expr $mom_prev_pos($i) + $mom_kin_reengage_distance * $mom_sys_spindle_axis($i)]
            }
            set mom_feed_rate [expr $mom_feed_approach_value * $mom_sys_unit_conversion]
           #<01-07-10 wbh> Convert the feed rate from MMPR/IPR to MMPM/IPM
            if { [info exists mom_feed_approach_unit] && [string match "*pr" $mom_feed_approach_unit] } {
               set mom_feed_rate [expr $mom_feed_rate * $mode_convert_scale]
            }
            if { [EQ_is_equal $mom_feed_rate 0.0] } {
               set mom_feed_rate [expr $mom_kin_rapid_feed_rate*$mom_sys_unit_conversion]
            }
            set dist [expr $dist-$mom_kin_reengage_distance]
            set mom_feed_rate_number [SET_FEEDRATE_NUMBER $dist $mom_feed_rate]
            FEEDRATE_SET
            MOM_suppress once fourth_axis fifth_axis
            PB_CMD_linear_move

           #
           #  Feed back to part at engage feed rate
           #
            MOM_suppress once fourth_axis fifth_axis
            if { $mom_feed_engage_value  > 0.0 } {
               set mom_feed_rate [expr $mom_feed_engage_value*$mom_sys_unit_conversion]
              #<01-07-10 wbh> Convert the feed rate from MMPR/IPR to MMPM/IPM
               if { [info exists mom_feed_engage_unit] && [string match "*pr" $mom_feed_engage_unit] } {
                  set mom_feed_rate [expr $mom_feed_rate * $mode_convert_scale]
               }
            } elseif { $mom_feed_cut_value  > 0.0 } {
               set mom_feed_rate [expr $mom_feed_cut_value*$mom_sys_unit_conversion]
              #<01-07-10 wbh> Convert the feed rate from MMPR/IPR to MMPM/IPM
               if { [info exists mom_feed_cut_unit] && [string match "*pr" $mom_feed_cut_unit] } {
                  set mom_feed_rate [expr $mom_feed_rate * $mode_convert_scale]
               }
            } else {
               set mom_feed_rate [expr 10.0*$mom_sys_unit_conversion]
            }

            VEC3_sub mom_pos mom_prev_pos del_pos
            set mom_feed_rate_number [SET_FEEDRATE_NUMBER $mom_kin_reengage_distance $mom_feed_rate]
            FEEDRATE_SET
            VMOV 3 mom_prev_pos mom_pos
            PB_CMD_linear_move

            VEC3_sub mom_pos save_pos del_pos
            set dist [VEC3_mag del_pos]
            set mom_feed_rate_number [SET_FEEDRATE_NUMBER $dist $mom_feed_rate]
            FEEDRATE_SET

            VMOV 5 save_pos mom_pos
            VMOV 5 save_prev_pos mom_prev_pos
            VMOV 2 save_out_angle_pos mom_out_angle_pos

         } else {
#
#  This section of code handles the case where there are two solutions to the tool axis inverse kinematics.
#  The post is forced to change from one solution to the other.  This causes a discontinuity in the tool path.
#  The post needs to retract, rotate to the new rotaries, then position back to the part using the alternate
#  solution.
#
            #
            #  Check for rotary axes in limits before retracting
            #
            set res [ANGLE_CHECK mom_prev_alt_pos(3) 4]
            if { $res == 1 } {
               set mom_out_angle_pos(0) [ROTSET $mom_prev_alt_pos(3) $mom_prev_rot_ang_4th $mom_kin_4th_axis_direction\
                                                $mom_kin_4th_axis_leader mom_sys_leader(fourth_axis)\
                                                $mom_kin_4th_axis_min_limit  $mom_kin_4th_axis_max_limit 1]
            } elseif { $res == 0 } {
               set mom_out_angle_pos(0) $mom_prev_alt_pos(3)
            } else {
               CATCH_WARNING "Not possible to position to alternate rotary axis positions. Gouging may result"
               VMOV 5 save_pos mom_pos

             return
            }

            set res [ANGLE_CHECK mom_prev_alt_pos(4) 5]
            if { $res == 1 } {
               set mom_out_angle_pos(1) [ROTSET $mom_prev_alt_pos(4) $mom_prev_rot_ang_5th $mom_kin_5th_axis_direction\
                                                $mom_kin_5th_axis_leader mom_sys_leader(fifth_axis)\
                                                $mom_kin_5th_axis_min_limit $mom_kin_5th_axis_max_limit 1]
            } elseif { $res == 0 } {
               set mom_out_angle_pos(1) $mom_prev_alt_pos(4)
            } else {
               CATCH_WARNING "Not possible to position to alternate rotary axis positions. Gouging may result"
               VMOV 5 save_pos mom_pos

             return
            }

            set mom_prev_pos(3) $mom_pos(3)
            set mom_prev_pos(4) $mom_pos(4)
            FEEDRATE_SET

            if { ![string compare "yes" $retract] } { PB_CMD_retract_move }
           #
           #  Move to alternate rotary position
           #
            set mom_pos(3) $mom_prev_alt_pos(3)
            set mom_pos(4) $mom_prev_alt_pos(4)
            set mom_prev_rot_ang_4th $mom_out_angle_pos(0)
            set mom_prev_rot_ang_5th $mom_out_angle_pos(1)
            VMOV 3 mom_prev_pos mom_pos
            FEEDRATE_SET
            PB_CMD_reposition_move

           #
           #  Position back to part at approach feed rate
           #
            set mom_prev_pos(3) $mom_pos(3)
            set mom_prev_pos(4) $mom_pos(4)
            for { set i 0 } { $i < 3 } { incr i } {
              set mom_pos($i) [expr $mom_prev_alt_pos($i)+$mom_kin_reengage_distance*$mom_sys_spindle_axis($i)]
            }
            MOM_suppress once fourth_axis fifth_axis
            set mom_feed_rate [expr $mom_feed_approach_value*$mom_sys_unit_conversion]

           #<01-07-10 wbh> Convert the feed rate from MMPR/IPR to MMPM/IPM
            if { [info exists mom_feed_approach_unit] && [string match "*pr" $mom_feed_approach_unit] } {
               set mom_feed_rate [expr $mom_feed_rate * $mode_convert_scale]
            }
            if { [EQ_is_equal $mom_feed_rate 0.0] } {
              set mom_feed_rate [expr $mom_kin_rapid_feed_rate * $mom_sys_unit_conversion]
            }
            set dist [expr $dist-$mom_kin_reengage_distance]
            set mom_feed_rate_number [SET_FEEDRATE_NUMBER $dist $mom_feed_rate]
            FEEDRATE_SET
            PB_CMD_linear_move

           #
           #  Feed back to part at engage feed rate
           #
            MOM_suppress once fourth_axis fifth_axis
            if { $mom_feed_engage_value  > 0.0 } {
               set mom_feed_rate [expr $mom_feed_engage_value*$mom_sys_unit_conversion]
              #<01-07-10 wbh> Convert the feed rate from MMPR/IPR to MMPM/IPM
               if { [info exists mom_feed_engage_unit] && [string match "*pr" $mom_feed_engage_unit] } {
                  set mom_feed_rate [expr $mom_feed_rate * $mode_convert_scale]
               }
            } elseif { $mom_feed_cut_value  > 0.0 } {
               set mom_feed_rate [expr $mom_feed_cut_value*$mom_sys_unit_conversion]
              #<01-07-10 wbh> Convert the feed rate from MMPR/IPR to MMPM/IPM
               if { [info exists mom_feed_cut_unit] && [string match "*pr" $mom_feed_cut_unit] } {
                  set mom_feed_rate [expr $mom_feed_rate * $mode_convert_scale]
               }
            } else {
              # ???
               set mom_feed_rate [expr 10.0*$mom_sys_unit_conversion]
            }

            set mom_feed_rate_number [SET_FEEDRATE_NUMBER $mom_kin_reengage_distance $mom_feed_rate]
            VMOV 3 mom_prev_alt_pos mom_pos
            FEEDRATE_SET
            PB_CMD_linear_move

            VEC3_sub mom_pos save_pos del_pos
            set dist [VEC3_mag del_pos]
            if { $dist <= 0.0 } { set dist $mom_kin_reengage_distance }
            set mom_feed_rate_number [SET_FEEDRATE_NUMBER $dist $mom_feed_rate]
            FEEDRATE_SET

            if { $roterr == 2 } {
               VMOV 5 mom_alt_pos mom_pos
            } else {
               VMOV 5 save_pos mom_pos
            }

           #<01-07-10 wbh> Reset the rotary sign
            RESET_ROTARY_SIGN $mom_pos(3) $mom_out_angle_pos(0) 3
            RESET_ROTARY_SIGN $mom_pos(4) $mom_out_angle_pos(1) 4

            set mom_out_angle_pos(0) [ROTSET $mom_pos(3) $mom_out_angle_pos(0) $mom_kin_4th_axis_direction\
                                             $mom_kin_4th_axis_leader mom_sys_leader(fourth_axis)\
                                             $mom_kin_4th_axis_min_limit $mom_kin_4th_axis_max_limit]
            set mom_out_angle_pos(1) [ROTSET $mom_pos(4) $mom_out_angle_pos(1) $mom_kin_5th_axis_direction\
                                             $mom_kin_5th_axis_leader mom_sys_leader(fifth_axis)\
                                             $mom_kin_5th_axis_min_limit $mom_kin_5th_axis_max_limit]

            MOM_reload_variable -a mom_out_angle_pos
            MOM_reload_variable -a mom_pos
            MOM_reload_variable -a mom_prev_pos
         }

         set mom_feed_rate $save_feedrate
         FEEDRATE_SET
      }
   }
}


#=============================================================
proc ROTATE_VECTOR { plane angle input_vector output_vector } {
#=============================================================
# Called by LOCK_AXIS & UNLOCK_AXIS

  upvar $output_vector v ; upvar $input_vector v1

   switch $plane {
      0 {
         set v(0) $v1(0)
         set v(1) [expr $v1(1)*cos($angle) - $v1(2)*sin($angle)]
         set v(2) [expr $v1(2)*cos($angle) + $v1(1)*sin($angle)]
      }

      1 {
         set v(0) [expr $v1(0)*cos($angle) + $v1(2)*sin($angle)]
         set v(1) $v1(1)
         set v(2) [expr $v1(2)*cos($angle) - $v1(0)*sin($angle)]
      }

      default {
         set v(0) [expr $v1(0)*cos($angle) - $v1(1)*sin($angle)]
         set v(1) [expr $v1(1)*cos($angle) + $v1(0)*sin($angle)]
         set v(2) $v1(2)
      }
   }
}


#=============================================================
proc ROTSET { angle prev_angle dir kin_leader sys_leader min max {tol_flag 0} } {
#=============================================================
#  This command will take an input angle and format for a specific machine.
#  It will also validate that the angle is within the specified limits of
#  machine.
#
#  angle        angle to be output.
#  prev_angle   previous angle output.  It should be mom_out_angle_pos
#  dir          can be either MAGNITUDE_DETERMINES_DIRECTION or
#               SIGN_DETERMINES_DIRECTION
#  kin_leader   leader (usually A, B or C) defined by Post Builder
#  sys_leader   leader that is created by ROTSET.  It could be "C-".
#  min          minimum degrees of travel for current axis
#  max          maximum degrees of travel for current axis
#
#  tol_flag     performance comparison with tolerance
#                 0 : No (default)
#                 1 : Yes
#
#
# - This command is called by the following functions:
#   RETRACT_ROTARY_AXIS, LOCK_AXIS_MOTION, LINEARIZE_LOCK_OUTPUT,
#   MOM_rotate, LINEARIZE_OUTPUT and MILL_TURN.
#
#=============================================================
# Revisions
# 02-25-09 mzg - Added optional argument tol_flag to allow
#                performing comparisions with tolerance
# 03-13-12 gsl - (pb850) LIMIT_ANGLE should be called by using its return value
#              - Allow comparing max/min with tolerance
#=============================================================

   upvar $sys_leader lead

  #
  #  Make sure angle is 0~360 to start with.
  #
   set angle [LIMIT_ANGLE $angle]
   set check_solution 0

   if { ![string compare "MAGNITUDE_DETERMINES_DIRECTION" $dir] } {

   #
   #  If magnitude determines direction and total travel is less than or equal
   #  to 360, we can assume there is at most one valid solution.  Find it and
   #  leave.  Check for the total travel being less than 360 and give a warning
   #  if a valid position cannot be found.
   #
      set travel [expr abs($max - $min)]

      if { $travel <= 360.0 } {

         set check_solution 1

      } else {

         if { $tol_flag == 0 } { ;# Exact comparison
            while { [expr abs([expr $angle - $prev_angle])] > 180.0 } {
               if { [expr $angle - $prev_angle] < -180.0 } {
                  set angle [expr $angle + 360.0]
               } elseif { [expr $angle - $prev_angle] > 180.0 } {
                  set angle [expr $angle - 360.0]
               }
            }
         } else { ;# Tolerant comparison
            while { [EQ_is_gt [expr abs([expr $angle - $prev_angle])] 180.0] } {
               if { [EQ_is_lt [expr $angle - $prev_angle] -180.0] } {
                  set angle [expr $angle + 360.0]
               } elseif { [EQ_is_gt [expr $angle - $prev_angle] 180.0] } {
                  set angle [expr $angle - 360.0]
               }
            }
         }
      }

      #<03-13-12 gsl> Fit angle within limits
      if { $tol_flag == 1 } { ;# Tolerant comparison
         while { [EQ_is_lt $angle $min] } { set angle [expr $angle + 360.0] }
         while { [EQ_is_gt $angle $max] } { set angle [expr $angle - 360.0] }
      } else { ;# Legacy direct comparison
         while { $angle < $min } { set angle [expr $angle + 360.0] }
         while { $angle > $max } { set angle [expr $angle - 360.0] }
      }

   } elseif { ![string compare "SIGN_DETERMINES_DIRECTION" $dir] } {

   #
   #  Sign determines direction.  Determine whether the shortest distance is
   #  clockwise or counterclockwise.  If counterclockwise append a "-" sign
   #  to the address leader.
   #
      set check_solution 1

      #<09-15-09 wbh> If angle is negative, we add 360 to it instead of getting the absolute value of it.
      if { $angle < 0 } {
         set angle [expr $angle + 360]
      }

      set minus_flag 0
     # set angle [expr abs($angle)]  ;# This line was not in ROTSET of xzc post.

      set del [expr $angle - $prev_angle]
      if { $tol_flag == 0 } { ;# Exact comparison
         if { ($del < 0.0 && $del > -180.0) || $del > 180.0 } {
           # set lead "$kin_leader-"
            set minus_flag 1
         } else {
            set lead $kin_leader
         }
      } else { ;# Tolerant comparison
         if { ([EQ_is_lt $del 0.0] && [EQ_is_gt $del -180.0]) || [EQ_is_gt $del 180.0] } {
           # set lead "$kin_leader-"
            set minus_flag 1
         } else {
            set lead $kin_leader
         }
      }

      #<04-27-11 wbh> 1819104 Check the rotary axis is 4th axis or 5th axis
      global mom_kin_4th_axis_leader mom_kin_5th_axis_leader
      global mom_rotary_direction_4th mom_rotary_direction_5th
      global mom_prev_rotary_dir_4th mom_prev_rotary_dir_5th

      set is_4th 1
      if { [info exists mom_kin_5th_axis_leader] && [string match "$mom_kin_5th_axis_leader" "$kin_leader"] } {
         set is_4th 0
      }

      #<09-15-09 wbh>
      if { $minus_flag && [EQ_is_gt $angle 0.0] } {
         set lead "$kin_leader-"

         #<04-27-11 wbh> Since the leader should add a minus, the rotary direction need be reset
         if { $is_4th } {
            set mom_rotary_direction_4th -1
         } else {
            set mom_rotary_direction_5th -1
         }
      }

      #<04-27-11 wbh> If the delta angle is 0 or 180, there has no need to change the rotary direction,
      #               we should reset the current direction with the previous direction
      if { [EQ_is_zero $del] || [EQ_is_equal $del 180.0] || [EQ_is_equal $del -180.0] } {
         if { $is_4th } {
            if { [info exists mom_prev_rotary_dir_4th] } {
               set mom_rotary_direction_4th $mom_prev_rotary_dir_4th
            }
         } else {
            if { [info exists mom_prev_rotary_dir_5th] } {
               set mom_rotary_direction_5th $mom_prev_rotary_dir_5th
            }
         }
      } else {
         # Set the previous direction
         if { $is_4th } {
            set mom_prev_rotary_dir_4th $mom_rotary_direction_4th
         } else {
            set mom_prev_rotary_dir_5th $mom_rotary_direction_5th
         }
      }
   }

   #<03-13-12 gsl> Check solution
   #
   #  There are no alternate solutions.
   #  If the position is out of limits, give a warning and leave.
   #
   if { $check_solution } {
      if { $tol_flag == 1 } {
         if { [EQ_is_gt $angle $max] || [EQ_is_lt $angle $min] } {
            CATCH_WARNING "$kin_leader-axis is under minimum or over maximum. Assumed default."
         }
      } else {
         if { ($angle > $max) || ($angle < $min) } {
            CATCH_WARNING "$kin_leader-axis is under minimum or over maximum. Assumed default."
         }
      }
   }

return $angle
}


#=============================================================
proc SET_FEEDRATE_NUMBER { dist feed } {
#=============================================================
# called by ROTARY_AXIS_RETRACT

#<03-13-08 gsl> FRN factor should not be used here! Leave it to PB_CMD_FEEDRATE_NUMBER
# global mom_sys_frn_factor

  global mom_kin_max_frn

  if { [EQ_is_zero $dist] } {
return $mom_kin_max_frn
  } else {
    set f [expr $feed / $dist ]
    if { [EQ_is_lt $f $mom_kin_max_frn] } {
return $f
    } else {
return $mom_kin_max_frn
    }
  }
}


#=============================================================
proc SET_LOCK { axis plane value } {
#=============================================================
# called by MOM_lock_axis

  upvar $axis a ; upvar $plane p ; upvar $value v

  global mom_kin_machine_type mom_lock_axis mom_lock_axis_plane mom_lock_axis_value
  global mom_warning_info

   set machine_type [string tolower $mom_kin_machine_type]
   switch $machine_type {
      4_axis_head       -
      4_axis_table      -
      3_axis_mill_turn  -
      mill_turn         { set mtype 4 }
      5_axis_dual_table -
      5_axis_dual_head  -
      5_axis_head_table { set mtype 5 }
      default {
         set mom_warning_info "Set lock only vaild for 4 and 5 axis machines"
return "error"
      }
   }

   # Check the locked rotary axis.
   # If the rotary axis is the locked axis, this axis must be the 4th axis for 4-axis machine,
   # or the 5th axis for 5-axis machine.
   if { ![CHECK_LOCK_ROTARY_AXIS $mom_lock_axis $mtype] } {
      set mom_warning_info "Specified rotary axis is invalid as the lock axis"
      return "error"
   }

   set p -1

   switch $mom_lock_axis {
      OFF {
         global mom_sys_lock_arc_save
         global mom_kin_arc_output_mode
         if { [info exists mom_sys_lock_arc_save] } {
             set mom_kin_arc_output_mode $mom_sys_lock_arc_save
             unset mom_sys_lock_arc_save
             MOM_reload_kinematics
         }
         return "OFF"
      }
      XAXIS {
         set a 0
         switch $mom_lock_axis_plane {
            XYPLAN {
               set v [LOCK_AXIS_SUB $a]
               set p 2
            }
            YZPLAN {
               set mom_warning_info "Invalid plane for lock axis"
               return "error"
            }
            ZXPLAN {
               set v [LOCK_AXIS_SUB $a]
               set p 1
            }
            NONE {
               if { $mtype == 5 } {
                  set mom_warning_info "Must specify lock axis plane for 5 axis machine"
                  return "error"
               } else {
                  set v [LOCK_AXIS_SUB $a]
               }
            }
         }
      }
      YAXIS {
         set a 1
         switch $mom_lock_axis_plane {
            XYPLAN {
               set v [LOCK_AXIS_SUB $a]
               set p 2
            }
            YZPLAN {
               set v [LOCK_AXIS_SUB $a]
               set p 0
            }
            ZXPLAN {
               set mom_warning_info "Invalid plane for lock axis"
               return "error"
            }
            NONE {
               if { $mtype == 5 } {
                  set mom_warning_info "Must specify lock axis plane for 5 axis machine"
                  return "error"
               } else {
                  set v [LOCK_AXIS_SUB $a]
               }
            }
         }
      }
      ZAXIS {
         set a 2
         switch $mom_lock_axis_plane {
            YZPLAN {
               set v [LOCK_AXIS_SUB $a]
               set p 0
            }
            ZXPLAN {
               set v [LOCK_AXIS_SUB $a]
               set p 1
            }
            XYPLAN {
               set mom_warning_info "Invalid plane for lock axis"
               return "error"
            }
            NONE {
               if { $mtype == 5 } {
                  set mom_warning_info "Must specify lock axis plane for 5 axis machine"
                  return "error"
               } else {
                  set v [LOCK_AXIS_SUB $a]
               }
            }
         }
      }
      FOURTH {
         set a 3
         set v [LOCK_AXIS_SUB $a]
      }
      FIFTH {
         set a 4
         set v [LOCK_AXIS_SUB $a]
      }
      AAXIS {
         set a [AXIS_SET $mom_lock_axis]
         set v [LOCK_AXIS_SUB $a]
      }
      BAXIS {
         set a [AXIS_SET $mom_lock_axis]
         set v [LOCK_AXIS_SUB $a]
      }
      CAXIS {
         set a [AXIS_SET $mom_lock_axis]
         set v [LOCK_AXIS_SUB $a]
      }
   }


   global mom_sys_lock_arc_save
   global mom_kin_arc_output_mode

   if { ![info exists mom_sys_lock_arc_save] } {
      set mom_sys_lock_arc_save $mom_kin_arc_output_mode
   }
   set mom_kin_arc_output_mode "LINEAR"

   MOM_reload_kinematics

return "ON"
}


#=============================================================
proc SOLVE_QUADRATIC { coeff rcomp icomp status degree } {
#=============================================================
# called by CALC_SPHERICAL_RETRACT_POINT

   upvar $coeff c ; upvar $rcomp rc ; upvar $icomp ic
   upvar $status st ; upvar $degree deg

   set st 1
   set deg 0
   set rc(0) 0.0 ; set rc(1) 0.0
   set ic(0) 0.0 ; set ic(1) 0.0
   set mag [VEC3_mag c]
   if { [EQ_is_zero $mag] } { return 0 }
   set acoeff [expr $c(2)/$mag]
   set bcoeff [expr $c(1)/$mag]
   set ccoeff [expr $c(0)/$mag]
   if { ![EQ_is_zero $acoeff] } {
      set deg 2
      set denom [expr $acoeff*2.]
      set dscrm [expr $bcoeff*$bcoeff - $acoeff*$ccoeff*4.0]
      if { [EQ_is_zero $dscrm] } {
         set dsqrt1 0.0
      } else {
         set dsqrt1 [expr sqrt(abs($dscrm))]
      }
      if { [EQ_is_ge $dscrm 0.0] } {
         set rc(0) [expr (-$bcoeff + $dsqrt1)/$denom]
         set rc(1) [expr (-$bcoeff - $dsqrt1)/$denom]
         set st 3
         return 2
      } else {
         set rc(0) [expr -$bcoeff/$denom]
         set rc(1) $rc(0)
         set ic(0) [expr $dsqrt1/$denom]
         set ic(1) $ic(0)
         set st 2
         return 0
      }
   } elseif { ![EQ_is_zero $bcoeff] } {
      set st 3
      set deg 1
      set rc(0) [expr -$ccoeff/$bcoeff]
      return 1
   } elseif { [EQ_is_zero $ccoeff] } {
      return 0
   } else {
      return 0
   }
}


#=============================================================
proc STR_MATCH { VAR str {out_warn 0} } {
#=============================================================
# This command will match a variable with a given string.
#
# - Users can set the optional flag "out_warn" to "1" to produce
#   warning message when the variable is not defined in the scope
#   of the caller of this function.
#
   upvar $VAR var

   if { [info exists var] && [string match "$var" "$str"] } {
return 1
   } else {
      if { $out_warn } {
         CATCH_WARNING "Variable $VAR is not defined in \"[info level -1]\"!"
      }
return 0
   }
}


#=============================================================
proc TRACE { {up_level 0} } {
#=============================================================
# up_level to be a negative integer
#
   set start_idx 1

   set str ""
   set level [expr [info level] - int(abs($up_level))]
   for { set i $start_idx } { $i <= $level } { incr i } {
      if { $i < $level } {
         set str "${str}[lindex [info level $i] 0]\n"
      } else {
         set str "${str}[lindex [info level $i] 0]"
      }
   }

return $str
}


#=============================================================
proc UNLOCK_AXIS { locked_point unlocked_point } {
#=============================================================
# called by LINEARIZE_LOCK_MOTION
#
# (pb903)
# 04-16-14 gsl - Account for offsets resulted from right-angled head attachment

   upvar $locked_point in_pos ; upvar $unlocked_point out_pos

   global mom_sys_lock_plane
   global mom_sys_linear_axis_index_1
   global mom_sys_linear_axis_index_2
   global mom_sys_rotary_axis_index
   global mom_kin_4th_axis_center_offset
   global mom_kin_5th_axis_center_offset
   global DEG2RAD

  #<04-16-2014 gsl> Add offsets of angled-head attachment to input point
   VMOV 5 in_pos ip
   ACCOUNT_HEAD_OFFSETS ip 1

   if { [info exists mom_kin_4th_axis_center] } {
       VEC3_add ip mom_kin_4th_axis_center_offset temp
   } else {
       set temp(0) $ip(0)
       set temp(1) $ip(1)
       set temp(2) $ip(2)
   }
   if { [info exists mom_kin_5th_axis_center_offset] } {
      VEC3_add temp mom_kin_5th_axis_center_offset temp
   }

   set op(3) $ip(3)
   set op(4) $ip(4)

   set ang [expr $op($mom_sys_rotary_axis_index)*$DEG2RAD]
   ROTATE_VECTOR $mom_sys_lock_plane $ang temp op

   set op($mom_sys_rotary_axis_index) 0.0

   if { [info exists mom_kin_4th_axis_center_offset] } {
      VEC3_sub op mom_kin_4th_axis_center_offset op
   }
   if { [info exists mom_kin_5th_axis_center_offset] } {
      VEC3_sub op mom_kin_5th_axis_center_offset op
   }

  #<04-16-2014 gsl> Remove offsets of angled-head attachment from output point
   ACCOUNT_HEAD_OFFSETS op 0
   VMOV 5 op out_pos
}


#=============================================================
proc UNSET_VARS { args } {
#=============================================================
# Inputs: List of variable names
#

   if { [llength $args] == 0 } {
return
   }

   foreach VAR $args {
      upvar $VAR var

      global tcl_version

      if { [array exists var] } {
         if { [expr $tcl_version < 8.4] } {
            foreach a [array names var] {
               if { [info exists var($a)] } {
                  unset var($a)
               }
            }
            unset var
         } else {
            array unset var
         }
      }

      if { [info exists var] } {
         unset var
      }
   }
}


#=============================================================
proc VALIDATE_MOTION {  } {
#=============================================================
# To be called by PB_CMD_kin_before_motion

   if [CMD_EXIST PB_CMD__validate_motion] {
return [PB_CMD__validate_motion]
   } else {
      # Assume OK, when no validation is done.
return 1
   }
}


#=============================================================
proc VMOV { n p1 p2 } {
#=============================================================
  upvar $p1 v1 ; upvar $p2 v2

   for { set i 0 } { $i < $n } { incr i } {
      set v2($i) $v1($i)
   }
}


#=============================================================
proc WORKPLANE_SET {  } {
#=============================================================
   global mom_cycle_spindle_axis
   global mom_sys_spindle_axis
   global traverse_axis1 traverse_axis2

   if { ![info exists mom_sys_spindle_axis] } {
      set mom_sys_spindle_axis(0) 0.0
      set mom_sys_spindle_axis(1) 0.0
      set mom_sys_spindle_axis(2) 1.0
   }

   if { ![info exists mom_cycle_spindle_axis] } {
      set x $mom_sys_spindle_axis(0)
      set y $mom_sys_spindle_axis(1)
      set z $mom_sys_spindle_axis(2)

      if { [EQ_is_zero $y] && [EQ_is_zero $z] } {
         set mom_cycle_spindle_axis 0
      } elseif { [EQ_is_zero $x] && [EQ_is_zero $z] } {
         set mom_cycle_spindle_axis 1
      } else {
         set mom_cycle_spindle_axis 2
      }
   }

   if { $mom_cycle_spindle_axis == 2 } {
      set traverse_axis1 0 ; set traverse_axis2 1
   } elseif { $mom_cycle_spindle_axis == 0 } {
      set traverse_axis1 1 ; set traverse_axis2 2
   } elseif { $mom_cycle_spindle_axis == 1 } {
      set traverse_axis1 0 ; set traverse_axis2 2
   }
}


#=============================================================
proc PB_load_alternate_unit_settings { } {
#=============================================================
   global mom_output_unit mom_kin_output_unit

  # Skip this function when output unit agrees with post unit.
   if { ![info exists mom_output_unit] } {
      set mom_output_unit $mom_kin_output_unit
return
   } elseif { ![string compare $mom_output_unit $mom_kin_output_unit] } {
return
   }


   global mom_event_handler_file_name

  # Set unit conversion factor
   if { ![string compare $mom_output_unit "MM"] } {
      set factor 25.4
   } else {
      set factor [expr 1/25.4]
   }

  # Define unit dependent variables list
   set unit_depen_var_list [list mom_kin_x_axis_limit mom_kin_y_axis_limit mom_kin_z_axis_limit \
                                 mom_kin_pivot_gauge_offset mom_kin_ind_to_dependent_head_x \
                                 mom_kin_ind_to_dependent_head_z]

   set unit_depen_arr_list [list mom_kin_4th_axis_center_offset \
                                 mom_kin_5th_axis_center_offset \
                                 mom_kin_machine_zero_offset \
                                 mom_kin_4th_axis_point \
                                 mom_kin_5th_axis_point \
                                 mom_sys_home_pos]

  # Load unit dependent variables
   foreach var $unit_depen_var_list {
      if { ![info exists $var] } {
         global $var
      }
      if { [info exists $var] } {
         set $var [expr [set $var] * $factor]
         MOM_reload_variable $var
      }
   }

   foreach var $unit_depen_arr_list {
      if { ![info exists $var] } {
         global $var
      }
      foreach item [array names $var] {
         if { [info exists ${var}($item)] } {
            set ${var}($item) [expr [set ${var}($item)] * $factor]
         }
      }

      MOM_reload_variable -a $var
   }


  # Source alternate unit post fragment
   uplevel #0 {
      global mom_sys_alt_unit_post_name
      set alter_unit_post_name \
          "[file join [file dirname $mom_event_handler_file_name] [file rootname $mom_sys_alt_unit_post_name]].tcl"

      if { [file exists $alter_unit_post_name] } {
         source "$alter_unit_post_name"
      }
      unset alter_unit_post_name
   }

   if { [llength [info commands PB_load_address_redefinition]] > 0 } {
      PB_load_address_redefinition
   }

   MOM_reload_kinematics
}


if [info exists mom_sys_start_of_program_flag] {
   if [llength [info commands PB_CMD_kin_start_of_program] ] {
      PB_CMD_kin_start_of_program
   }
} else {
   set mom_sys_head_change_init_program 1
   set mom_sys_start_of_program_flag 1
}




#=============================================================
proc PB_CMD_Call_PB_CMD_init_dll { } {
#=============================================================
PB_CMD_init_dll
}


#=============================================================
proc PB_CMD_init_dll { } {
#=============================================================
global mom_event_handler_file_name external_lib_cs i path_dll path_txt

set external_lib_cs $mom_event_handler_file_name

set i [string last "\\" $external_lib_cs]
set path_dll "[string range $external_lib_cs 0 $i]encrypt_tcl.dll"
set path_txt "[string range $external_lib_cs 0 $i]encrypt_tcl_86F64956.txt"
MOM_run_user_function $path_dll "CS_init_Eval"
set ret [CS_Eval $path_txt]
}

