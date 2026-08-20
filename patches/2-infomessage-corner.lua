-- User patch: show InfoMessage popups in the bottom-right corner instead of
-- the screen center (e.g. "Connecting to Wi-Fi…", "Closing the book…").
--
-- Only InfoMessage (informational popups) are affected. Interactive dialogs
-- such as ConfirmBox, ButtonDialog and Menu are different widgets and remain
-- centered. To revert, simply delete this file from koreader/patches/.

local InfoMessage = require("ui/widget/infomessage")
local BottomContainer = require("ui/widget/container/bottomcontainer")
local RightContainer = require("ui/widget/container/rightcontainer")
local Geom = require("ui/geometry")
local Screen = require("device").screen

local orig_init = InfoMessage.init
function InfoMessage:init()
    orig_init(self)

    local movable = self.movable
    if not movable then return end

    -- Gap kept between the message box and the screen edges.
    local margin = Screen:scaleBySize(10)
    local w = Screen:getWidth() - margin
    local h = Screen:getHeight() - margin

    -- BottomContainer pins to the bottom; the nested RightContainer pins to the
    -- right -> bottom-right corner, with `margin` of breathing room.
    self[1] = BottomContainer:new{
        dimen = Geom:new{ w = w, h = h },
        RightContainer:new{
            dimen = Geom:new{ w = w, h = movable:getSize().h },
            movable,
        },
    }
end
