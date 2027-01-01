# quickpieces (Logo coming soon)
Quickpieces is a set of QML components that are extensibly themeable yet consistent. Right now, M3 Expressive and Boxy themes are supported. Of course you can create any theme you like, but what I mean by "supported" is themes that I am actively working on, and if I encounter something hard to theme, I will introduce a setting for it.
<br>
# Currently Supported Components
Eventually there will be images for each of these<br>
- Badge: A piece of text in a colored rectangle.
- Button: A button with many variants and optional toggleability.
- Card
- Checkbox: has optional label that is also clickable
- Divider
- Icon button (wait why does this exist? I should merge this with Button)
- Label: A text label with its default style defined in a style configuration
- Progress bar: determinate or ~~indeterminate~~ haven't made that yet
- Slider with optional tick marks, end marks, centered and range variant, discrete or continuous
- Switch
- Tab and tab bar
- Text
- Text field with placeholder, label


# Technical Details
Because Material 3 Expressive is so meticulously detailed, I've had to design whole components like the button and slider around how M3 Expressive does things. I am also using its palette system for now. This may change as I develop more themes further.
<br>
I also plan to develop this into a whole desktop shell at some point.
<br>

# AI Use Disclosure
ChatGPT created the initial prototype, which consisted of the file structure and a few components. Everything after that is almost 100% human-written, and as I replace old code and write new code, the percentage of AI code may reach zero, but the project is still shaped by that initial prototype.
