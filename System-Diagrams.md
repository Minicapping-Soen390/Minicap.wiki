# System Diagrams

## Use Case Diagram

```plantuml
@startuml
left to right direction
skinparam packageStyle rectangle

' Actors
actor "Guest" as guest
actor "User" as user
actor "Administrator" as admin

' Main package
rectangle "Campus Guide System" {

rectangle "Guest Features" {
  usecase "login" as login
  usecase "register" as register
}

rectangle "Registered User Features" {
      usecase "viewTasks" as viewTasks
  usecase "manageProfile" as manageProfile
  usecase "managePlanner" as managePlanner
  usecase "manageCalendar" as manageCalendar
    ' Sub use cases
      usecase "viewClassSchedule" as viewClassSchedule
  usecase "createTasks" as createTasks
  usecase "importExternalCalendar" as importExternalCalendar
  usecase "getOptimizedNavigation" as getOptimizedNavigation
}

rectangle "All Users"{
  usecase "getNavigation" as getNavigation
  usecase "viewCampusMap" as viewCampusMap
  usecase "viewFloorplan" as viewFloorplan
  usecase "checkWeather" as checkWeather
  usecase "viewBuildingDetails" as viewBuildingDetails
  usecase "searchPOIs" as searchPOIs
  
  ' Navigation sub use cases
  usecase "findIndoorRoute" as findIndoorRoute
  usecase "findOutdoorRoute" as findOutdoorRoute
  usecase "findAccessibleRoute" as findAccessibleRoute
}

  rectangle "Admin Features" {
    usecase "manageBuildingInfo" as manageBuildingInfo
    usecase "updatePOIData" as updatePOIData
    usecase "manageSystem" as manageSystem
    usecase "manageUserData" as manageUserData
  }
}

' Guest connections
guest --> login
guest --> register
guest --> getNavigation
guest --> viewCampusMap

' User connections (inherits guest access plus more)
user --> getOptimizedNavigation
user --> manageProfile
user --> viewCampusMap

' Admin connections (full system access)
admin --> manageBuildingInfo
admin --> updatePOIData
admin --> manageSystem
admin --> manageUserData

' Include relationships
manageProfile ..> managePlanner : include
manageProfile ..> manageCalendar : include
managePlanner ..> createTasks : include
managePlanner ..> viewTasks : include
managePlanner ..> getOptimizedNavigation : include
manageCalendar ..> viewClassSchedule : include
manageCalendar ..> importExternalCalendar : include

viewCampusMap ..> searchPOIs : include
viewCampusMap ..> checkWeather : include
viewCampusMap ..> viewBuildingDetails : include
viewCampusMap ..> viewFloorplan : include

getOptimizedNavigation ..> getNavigation : extends
getOptimizedNavigation ..> viewTasks : include

' Extend relationships
findIndoorRoute ..> getNavigation : extends
findOutdoorRoute ..> getNavigation : extends
findAccessibleRoute ..> getNavigation : extends

@enduml
```

## Component Diagram

```plantuml
@startuml
skinparam componentStyle uml2

' Define Components
component "User" <<Component>>
component "Location" <<Infrastructure>>
component "TransportationMode" <<Infrastructure>>
component "Route" <<Component>>
component "Campus" <<Component>>
component "Building" <<Component>>
component "MapAPI" <<Component>>
component "Calendar" <<Component>>
component "Event" <<DB>>
component "Task" <<Component>>
component "POI" <<Component>>
component "Floor" <<Infrastructure>>
component "AccessibilityInfo" <<Component>>
component "Room" <<Infrastructure>>

' Arrange components in a grid to ensure straight connections
User -right-> Location : "locates"
User -down-> TransportationMode 
TransportationMode -down-> Route 
User -right-> Campus : "accesses"
Campus -right-> Building 
User -right-> MapAPI : "uses"
User -down-> Calendar : "schedules"
Calendar -right-> Event 
Building -down-> Room 
Building -down-> Floor 
Floor -down-> AccessibilityInfo : "supports"
AccessibilityInfo -right-> Building
User -right-> Task 
User -down-> POI 
POI -right-> Route : "leads to"
POI -right-> Building
MapAPI -right-> Campus 

' Simplify connections to avoid overlaps and zigzags
skinparam linetype ortho

@enduml
```

## Entity Relationship Diagram (ERD)

