local awful = require("awful")

-- Maps client WM_CLASS (instance or class) to its target tag index.
-- Instance is checked before class so web apps (e.g. Chrome --app)
-- take precedence over the generic browser class.
local CLIENT_TAGS = {
   ["Slack"] = 1,
   ["org.mozilla.Thunderbird"] = 2,
   ["calendar.zoho.com"] = 2,
   ["Google-chrome"] = 3,
   ["Subl"] = 4,
}

local assignments = {
   tags = CLIENT_TAGS,
}

-- Resolve the assigned tag index for a client, or nil if unassigned.
function assignments.tag_for(c)
   if not c then
      return nil
   end

   return CLIENT_TAGS[c.instance] or CLIENT_TAGS[c.class]
end

-- Move all matching clients to their assigned tag on target_screen (defaults to focused).
function assignments.reorganize(target_screen)
   local s = target_screen or awful.screen.focused()
   if not s then
      return 0
   end

   local moved = 0
   for _, c in ipairs(client.get()) do
      local tag_idx = assignments.tag_for(c)
      local tag = tag_idx and s.tags[tag_idx]

      if tag then
         c:move_to_tag(tag)
         moved = moved + 1
      end
   end

   return moved
end

return assignments
