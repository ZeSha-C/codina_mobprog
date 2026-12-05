# codina_mobprog

A new Flutter project.

Lab Activity 3: discussion

Existing widgets from earlier activities were reused in ProfileScreen for consistency: PostCard renders user wall posts under the Posts tab, CustomInfo displays personal details under the About tab, and CustomButton handles the Follow and Message buttons. The main challenges were asset loading errors from empty or null image paths and UI lag on the emulator from nested tabs and external placeholder URLs. These were solved by adding image-resolution helpers with icon fallbacks, switching to a managed TabController, and using local image assets.