![image](https://github.com/user-attachments/assets/665fed99-5607-451d-bc8b-5cfdfc49e9b8)

# SimpleTrackSplitter

As the name states... This is a simple track splitter. It uses project demucs as the splitting engine. 

I was using StemRoller before, but I also wanted to convert some songs that weren't hosted on YouTube, so I started using Demucs, then I decided to make my own thing. 

It's pretty simple: 

1. It downloads the audio from a YouTube video. 
2. Audio gets separated into tracks using demucs.

On the first point I can also change the source and use any audio file to pass it to Demucs. 

I'm using the default demucs settings, but the way it's laid out, it allows for a lot of customization on it. 

I'll probably end up creating a streamlit app, and dockerizing it so anyone can run it. 

It does use pytorch and will benefit a lot from CUDA accelerated calculations. 

Have a look at Demucs documentation first: 

[Demucs Github](https://github.com/adefossez/demucs)

## Run with Docker

From the repository directory, build and start the app with the dependencies pinned in this checkout.

```sh
docker compose up --build -d
```

Open http://localhost:8501/.

## Update 08/25/2024:

### Original Docker Hub installation guide

Use the build instructions above for the current version. The guide below refers to the original published image.

I've realized I want this to get to musicians, tinkerers, people that love to explore music.

So, I will work on tutorials that teach how to run this:

1. Please go to Docker and install Docker Desktop: [Official Docker Documentation](https://docs.docker.com/desktop/install/windows-install/)

    Also a video tutorial (there's a lot on YouTube): [How To Install Docker on Windows? A Step-by-Step Guide](https://www.youtube.com/watch?v=XgRGI0Pw2mM)

    For Mac, check this out: [Install Docker Desktop on Mac ( M1/ M2/ M3) for Containerization](https://www.youtube.com/watch?v=-y1BmDbcaEU)

    Y también en español: [Docker, Instalación en Windows (más WSL, Window Subsystem for Linux)](https://www.youtube.com/watch?v=ZO4KWQfUBBc) 

3. Now that you have docker desktop installed, you will see something like this: 

     ![DockerDesktopScreen](https://github.com/user-attachments/assets/a2887c57-e962-4648-92ca-25f286ce88a7)

    You should have no containers, or, just the hello-world container. Now we will look for the image, so we click on the Images button:

     ![DockerDesktopScreenImages](https://github.com/user-attachments/assets/15866b91-4558-485f-b466-50d3fe0df516)

     As you can see at the bottom left, it says the engine is running. This means that now we can open a single terminal command (open the Windows terminal, or Command Prompt from the start menu) and paste the docker command above:

     https://github.com/user-attachments/assets/5e6b222f-82c6-49b9-949b-19f1c8dd25d6

     After this commands finishes running, you'll be able to open any web browser and type http://localhost:8501/ then the app will pop up and you will be able to use it.

     ![image](https://github.com/user-attachments/assets/8e8839bc-2d60-47d1-acd4-79776a5180ad)

     To finish running it, you can just close the Docker engine or hit stop under the Docker Desktop Actions button in the containers tab:

     ![image](https://github.com/user-attachments/assets/5c83fcd4-d816-446f-8f33-75d5a2155ec4)

## Update 08/19/2024:

I have dockerized this application, so now it's even easier to install and run, so: 

## Docker image build and running:

You can now build this docker image and run it like this: 

So, first clone the repo: 

```sh
git clone https://github.com/bask209/SimpleTrackSplitter.git
```

Then, install Docker: 

[Have a read here](https://docs.docker.com/get-docker/)

Once you've got Docker installed, open a terminal and navigate to the folder where you git cloned the repo, then: 

```sh
docker build -t simpletracksplitter .
```

This will create a new image that you can use like this: 

```sh
docker run -p 8501:8501 simpletracksplitter 
```

or

```sh
docker run -p 8501:8501 -d simpletracksplitter 
```

So that way you get your terminal back and this runs detached. 

If everything goes well you should now be able to access the app running in your own computer going to http://localhost:8501/


## Install directly with Python

Use Python 3.12 on Linux (x86-64 or ARM64), Windows (x86-64), or macOS (Apple Silicon). The patched PyTorch versions do not provide Intel Mac wheels. Install FFmpeg and make sure `ffmpeg` and `ffprobe` are on your `PATH`.

Create a virtual environment and activate it with `source .venv/bin/activate` on Linux or macOS, or `.\.venv\Scripts\Activate.ps1` in Windows PowerShell.

```sh
python -m venv .venv
```

After activating the environment, install the pinned dependencies and start the web app.

```sh
python -m pip install -r requirements.txt
python -m streamlit run src/simple_track_separator.py
```

For the desktop app, run `python app_tkinter.py` with Tkinter installed. For CUDA driver requirements, see the [PyTorch installation guide](https://pytorch.org/get-started/locally/).
