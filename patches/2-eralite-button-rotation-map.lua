-- On the Era Lite (PB710), InkView does not translate the page-turn buttons
-- when the device is rotated (its firmware differs from the original Era in
-- this respect; even an explicit iv_update_orientation sync has no effect on
-- buttons). Upstream nevertheless copies the Era's device definition with
-- inkview_translates_buttons = true, which disables KOReader's own button
-- rotation map — so the buttons never swap on a 180° flip.
-- Restore KOReader's standard rotation map so the buttons follow the screen
-- rotation, which works fine on this device.
-- c.f. https://github.com/koreader/koreader/issues/10123 (Era behavior)
local Device = require("device")
if not (Device:isPocketBook() and Device.model == "PB710") then return end

local framebuffer = require("ffi/framebuffer")
-- Same table as Input:init() builds when inkview_translates_buttons is unset
-- (frontend/device/input.lua)
Device.input.rotation_map = {
    [framebuffer.DEVICE_ROTATED_UPRIGHT]           = {},
    [framebuffer.DEVICE_ROTATED_CLOCKWISE]         = { Up = "Right", Right = "Down", Down = "Left",  Left = "Up",    LPgBack = "LPgFwd",  LPgFwd  = "LPgBack", RPgBack = "RPgFwd",  RPgFwd  = "RPgBack" },
    [framebuffer.DEVICE_ROTATED_UPSIDE_DOWN]       = { Up = "Down",  Right = "Left", Down = "Up",    Left = "Right", LPgFwd  = "LPgBack", LPgBack = "LPgFwd",  RPgFwd  = "RPgBack", RPgBack = "RPgFwd" },
    [framebuffer.DEVICE_ROTATED_COUNTER_CLOCKWISE] = { Up = "Left",  Right = "Up",   Down = "Right", Left = "Down" },
}
