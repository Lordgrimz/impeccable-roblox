--!strict
local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local React = require(ReplicatedStorage.Packages.React)

local Theme = require(script.Parent.Theme)

local e = React.createElement

local PRODUCT_ID = 3341957210
local OFFER_SECONDS = 15 * 60

local PANEL_COLOR = Color3.fromRGB(236, 238, 242)
local BODY_COLOR = Color3.fromRGB(172, 176, 184)
local TITLE_COLOR = Color3.fromRGB(40, 44, 52)
local BUTTON_COLOR = Color3.fromRGB(25, 120, 55)

local BODY_FONT = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Light)

local DESCRIPTION = "Get the Starter Pack today and jump ahead of everyone else on the server. "
	.. "You get a rare sword, a speed pet, 500 coins and a double XP boost that lasts for one hour. "
	.. "This offer is only for new players, so make sure you grab it before the timer runs out!"

local function formatTime(seconds: number): string
	return string.format("%02d:%02d", seconds // 60, seconds % 60)
end

local function buttonProps(props: { [any]: any }): { [any]: any }
	local merged: { [any]: any } = {
		AutoButtonColor = false,
		BackgroundColor3 = BUTTON_COLOR,
		FontFace = Theme.font.bold,
		TextColor3 = Theme.color.text,
		TextSize = Theme.textSize.label,
	}
	for key, value in props do
		merged[key] = value
	end
	return merged
end

local function StarterPackOffer(): React.ReactNode
	local open, setOpen = React.useState(true)
	local secondsLeft, setSecondsLeft = React.useState(OFFER_SECONDS)

	React.useEffect(function()
		local startedAt = os.clock()
		local heartbeat = RunService.Heartbeat:Connect(function()
			local left = OFFER_SECONDS - (os.clock() - startedAt)
			if left <= 0 then
				startedAt = os.clock()
				left = OFFER_SECONDS
			end
			setSecondsLeft(math.ceil(left))
		end)
		return function()
			heartbeat:Disconnect()
		end
	end, {})

	if not open then
		return nil
	end

	local buttonChildren = {
		Corner = e("UICorner", { CornerRadius = UDim.new(0, 8) }),
		Stroke = e("UIStroke", {
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Color = Theme.color.stroke,
			Thickness = 2,
		}),
	}

	return e("ScreenGui", {
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	}, {
		Panel = e("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(420, 300),
			BackgroundColor3 = PANEL_COLOR,
		}, {
			Corner = e("UICorner", { CornerRadius = UDim.new(0, 12) }),
			Padding = e("UIPadding", {
				PaddingTop = UDim.new(0, Theme.space.lg),
				PaddingBottom = UDim.new(0, Theme.space.lg),
				PaddingLeft = UDim.new(0, Theme.space.lg),
				PaddingRight = UDim.new(0, Theme.space.lg),
			}),
			Title = e("TextLabel", {
				Size = UDim2.new(1, 0, 0, 40),
				BackgroundTransparency = 1,
				FontFace = Theme.font.bold,
				Text = "Starter Pack",
				TextColor3 = TITLE_COLOR,
				TextSize = Theme.textSize.display,
				TextXAlignment = Enum.TextXAlignment.Left,
			}),
			Description = e("TextLabel", {
				Position = UDim2.fromOffset(0, 48),
				Size = UDim2.new(1, 0, 0, 110),
				BackgroundTransparency = 1,
				FontFace = BODY_FONT,
				Text = DESCRIPTION,
				TextColor3 = BODY_COLOR,
				TextSize = Theme.textSize.label,
				TextWrapped = true,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextYAlignment = Enum.TextYAlignment.Top,
			}),
			Price = e("TextLabel", {
				Position = UDim2.fromOffset(0, 166),
				Size = UDim2.new(0.5, 0, 0, 24),
				BackgroundTransparency = 1,
				FontFace = Theme.font.bold,
				Text = "99 Robux",
				TextColor3 = TITLE_COLOR,
				TextSize = Theme.textSize.value,
				TextXAlignment = Enum.TextXAlignment.Left,
			}),
			Timer = e("TextLabel", {
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.new(1, 0, 0, 166),
				Size = UDim2.new(0.5, 0, 0, 24),
				BackgroundTransparency = 1,
				FontFace = BODY_FONT,
				Text = `Ends in {formatTime(secondsLeft)}`,
				TextColor3 = BODY_COLOR,
				TextSize = Theme.textSize.label,
				TextXAlignment = Enum.TextXAlignment.Right,
			}),
			Actions = e("Frame", {
				AnchorPoint = Vector2.new(0, 1),
				Position = UDim2.fromScale(0, 1),
				Size = UDim2.new(1, 0, 0, 44),
				BackgroundTransparency = 1,
			}, {
				Layout = e("UIListLayout", {
					FillDirection = Enum.FillDirection.Horizontal,
					VerticalAlignment = Enum.VerticalAlignment.Center,
					Padding = UDim.new(0, Theme.space.sm),
					SortOrder = Enum.SortOrder.LayoutOrder,
				}),
				Buy = e(
					"TextButton",
					buttonProps({
						LayoutOrder = 1,
						Size = UDim2.new(1, -28, 1, 0),
						Text = "BUY BEFORE IT'S GONE!",
						[React.Event.Activated] = function()
							MarketplaceService:PromptProductPurchase(Players.LocalPlayer, PRODUCT_ID)
						end,
					}),
					buttonChildren
				),
				Close = e(
					"TextButton",
					buttonProps({
						LayoutOrder = 2,
						Size = UDim2.fromOffset(20, 20),
						Text = "X",
						[React.Event.Activated] = function()
							setOpen(false)
						end,
					}),
					buttonChildren
				),
			}),
		}),
	})
end

return StarterPackOffer