```plantuml
@startuml

title ER diagram (Crow's Foot) (updated 2025-02-02)


' --- Entities ---
entity "User" as User {
    id: UUID <<key>>
    name: VARCHAR
}

entity "Calendar" as Calendar {
    id: UUID <<key>>
  
' ... Calendar specific attributes if needed
}


entity "Event" as Event {
    id: UUID <<key>>
    name: VARCHAR
    location_type: ENUM   
    start_time: TIMESTAMP
    end_time: TIMESTAMP
    recurrence: ?
}

entity "Course" as Course {
    course_code: VARCHAR
    description: VARCHAR
}

Course --> Course : prerequisite

entity "Task" as Task {
    id: UUID <<key>>
    description: TEXT
    location_type: ENUM  
    emergency_task: BOOLEAN
    needs_display: BOOLEAN
}

entity "Planner" as Planner {
    id: UUID <<key>>
  
' ... other planner attributes if needed
}

entity Location {
    id: UUID <<key>>
}

entity "OutdoorLocation" as OutdoorLocation {
    latitude: DOUBLE
    longitude: DOUBLE
}

entity "FloorplanLocation" as FloorplanLocation {
    x_coordinate: INT
    y_coordinate: INT
}

FloorplanLocation --|> Location: "is a"  
OutdoorLocation --|> Location: "is a"  


entity "Route" as Route {
    id: UUID <<key>>
    accessible: BOOLEAN
}

entity "RouteSegment" as RouteSegment {
    route_id: UUID <<key>> <<FK>>
    order: INT <<key>> <<FK>>
    transportation_mode: ENUM
    path: ?
}


entity "Room" as Room {
    id: UUID <<key>>
    number: VARCHAR
    type: VARCHAR
}

entity "Campus" as Campus {
    id: UUID <<key>>
    name: VARCHAR
}

entity "Building" as Building {
    id: UUID <<key>>
    name: VARCHAR
     polygon_shape: ?
    description: TEXT
    address: VARCHAR
    opening_hours: VARCHAR
}

entity "Floor" as Floor {
    id: UUID <<key>>
    number: INT
    is_wheelchair_accessible: BOOLEAN
    has_elevator_access: BOOLEAN
    has_ramp_access: BOOLEAN
}

entity "Floorplan" as Floorplan {
    id: UUID <<key>>
    data: ?
}


entity "POI" as POI {
    id: UUID <<key>>
    type: ENUM
    description: Text
}

entity "Weather" as Weather {
    id: UUID <<key>>
    date: DATE <<key>>
    data: ?
}
note right of Weather: Stores a rolling 7-day forecast\nfor the specified city.  Weather type\nindicates if it
's daily summary or hourly.\nDate is the forecast date.



' --- Relationships ---
User "1" -- "1" Planner : "uses"
Calendar "*" -- "*" Event 
Calendar "*" -- "*" User 
Course --|> Event : "is a"  

Planner "1" -- "*" Task : "aggregates"

Event "1" -- "*" Location : "at"
Task "1" -- "*" Location : "at"
Route "1" -- "*" RouteSegment : aggregates
RouteSegment "1" -- "1" Location : "start location"
RouteSegment "1" -- "1" Location : "end location"


Campus "1" -- "*" Building
Building "1" -- "*" Floor 
Floor "1" -- "*" Room


Building "1" -- "1" Location : "at"
POI "1" -- "0..1" Location: "at"
Room "1" -- "1" FloorplanLocation : "an"
Floor "1" -- "1" Floorplan
Floorplan "1" -- "*" FloorplanLocation : "contains"


@enduml
```

## Domain Model

