function onLoad(saved_data)
    Wait.frames(function() self.UI.setXml(self.UI.getXml()) end, 2)
    self.max_typed_number = 99
    if saved_data ~= "" then
        onNumberTyped(nil, tonumber(saved_data))
    end
end

function onNumberTyped(_, num)
    Global.call("setReminderLabel", {obj = self, num = num})
    self.script_state = tostring(num)
end
