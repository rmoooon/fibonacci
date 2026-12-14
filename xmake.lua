-- Project: generating functions and empirical analysis of recurrences.
-- Compiler: Clang (C++23, modules). Document: Typst.

set_project("tif-generating-functions")
set_version("1.0.0")
set_languages("c++23")
set_defaultmode("release")

add_rules("mode.debug", "mode.release")

target("tif_recurrences")
    set_kind("binary")
    set_toolchains("clang")
    add_files("src/recurrences.cppm", "src/main.cpp")
    add_rules("c++.build.modules")
    set_policy("build.c++.modules", true)
    set_policy("build.c++.modules.std", true)

    -- libstdc++ 16 + Clang 23: the std module cannot export glibc fortified
    -- symbols. The benchmark uses steady_clock, so it does not need FORTIFY.
    add_cxflags("-U_FORTIFY_SOURCE", "-D_FORTIFY_SOURCE=0")

    add_cxflags("-Wall", "-Wextra", "-Wpedantic")
    add_cxflags("-fno-omit-frame-pointer")

    -- Run from the project root so the data paths are stable.
    set_rundir("$(projectdir)")

-- xmake bench: build and run the benchmark, writing data/results.csv.
task("bench")
    set_category("project")
    set_menu {
        usage = "xmake bench",
        description = "Build and run the recurrence benchmark.",
    }
    on_run(function ()
        os.exec("xmake b -y tif_recurrences")
        os.exec("xmake r -y tif_recurrences")
    end)

-- xmake plots: generate the SVG figures with uv + matplotlib.
task("plots")
    set_category("project")
    set_menu {
        usage = "xmake plots",
        description = "Generate the SVG figures with uv and matplotlib.",
    }
    on_run(function ()
        os.exec("uv run scripts/plot_times.py")
    end)

-- xmake doc: benchmark + figures + report + slides.
task("doc")
    set_category("project")
    set_menu {
        usage = "xmake doc",
        description = "Run the benchmark, generate the figures, and compile the report, slides, and guide.",
    }
    on_run(function ()
        os.exec("xmake b -y tif_recurrences")
        os.exec("xmake r -y tif_recurrences")
        os.exec("uv run scripts/plot_times.py")
        os.exec("typst compile --root . doc/main.typ build/TIF-Grupo1.pdf")
        os.cp("build/TIF-Grupo1.pdf", "TIF-Grupo1.pdf")
        os.exec("typst compile --root . --font-path slides/fonts slides/main.typ build/TIF-Grupo1-Slides.pdf")
        os.cp("build/TIF-Grupo1-Slides.pdf", "TIF-Grupo1-Slides.pdf")
        os.exec("typst compile --root . doc/guia.typ build/TIF-Grupo1-Guia-Exposicion.pdf")
        os.cp("build/TIF-Grupo1-Guia-Exposicion.pdf", "TIF-Grupo1-Guia-Exposicion.pdf")
    end)

-- xmake slides: compile the Touying Beamer-style deck.
task("slides")
    set_category("project")
    set_menu {
        usage = "xmake slides",
        description = "Compile the Touying slide deck.",
    }
    on_run(function ()
        os.exec("typst compile --root . --font-path slides/fonts slides/main.typ build/TIF-Grupo1-Slides.pdf")
        os.cp("build/TIF-Grupo1-Slides.pdf", "TIF-Grupo1-Slides.pdf")
    end)

-- xmake guide: compile the presenter guide.
task("guide")
    set_category("project")
    set_menu {
        usage = "xmake guide",
        description = "Compile the detailed presenter guide.",
    }
    on_run(function ()
        os.exec("typst compile --root . doc/guia.typ build/TIF-Grupo1-Guia-Exposicion.pdf")
        os.cp("build/TIF-Grupo1-Guia-Exposicion.pdf", "TIF-Grupo1-Guia-Exposicion.pdf")
    end)

-- xmake clangd: compilation database for clangd/LSP.
task("clangd")
    set_category("project")
    set_menu {
        usage = "xmake clangd",
        description = "Generate compile_commands.json for clangd.",
    }
    on_run(function ()
        os.exec("xmake project -k compile_commands --lsp=clangd")
    end)

-- xmake format: apply clang-format to the sources.
task("format")
    set_category("project")
    set_menu {
        usage = "xmake format",
        description = "Format the C++ sources with clang-format.",
    }
    on_run(function ()
        os.exec("clang-format -i src/recurrences.cppm src/main.cpp")
    end)
