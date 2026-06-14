extends Control

@onready var Manual = $Cover
@onready var Close = $Close
@onready var ForwardButton = $ForwardButton
@onready var BackButton = $BackButton
@onready var Pages = [$Page1, $Page2, $Page3, $Page4]
var CurrentPage = -1
var MaxPages = 3

func _ready():
	Manual.visible = false
	ForwardButton.visible = false
	BackButton.visible = false
	Close.visible = false
	for page in Pages:
		page.visible = false
		print_debug(page.visible)
	print_debug(Manual.visible, ForwardButton.visible, BackButton.visible)
	#SwitchPages(0)

func toggle_pause():
	Manual.visible = true
	ForwardButton.visible = true
	BackButton.visible = true
	Close.visible = true
	
func CloseAll():
	Manual.visible = false	
	ForwardButton.visible = false
	BackButton.visible = false
	Close.visible = false
	for page in Pages:
		page.visible = false
	print_debug("Closed All")

func Forward_Pressed():
	print_debug(CurrentPage)
	if CurrentPage < MaxPages:
		CurrentPage += 1
		ForwardButton.visible = true
	
	SwitchPages(CurrentPage)
	
func Back_Pressed():
	print_debug(CurrentPage)
	if CurrentPage > -1:
		CurrentPage -= 1
		BackButton.visible = true		
	SwitchPages(CurrentPage)
	
func SwitchPages(PageToSwitchTo:int):
	for page in Pages:
		page.visible = false
		print(page)
		if PageToSwitchTo == -1:
			Manual.visible = true
		else:
			Manual.visible = false
			Pages[PageToSwitchTo].visible = true
