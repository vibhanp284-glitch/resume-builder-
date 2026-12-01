# resume-builder-# Resume Builder

A simple web app to build and print a resume.

## Live Demo
https://vibhanp284-glitch.github.io/resume-builder-/

## Features
- Enter personal details, summary, education, experience, skills and projects
- Generates a clean resume you can print or save as PDF

## Run with Docker
docker build -t resume-builder .
docker run -p 8080:80 resume-builder

Then open http://localhost:8080

## CI/CD
GitHub Actions builds the Docker image, tests it, and deploys to GitHub Pages on every push to main.