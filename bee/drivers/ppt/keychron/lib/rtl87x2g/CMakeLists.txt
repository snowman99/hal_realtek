# Copyright (c) 2024 Realtek Semiconductor Corp.
# SPDX-License-Identifier: Apache-2.0


if(CONFIG_REALTEK_USING_PPT_SYNC_MASTER_KC_KM)
  set(PPT_SYNC_MASTER_KC_KM_WORK_DIR
      ${CMAKE_CURRENT_BINARY_DIR}/ppt_sync_master_kc_km_itcm_objects)
    set(PPT_SYNC_MASTER_KC_KM_RELOCATE_FILES
      ${PPT_SYNC_MASTER_KC_KM_WORK_DIR}/ppt_sync_master.c
      ${PPT_SYNC_MASTER_KC_KM_WORK_DIR}/ppt_sync_pendcall.c
      ${PPT_SYNC_MASTER_KC_KM_WORK_DIR}/ppt_sync.c
      ${PPT_SYNC_MASTER_KC_KM_WORK_DIR}/platform_list.c
      ${PPT_SYNC_MASTER_KC_KM_WORK_DIR}/ppt_driver.c
      ${PPT_SYNC_MASTER_KC_KM_WORK_DIR}/ppt_simple.c
      ${PPT_SYNC_MASTER_KC_KM_WORK_DIR}/whiten_crc.c)
  set(PPT_SYNC_MASTER_KC_KM_OBJECTS
      ${PPT_SYNC_MASTER_KC_KM_WORK_DIR}/ppt_sync_master.c.obj
      ${PPT_SYNC_MASTER_KC_KM_WORK_DIR}/ppt_sync_pendcall.c.obj
      ${PPT_SYNC_MASTER_KC_KM_WORK_DIR}/ppt_sync.c.obj
      ${PPT_SYNC_MASTER_KC_KM_WORK_DIR}/platform_list.c.obj
      ${PPT_SYNC_MASTER_KC_KM_WORK_DIR}/ppt_driver.c.obj
      ${PPT_SYNC_MASTER_KC_KM_WORK_DIR}/ppt_simple.c.obj
      ${PPT_SYNC_MASTER_KC_KM_WORK_DIR}/whiten_crc.c.obj)

  add_custom_command(
    OUTPUT ${PPT_SYNC_MASTER_KC_KM_OBJECTS}
    COMMAND ${CMAKE_COMMAND}
      -DINPUT_ARCHIVE=${CMAKE_CURRENT_SOURCE_DIR}/libppt_sync_master_kc_km.a
      -DWORK_DIR=${PPT_SYNC_MASTER_KC_KM_WORK_DIR}
      -DOBJCOPY=${CMAKE_OBJCOPY}
      -DOBJDUMP=${CMAKE_OBJDUMP}
      -DAR=${CMAKE_AR}
      -P ${CMAKE_CURRENT_LIST_DIR}/relocate_archive_text_to_itcm.cmake
    DEPENDS
      ${CMAKE_CURRENT_SOURCE_DIR}/libppt_sync_master_kc_km.a
      ${CMAKE_CURRENT_LIST_DIR}/relocate_archive_text_to_itcm.cmake
    VERBATIM
  )

  add_custom_target(ppt_sync_master_kc_km_itcm_archive
    DEPENDS ${PPT_SYNC_MASTER_KC_KM_OBJECTS})
  add_dependencies(app ppt_sync_master_kc_km_itcm_archive)
  zephyr_code_relocate(FILES ${PPT_SYNC_MASTER_KC_KM_RELOCATE_FILES} LOCATION ITCM)
  zephyr_link_libraries(${PPT_SYNC_MASTER_KC_KM_OBJECTS})
endif()

