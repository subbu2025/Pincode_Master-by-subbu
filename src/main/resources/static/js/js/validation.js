function validateForm() {

    let form = document.forms["pincodeForm"];

    let pincode = form["pincode"].value;
    let area = form["areaName"].value;
    let city = form["city"].value;
    let state = form["state"].value;
    let image = form["imageFile"].value;

    let pinRegex = /^[0-9]{6}$/;

    if (!pinRegex.test(pincode)) {
        alert("Pincode must be 6 digits");
        return false;
    }

    if (area.trim().length < 3) {
        alert("Area name minimum 3 characters");
        return false;
    }

    if (city.trim() === "") {
        alert("City required");
        return false;
    }

    if (state === "") {
        alert("Select a state");
        return false;
    }

    if (image === "") {
        alert("Please upload image");
        return false;
    }

    return true;
}