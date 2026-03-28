const std = @import("std");

const c = @cImport({
    @cInclude("GLFW/glfw3.h");
});

const AppError = error{
    GlfwInitError,
    GlfwWindowCreationError,
};

pub const App = struct {
    window: *c.GLFWwindow,
    allocator: std.mem.Allocator,

    pub fn init() !App {
        if (c.glfwInit() == 0) {
            return AppError.GlfwInitError;
        }

        const window = c.glfwCreateWindow(600, 600, "zdraw", null, null) orelse return AppError.GlfwWindowCreationError;
        c.glfwMakeContextCurrent(window);
        c.glfwSwapInterval(1);
        const allocator = std.heap.c_allocator;

        return .{
            .window = window,
            .allocator = allocator,
        };
    }

    pub fn run(self: *App) void {
        while (c.glfwWindowShouldClose(self.window) == 0) {
            c.glfwPollEvents();
            c.glfwSwapBuffers(self.window);
        }
    }
};
