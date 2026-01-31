# PDMIU Flutter Project

Name: Mohamed Amine Abidi  
Matricola: 342681  

## Project Title
To-Do Countdown Application

## Project Overview
This project is a Flutter desktop application developed for Windows.  
The application allows the user to manage a list of tasks with a simple to-do system and a countdown feature.  
The main features are creating tasks, marking them as completed, deleting tasks, and viewing task statistics.

## User Experience
The user starts from the Tasks screen, where a list of tasks is displayed.  
Each task can be marked as completed using a checkbox or deleted using a delete button.  
A button at the bottom of the screen allows the user to create a new task.

The user can navigate to the Statistics screen using the bottom navigation bar.  
The Statistics screen shows the total number of tasks, the number of completed tasks, and the number of pending tasks.

### Screenshots

**Tasks Screen**  
![Tasks Screen](lib/screenshots/tasks.png)


**Add Task Screen**  
![Add Task Screen](lib/screenshots/add_task.png)

**Statistics Screen**  
![stats Screen](lib/screenshots/stats.png)

## Technologies Used
The project is developed using Flutter and Dart.  
Navigation between screens is implemented using a BottomNavigationBar and Navigator.  
The user interface is built using Material Design widgets such as Scaffold, AppBar, ListView, Checkbox, and ElevatedButton.

State management is handled inside the application logic to update the task list and the statistics dynamically.  
The layout is responsive and adapts to different window sizes.

## Implementation Choices
The application is structured using separate files for screens to improve code organization and readability.  
Widgets are divided into logical components to simplify maintenance.  
A bottom navigation bar is used to switch between the Tasks screen and the Statistics screen because it provides an intuitive user experience.

The task list is updated dynamically when tasks are added, completed, or removed.  
The statistics are calculated in real time based on the current task list.

## Problems and Solutions
One issue encountered was configuring the development environment for Flutter on Windows.  
This was solved by correctly installing Flutter and setting up the required platform tools.

Another issue was managing the task state and updating the statistics correctly.  
This was solved by centralizing the task data and recalculating the statistics whenever the task list changes.
