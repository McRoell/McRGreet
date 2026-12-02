local addonName, ns = ...

local function CHECKWHENLOGGEDOFF()
    -- Wert aus den saved Variablen herauslesen.
    local LogoffTime = time() -- aktuell noch die aktuelle Uhrzeit als Platzhalter
    return LogoffTime;
end

function ns.MCRHI()
	--Merge array (Sources: The localized variant of mcr_greettxt_xxYY.lua and mcr_customtxt.lua (Cust suffix))
	if #DayTXTCust ~= 0 then
		for i = 1, #DayTXTCust do
			table.insert(DayTXT, 1, DayTXTCust[i]);
		end;
	end;

	if #MorTXTCust ~= 0 then
		for i = 1, #MorTXTCust do
			table.insert(MorTXT, 1, MorTXTCust[i]);
		end;
	end;

	if #EveTXTCust ~= 0 then
		for i = 1, #EveTXTCust do
			table.insert(EveTXT, 1, EveTXTCust[i]);
		end
	end;

	if #NooTXTCust ~= 0 then
		for i = 1, #NooTXTCust do
			table.insert(NooTXT, 1, NooTXTCust[i]);
		end;
	end;


	-- Determine time of day
    TIME = date("%H");
	if	    (TIME >= "04" and TIME <  "11") then GREETTXT = MorTXT[math.random(#MorTXT)];
	elseif  (TIME >= "11" and TIME <= "13") then GREETTXT = NooTXT[math.random(#NooTXT)];
	elseif	(TIME >  "13" and TIME <= "17") then GREETTXT = DayTXT[math.random(#DayTXT)];
    else                                         GREETTXT = EveTXT[math.random(#EveTXT)];
	end;

	-- Output
	-- Send the greeting message to the guild chat
	-- zum Testen Systemmeldung
	-- C_ChatInfo.SendChatMessage(GREETTXT, "GUILD");
	print(GREETTXT);

end;

function ns.MCRBYE()
    -- wird über den logout event getriggert
	print("Bye gesagt um " .. CHECKWHENLOGGEDOFF());
end;

function ns.MCRGREETCONF()
	print("Hier sollte jetzt eine Konfigurationsoberfläche erscheinen")
end;