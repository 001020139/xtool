import ArgumentParser
import Subprocess

struct DevARMv7BuildCommand: AsyncParsableCommand {
    static let configuration = CommandConfiguration(
        commandName: "build-armv7",
        abstract: "Build the current CMake project's iOS 5 ARMv7 objects"
    )

    @Option(help: "CMake configure and build preset.")
    var preset = "ios-armv7"

    func run() async throws {
        try await invokeCMake(["--preset", preset])
        try await invokeCMake(["--build", "--preset", preset])
    }

    private func invokeCMake(_ arguments: [String]) async throws {
        let result = try await Subprocess.run(
            .name("cmake"),
            arguments: Arguments(arguments),
            input: .currentStandardInput,
            output: .currentStandardOutput,
            error: .currentStandardError,
        )
        switch result.terminationStatus {
        case .exited(0): return
        case .exited(let status): throw ExitCode(status)
        case .signaled(let signal): throw ExitCode(128 + signal)
        }
    }
}
