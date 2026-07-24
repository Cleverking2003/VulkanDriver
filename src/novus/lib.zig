const std = @import("std");
const vk = @import("vulkan");
pub const base = @import("base");

pub const c = @import("novus_c");
pub const config = base.config;

pub const NovusInstance = @import("NovusInstance.zig");
pub const NovusDevice = @import("NovusDevice.zig");
pub const NovusPhysicalDevice = @import("NovusPhysicalDevice.zig");
pub const NovusQueue = @import("NovusQueue.zig");

pub const NovusBinarySemaphore = @import("NovusBinarySemaphore.zig");
pub const NovusBuffer = @import("NovusBuffer.zig");
pub const NovusBufferView = @import("NovusBufferView.zig");
pub const NovusCommandBuffer = @import("NovusCommandBuffer.zig");
pub const NovusCommandPool = @import("NovusCommandPool.zig");
pub const NovusDescriptorPool = @import("NovusDescriptorPool.zig");
pub const NovusDescriptorSet = @import("NovusDescriptorSet.zig");
pub const NovusDescriptorSetLayout = @import("NovusDescriptorSetLayout.zig");
pub const NovusDeviceMemory = @import("NovusDeviceMemory.zig");
pub const NovusEvent = @import("NovusEvent.zig");
pub const NovusFence = @import("NovusFence.zig");
pub const NovusFramebuffer = @import("NovusFramebuffer.zig");
pub const NovusImage = @import("NovusImage.zig");
pub const NovusImageView = @import("NovusImageView.zig");
pub const NovusPipeline = @import("NovusPipeline.zig");
pub const NovusPipelineCache = @import("NovusPipelineCache.zig");
pub const NovusPipelineLayout = @import("NovusPipelineLayout.zig");
pub const NovusQueryPool = @import("NovusQueryPool.zig");
pub const NovusRenderPass = @import("NovusRenderPass.zig");
pub const NovusSampler = @import("NovusSampler.zig");
pub const NovusShaderModule = @import("NovusShaderModule.zig");

pub const Instance = NovusInstance;

pub const driver_name = "Novus";

pub const physical_device_default_name = "Unknown Nvidia device";

pub const nvidia_pci_vendor_id = 0x10de;

pub const vulkan_version = vk.makeApiVersion(
    0,
    config.novus_vulkan_version.major,
    config.novus_vulkan_version.minor,
    config.novus_vulkan_version.patch,
);

/// GEM buffer objects are page based
pub const image_memory_alignment = std.heap.page_size_max;

pub const KmdType = enum {
    invalid,
    nvidia_drm,
};

pub const std_options = base.std_options;

comptime {
    _ = base;
}

test {
    std.testing.refAllDecls(NovusBinarySemaphore);
    std.testing.refAllDecls(NovusBuffer);
    std.testing.refAllDecls(NovusBufferView);
    std.testing.refAllDecls(NovusCommandBuffer);
    std.testing.refAllDecls(NovusCommandPool);
    std.testing.refAllDecls(NovusDescriptorPool);
    std.testing.refAllDecls(NovusDescriptorSet);
    std.testing.refAllDecls(NovusDescriptorSetLayout);
    std.testing.refAllDecls(NovusDevice);
    std.testing.refAllDecls(NovusDeviceMemory);
    std.testing.refAllDecls(NovusEvent);
    std.testing.refAllDecls(NovusFence);
    std.testing.refAllDecls(NovusFramebuffer);
    std.testing.refAllDecls(NovusImage);
    std.testing.refAllDecls(NovusImageView);
    std.testing.refAllDecls(NovusInstance);
    std.testing.refAllDecls(NovusPhysicalDevice);
    std.testing.refAllDecls(NovusPipeline);
    std.testing.refAllDecls(NovusPipelineCache);
    std.testing.refAllDecls(NovusPipelineLayout);
    std.testing.refAllDecls(NovusQueryPool);
    std.testing.refAllDecls(NovusQueue);
    std.testing.refAllDecls(NovusRenderPass);
    std.testing.refAllDecls(NovusSampler);
    std.testing.refAllDecls(NovusShaderModule);
    std.testing.refAllDecls(base);
}
