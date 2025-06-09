using Documenter

makedocs(;
    format = Documenter.HTML(
        prettyurls = get(ENV, "CI", nothing) == "true",
    ),
    sitename = "シミュレーションのための情報リテラシー",
    pages=[
        "Home" => "index.md",
        "1" => ["1/julia_install.md",
                "1/julia_repl.md",
                "1/oneline_simulation.md",
                "1/howtosearch.md",
                "1/exercise.md"],
        "2" => ["2/array.md",
                "2/broadcast.md",
                "2/package.md",
                "2/plot.md"],
        "3" => ["3/vscode.md",
                "3/utils.md",
                "3/func_if_loop.md"],
        "4" => ["4/time_discritization.md",
                "4/freefall.md"],
        "5" => ["5/bisection_method.md",
                "5/holeinone.md"],
        "6" => ["6/finite_difference.md",
                "6/bvp.md",
                "6/seepage.md"],
    ],
    doctest = true, # :fix
    warnonly = [:missing_docs],
)

deploydocs(
    repo = "github.com/KeitaNakamura/IntroductionToNumericalSimulation.jl.git",
    devbranch = "main",
)
