hl.curve("smooth", { type = "bezier", points = { { 0.25, 0.1 }, { 0.25, 1.0 } } })
hl.curve("gentle", { type = "bezier", points = { { 0.2, 0.8 }, { 0.2, 1.0 } } })
hl.curve("fade", { type = "bezier", points = { { 0.4, 0.0 }, { 0.2, 1.0 } } })

hl.animation({ leaf = "global", enabled = true, speed = 1, bezier = "smooth" })

hl.animation({ leaf = "windows", enabled = true, speed = 5, bezier = "smooth" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 5, bezier = "gentle", style = "popin 92%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 4, bezier = "fade", style = "popin 95%" })
hl.animation({ leaf = "border", enabled = true, speed = 6, bezier = "smooth" })
hl.animation({ leaf = "fade", enabled = true, speed = 6, bezier = "fade" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 6, bezier = "gentle", style = "slide" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 6, bezier = "gentle", style = "slidevert" })
