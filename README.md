## Quickstart
To start a new tutorial run:
> ./project.sh proj_name

To start a new tutorial on a copy of a previous:
> ./project.sh proj_name -c previous_name

## Details
When you create a new project you'll get a basic Makefile, a makefile
suitable for w64devkit mingw, and a basic C skeleton in projectname.c.
Copying a project will change the name of the skeleton file to whatever
the new project's name is and will update the Makefiles accordingly.
This is all just convenience for when I'm working through tutorial-style
projects or when I'm learning new APIs.