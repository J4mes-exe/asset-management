import ballerina/io;
import ballerina/lang.'int as ints;
import ballerina/http;

final http:Client clientEndpoint = check new ("http://localhost:9090/api/v1");

function GetAssetRequest() returns error? {
    io:println("");
    string assetTag = io:readln("Enter Asset Tag: ");
    json|string resp = check clientEndpoint->get("/asset/" + assetTag);
    io:println(resp.toJsonString());
    io:println("");
}

function GetAllAssetsRequest() returns error? {
    io:println("");
    json resp = check clientEndpoint->get("/assets");
    io:println(resp.toJsonString());
    io:println("");
}

function CreateAssetRequest() returns error? {
    io:println("");
    string assetTag = io:readln("Enter Asset Tag: ");
    string name = io:readln("Enter Asset Name: ");
    string faculty = io:readln("Enter Faculty: ");
    string department = io:readln("Enter Department: ");
    string statusInput = io:readln("Enter Status (ACTIVE/UNDER_REPAIR/DISPOSED): ");
    string acquiredDate = io:readln("Enter Acquired Date (YYYY-MM-DD): ");

    AssetStatus status = ACTIVE;
    if (statusInput == "UNDER_REPAIR") {
        status = UNDER_REPAIR;
    } else if (statusInput == "DISPOSED") {
        status = DISPOSED;
    }

    Component[] components = [];
    Schedule[] schedules = [];
    WorkOrder[] workOrders = [];

    Asset postAsset = {
        assetTag: assetTag,
        name: name,
        faculty: faculty,
        department: department,
        status: status,
        acquiredDate: acquiredDate,
        components: components,
        schedules: schedules,
        workOrders: workOrders
    };

    io:println("\nPOST request:");
    json resp = check clientEndpoint->post("/assets", postAsset);
    io:println(resp.toJsonString());
    io:println("");
}

function UpdateAssetRequest() returns error? {
    io:println("");
    string assetTag = io:readln("Enter Asset Tag to Update: ");
    string name = io:readln("Enter New Asset Name: ");
    string faculty = io:readln("Enter New Faculty: ");
    string department = io:readln("Enter New Department: ");
    string statusInput = io:readln("Enter New Status (ACTIVE/UNDER_REPAIR/DISPOSED): ");
    string acquiredDate = io:readln("Enter New Acquired Date (YYYY-MM-DD): ");

    AssetStatus status = ACTIVE;
    if (statusInput == "UNDER_REPAIR") {
        status = UNDER_REPAIR;
    } else if (statusInput == "DISPOSED") {
        status = DISPOSED;
    }

    Asset updateAsset = {
        assetTag: assetTag,
        name: name,
        faculty: faculty,
        department: department,
        status: status,
        acquiredDate: acquiredDate,
        components: [],
        schedules: [],
        workOrders: []
    };

    io:println("\nPUT request:");
    json resp = check clientEndpoint->put("/asset/" + assetTag, updateAsset);
    io:println(resp.toJsonString());
    io:println("");
}

function DeleteAssetRequest() returns error? {
    io:println("");
    string assetTag = io:readln("Enter Asset Tag to Delete: ");
    json|string resp = check clientEndpoint->delete("/asset/" + assetTag);
    io:println(resp.toJsonString());
    io:println("");
}

function GetAssetsByFacultyRequest() returns error? {
    io:println("");
    string faculty = io:readln("Enter Faculty Name: ");
    json resp = check clientEndpoint->get("/faculty/" + faculty);
    io:println(resp.toJsonString());
    io:println("");
}

function GetOverdueAssetsRequest() returns error? {
    io:println("");
    json resp = check clientEndpoint->get("/overdue");
    io:println(resp.toJsonString());
    io:println("");
}

function AddComponentRequest() returns error? {
    io:println("");
    string assetTag = io:readln("Enter Asset Tag: ");
    string componentId = io:readln("Enter Component ID: ");
    string componentName = io:readln("Enter Component Name: ");
    string description = io:readln("Enter Component Description: ");

    Component component = {
        componentId: componentId,
        name: componentName,
        description: description
    };

    json resp = check clientEndpoint->post("/asset/" + assetTag + "/components", component);
    io:println(resp.toJsonString());
    io:println("");
}

function AddScheduleRequest() returns error? {
    io:println("");
    string assetTag = io:readln("Enter Asset Tag: ");
    string scheduleId = io:readln("Enter Schedule ID: ");
    string maintenanceType = io:readln("Enter Maintenance Type: ");
    string nextDueDate = io:readln("Enter Next Due Date (YYYY-MM-DD): ");
    string description = io:readln("Enter Schedule Description: ");

    Schedule schedule = {
        scheduleId: scheduleId,
        maintenanceType: maintenanceType,
        nextDueDate: nextDueDate,
        description: description
    };

    json resp = check clientEndpoint->post("/asset/" + assetTag + "/schedules", schedule);
    io:println(resp.toJsonString());
    io:println("");
}

public function clientMain() returns error? {
    boolean cont = true;

    while cont == true {
        io:println("========== NUST Facilities Asset Management System ==========");
        io:println("Choose one of the Following Options: ");
        io:println("1. Get All Assets (GET)");
        io:println("2. Get A Single Asset (GET)");
        io:println("3. Create an Asset (POST)");
        io:println("4. Update an Asset (PUT)");
        io:println("5. Delete an Asset (DELETE)");
        io:println("6. Get Assets by Faculty (GET)");
        io:println("7. Get Overdue Assets (GET)");
        io:println("8. Add Component to Asset (POST)");
        io:println("9. Add Schedule to Asset (POST)");
        string ans = io:readln("Which Option Would you like: ");
        io:println("");
        int res1 = check ints:fromString(ans);

        if res1 == 1 {
            io:println(GetAllAssetsRequest());
        } else if res1 == 2 {
            io:println(GetAssetRequest());
        } else if res1 == 3 {
            io:println(CreateAssetRequest());
        } else if res1 == 4 {
            io:println(UpdateAssetRequest());
        } else if res1 == 5 {
            io:println(DeleteAssetRequest());
        } else if res1 == 6 {
            io:println(GetAssetsByFacultyRequest());
        } else if res1 == 7 {
            io:println(GetOverdueAssetsRequest());
        } else if res1 == 8 {
            io:println(AddComponentRequest());
        } else if res1 == 9 {
            io:println(AddScheduleRequest());
        } else {
            io:println("Please pick a number from 1-9");
            cont = true;
        }

        io:print("");
        string answer1 = io:readln("Do you want to call another function? y/n: ");

        if answer1 == "y" {
            cont = true;
        } else {
            cont = false;
        }
    }
}