```plantuml
@startuml
title UML domain model (updated 2025-01-27)

abstract class Location {
  - id: UUID
  + getLocation(): Location
}
class OutdoorLocation extends Location {
  - latitude: Double
  - longitude: Double
  + getCoordinates(): String
}

class FloorplanLocation extends Location {
  - floorplan: Floorplan
  - xCoordinate: Int
  - yCoordinate: Int
  + getFloorplan(): Floorplan
  + getCoordinates(): Point
}

class User {
  - id: UUID
  - name: String
  - currentLocation: Location
  - planner: Planner
  + getPlanner(): Planner
  + getCurrentLocation(): Location
  + toggleCampus(campusName: String): void
}

class Calendar {
  - id: UUID
  - events: List<Event>
  - users: List<User>
' For M:N relationship
  + getEvents(): List<Event>
  + fetchEventsFromExternalSource(): void
' Generic method name
}


class Event {
  - id: UUID
  - name: String
  - location: Location
' Generic location for events for now
  - startTime: DateTime
  - endTime: DateTime
  - duration: Duration
  - recurrence: String
' Type to be determined for recurrence
  + getLocation(): Location
  + getDuration(): Duration
}

class Course extends Event {
' Course ISA Event
  - courseCode: String
  + getCourseCode(): String

' Inherits attributes and methods from Event
}


class Task {
  - id: UUID
  - description: String
  - location: Location
' Optional location, could be outdoor or indoor now
  - indoorTask: Boolean
  - emergencyTask: Boolean
  - needsDisplay: Boolean
  + getDirections(start: Location, end: Location, mode: TransportationMode): Route
  + showNearestPOI(type: String): List<POI>
}

class Planner {
  - id: UUID
  - user: User
  - tasks: List<Task>
  + optimizePlan(): List<Task>
  + planDay(tasks: List<Task>): List<Task>
}


class Route {
  - id: UUID
  - accessible: Boolean
  - routeSegments: List<RouteSegment>
  + calculateShortestPath(mode: TransportationMode): Route
  + calculateInternalCampusRoute(startCampus: Campus, endCampus: Campus, mode: TransportationMode): Route
  + getRouteSegments(): List<RouteSegment>
}

class RouteSegment {
  - id: UUID
' Consider if needed, composite key route_id+order might suffice
  - order: Int
  - startLocation: Location
  - endLocation: Location
  - transportationMode: TransportationMode
  - path: String
' Type to be determined for path data
  + getTransportationMode(): TransportationMode
  + getPath(): String
}

enum TransportationMode {
  Walk
  Shuttle
  Car
  PublicTransport
}

class Room {
  - id: UUID
  - number: String
  - type: TaskType
' Assuming TaskType enum still relevant for Room type
  - floor: Floor
  - location: Location
  - accessibilityInfo: AccessibilityInfo
' Consider if Room needs its own AccessibilityInfo or uses Floor
's
  + getFloor(): Floor
  + getFloorplanLocation(): Location
  + getAccessibilityInfo(): AccessibilityInfo
' Consider if needed
}

class Campus {
  - id: UUID
  - name: String
  - buildings: List<Building>
  + getBuildingInfo(buildingName: String): Building
  + toggleCampus(): void
  + fetchNearbyPOIs(type: String): List<POI>
}

class Building {
  - id: UUID
  - name: String
  - campus: Campus
  - location: Location
  - polygonShape: String
' Type to be determined for polygon shape data (e.g., GeoJSON string)
  - description: String
  - address: String
  - openingHours: String
  - floors: List<Floor>
  - pointsOfInterest: List<POI>
  + getRoomInfo(roomNumber: String): Room
  + getAccessibilityInfo(): AccessibilityInfo
'  Consider if Building needs AccessibilityInfo
  + getPOIs(type: String): List<POI>
  + getFloors(): List<Floor>
}

class Floor {
  - id: UUID
  - floorNumber: Int
  - building: Building
  - floorplan: Floorplan
  - isWheelchairAccessible: Boolean
  - hasElevatorAccess: Boolean
  - hasRampAccess: Boolean
  - rooms: List<Room>
  + fetchIndoorMap(): Floorplan
' Return Floorplan instead of generic Map
  + getBuilding(): Building
  + getRooms(): List<Room>
}

class Floorplan {
  - id: UUID
  - data: String
' Type to be determined for floorplan data (e.g., GeoJSON string, BLOB path)
  - floorplanLocations: List<FloorplanLocation>
  + getFloorplanLocations(): List<FloorplanLocation>
}


class POI {
  - id: UUID
  - type: String
' e.g., washroom, elevator, coffee shop
  - location: Location
' Could be outdoor or floorplan location now
  + getLocation(): Location
' Could return a more generic Location interface if needed
}

class Weather {
  - city: String
' City name
  - date: LocalDate
' Date for the forecast
  - weatherType: String
' e.g., "daily", "hourly"
  - temperature: Float
  - precipitation: Float
  - condition: String
  + getWeatherForecast(city: String, date: LocalDate): Weather
' Static factory or service method
}



' --- Relationships ---
(Calendar,Event) .. CalendarEvent
(Calendar, User) .. CalendarUser

User --> Location : currentLocation
User --> Planner : uses
Planner o-- Task : aggregates
Event --> Location : located at

Task --> Location : location

Route o-- RouteSegment : segments
RouteSegment --> Location : startLocation
RouteSegment --> Location : endLocation

Campus o-- Building : aggregates
Building o-- Floor : aggregates
Floor o-- Room : aggregates
Building --> Location : has location

Floor --> Floorplan : has floorplan
Floorplan o-- FloorplanLocation : contains


Room --> Location : location
POI --> Location : location

@enduml
```
