from telethon import TelegramClient
from telethon.sessions import StringSession
import asyncio

# API Credentials
API_ID = someIDValue
API_HASH = "someHashValue"

# Set up an event loop
loop = asyncio.new_event_loop()
asyncio.set_event_loop(loop)

class kellyStep:
    """Handles sending messages using different Telegram accounts dynamically."""

    def __init__(self, session_string=None):
        """Robot Framework expects at least one argument. We set a default value."""
        if session_string is None:
            session_string = ""  # Default to empty session if not provided

        self.session_string = session_string
        self.client = None  # Initialize client as None

    async def send_message(self, receiver, content, file_paths=None):
        """Creates a new client, sends a message or multiple images with caption, and disconnects."""
        if not self.session_string:
            raise ValueError("Session string is required to create a Telegram client.")
    
        self.client = TelegramClient(StringSession(self.session_string), API_ID, API_HASH)
        async with self.client:
            if file_paths:
                # Send multiple images with a caption
                await self.client.send_file(receiver, file_paths, caption=content)
            else:
                # Send a text message
                await self.client.send_message(receiver, content)
        await self.client.disconnect()


    def run_send_group_message(self, session_string, receiver, content, file_path):
            """Creates a client dynamically and sends a message synchronously."""
            self.session_string = session_string  # Update session string for each call
            loop.run_until_complete(self.send_message( int(receiver), content, file_path))
            return "Message Sent"
