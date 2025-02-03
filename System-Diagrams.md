# System Diagrams

## Component Diagram
![Component Diagram](image/system-diagrams/Component_diagram.png)

The component diagram illustrates the high-level architecture of our application, showing how different parts interact:

- **User Component**: Central actor that interacts with the system
- **Location & Transportation**: Core infrastructure for navigation
- **Campus & Building**: Physical space management
- **MapAPI**: Interface for mapping services
- **Calendar & Events**: Scheduling functionality
- **POI & Accessibility**: Points of interest and accessibility features

Key relationships:
- User interacts with Location, Campus, and MapAPI
- Buildings contain Rooms and Floors
- POIs connect to Routes and Buildings
- AccessibilityInfo supports Building navigation

## Entity Relationship Diagram (ERD)
![ERD Diagram](image/system-diagrams/ERD.png)

The ERD shows our data model and relationships between entities:

### Core Entities
- **User**: Central entity with relationships to Location and Planner
- **Calendar & Events**: Manages scheduling with location references
- **Course**: Special type of Event with course-specific attributes
- **Task**: User tasks with optional location references

### Location Entities
- **OutdoorLocation & FloorplanLocation**: Dual location system
- **Route & RouteSegment**: Navigation path management
- **Campus, Building, Floor**: Physical space hierarchy
- **Room**: Specific locations within buildings
- **POI**: Points of interest with optional indoor/outdoor locations

### Key Features
- Dual location system (outdoor GPS vs indoor floorplan)
- Comprehensive route planning with accessibility
- Flexible event system supporting both indoor and outdoor locations
- Weather integration for 7-day forecasts

## Domain Model
![Domain Model](image/system-diagrams/domain%20model.png)

The diagrams are maintained in PlantUML format in `System-Diagrams/src/` for version control and easy updates.
