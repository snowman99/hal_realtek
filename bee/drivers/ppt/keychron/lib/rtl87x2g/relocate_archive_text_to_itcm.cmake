if(NOT DEFINED INPUT_ARCHIVE OR NOT DEFINED WORK_DIR)
  message(FATAL_ERROR "INPUT_ARCHIVE and WORK_DIR are required")
endif()

if(NOT DEFINED AR OR "${AR}" STREQUAL "")
  message(FATAL_ERROR "AR is required")
endif()

file(REMOVE_RECURSE "${WORK_DIR}")
file(MAKE_DIRECTORY "${WORK_DIR}")

execute_process(
  COMMAND "${AR}" x "${INPUT_ARCHIVE}"
  WORKING_DIRECTORY "${WORK_DIR}"
  RESULT_VARIABLE ar_extract_result
)
if(NOT ar_extract_result EQUAL 0)
  message(FATAL_ERROR "Failed to extract ${INPUT_ARCHIVE}")
endif()

file(GLOB extracted_objects "${WORK_DIR}/*.o" "${WORK_DIR}/*.obj")
foreach(object_file IN LISTS extracted_objects)
  get_filename_component(object_name "${object_file}" NAME)
  string(REGEX REPLACE "\\.(o|obj)$" "" source_name "${object_name}")
  file(WRITE "${WORK_DIR}/${source_name}" "")
endforeach()

if(NOT extracted_objects)
  message(FATAL_ERROR "No object files extracted from ${INPUT_ARCHIVE}")
endif()