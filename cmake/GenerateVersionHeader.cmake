# SPDX-FileCopyrightText: 2026 Kwi contributors
# SPDX-License-Identifier: BSD-2-Clause

set(KWI_DISPLAY_VERSION "${BASE_VERSION}")

if(LOCAL_SUFFIX)
    set(_git_hash "")
    set(_git_dirty "")

    find_program(_git_executable git)
    if(_git_executable)
        execute_process(
            COMMAND "${_git_executable}" -C "${SOURCE_DIR}" rev-parse --short=7 HEAD
            RESULT_VARIABLE _git_hash_result
            OUTPUT_VARIABLE _git_hash_out
            ERROR_QUIET
            OUTPUT_STRIP_TRAILING_WHITESPACE
        )
        if(_git_hash_result EQUAL 0 AND _git_hash_out)
            set(_git_hash "${_git_hash_out}")

            execute_process(
                COMMAND "${_git_executable}" -C "${SOURCE_DIR}" status --porcelain --untracked-files=no
                RESULT_VARIABLE _git_status_result
                OUTPUT_VARIABLE _git_status_out
                ERROR_QUIET
                OUTPUT_STRIP_TRAILING_WHITESPACE
            )
            if(_git_status_result EQUAL 0 AND _git_status_out)
                set(_git_dirty "-dirty")
            endif()
        endif()
    endif()

    if(_git_hash)
        set(KWI_DISPLAY_VERSION "${BASE_VERSION}-${LOCAL_SUFFIX}-${_git_hash}${_git_dirty}")
    else()
        set(KWI_DISPLAY_VERSION "${BASE_VERSION}-${LOCAL_SUFFIX}")
    endif()
endif()

configure_file("${TEMPLATE_FILE}" "${OUTPUT_FILE}" @ONLY)
