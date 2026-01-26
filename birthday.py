import pygame
import sys
import random
import time

# --- CONFIGURATION ---
WIDTH, HEIGHT = 800, 600
bg_color = (10, 10, 30)  # Dark Blue/Black
DURATION = 30            # Seconds before auto-closing
MUSIC_FILE = "birthday.mp3" # You need to put an mp3 file in the folder
MUSIC_START_TIME = 25.0  # Start music at 25 seconds

# Check for name argument
if len(sys.argv) > 1:
    NAME = sys.argv[1].upper()
else:
    NAME = "FRIEND"

# --- INIT PYGAME ---
pygame.init()
pygame.mixer.init()

# Screen setup
screen = pygame.display.set_mode((WIDTH, HEIGHT))
pygame.display.set_caption(f"Birthday Protocol: {NAME}")
clock = pygame.time.Clock()

# Fonts
try:
    # Try to use a nice font if available, else default
    font_large = pygame.font.SysFont("arial", 80, bold=True)
    font_small = pygame.font.SysFont("arial", 40)
except:
    font_large = pygame.font.Font(None, 80)
    font_small = pygame.font.Font(None, 40)

# Colors for Confetti
COLORS = [
    (255, 0, 0),    # Red
    (0, 255, 0),    # Green
    (0, 0, 255),    # Blue
    (255, 255, 0),  # Yellow
    (255, 0, 255),  # Purple
    (0, 255, 255),  # Cyan
    (255, 165, 0)   # Orange
]

# --- CLASSES ---

class Particle:
    def __init__(self):
        self.x = random.randint(0, WIDTH)
        self.y = random.randint(-HEIGHT, 0) # Start above screen
        self.size = random.randint(5, 10)
        self.color = random.choice(COLORS)
        self.speed_y = random.randint(2, 7)
        self.speed_x = random.randint(-2, 2)
    
    def move(self):
        self.y += self.speed_y
        self.x += self.speed_x
        # Swaying effect
        self.x += random.randint(-1, 1)

        # Reset if it goes off bottom
        if self.y > HEIGHT:
            self.y = random.randint(-100, -10)
            self.x = random.randint(0, WIDTH)

    def draw(self, surface):
        pygame.draw.circle(surface, self.color, (self.x, self.y), self.size)

# --- MUSIC SETUP ---
try:
    pygame.mixer.music.load(MUSIC_FILE)
    pygame.mixer.music.play(start=MUSIC_START_TIME)
    print("Playing music...")
except pygame.error:
    print(f"Warning: '{MUSIC_FILE}' not found. No music will play.")

# --- MAIN LOOP ---

particles = [Particle() for _ in range(150)] # Create 150 confetti pieces
start_time = time.time()
running = True

while running:
    # 1. Check for events (Quit or Time's up)
    for event in pygame.event.get():
        if event.type == pygame.QUIT:
            running = False

    if time.time() - start_time > DURATION:
        running = False

    # 2. Draw Background
    screen.fill(bg_color)

    # 3. Update & Draw Confetti
    for p in particles:
        p.move()
        p.draw(screen)

    # 4. Draw Text
    text_happy = font_small.render("HAPPY BIRTHDAY", True, (255, 255, 255))
    text_name = font_large.render(NAME, True, (255, 215, 0)) # Gold color

    # Center the text
    screen.blit(text_happy, (WIDTH//2 - text_happy.get_width()//2, HEIGHT//2 - 60))
    screen.blit(text_name, (WIDTH//2 - text_name.get_width()//2, HEIGHT//2))

    # 5. Update Display
    pygame.display.flip()
    clock.tick(60) # 60 FPS

# Cleanup
pygame.quit()
sys.exit()