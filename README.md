# codina_mobprog

A new Flutter project.

Lab Activity 4: discussion

A DetailScreen was added so tapping a PostCard or notification opens the full post view, while profile About items stay non-clickable via the atProfile flag. Notification icons now show profile images with a person icon fallback, and both DetailScreen and PostCard were made stateful so the Like button updates the count live. Emulator lag and freezing during navigation were fixed by downscaling images with ResizeImage and cacheWidth, using zero-duration route transitions, and aligning package imports.