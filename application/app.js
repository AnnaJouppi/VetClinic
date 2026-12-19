"use strict";
const result = document.getElementById("result-area");
const searches = [
    ["staff-search", "get-staff", "get-staff.php", "staffData", "suggest.php", "staffList", "listStaff"],
    ["petOwner-search", "get-petOwner", "get-petOwner.php", "petOwnerData", "suggest-petOwner.php", "petOwnerList", "listPetOwner"],
    ["medHistory-search", "get-medHistory", "get-medHistory.php", "medHistoryData", "suggest-history.php", "historyList", "listMedHistory"],
    ["appHistory-search", "get-appHistory", "get-appHistory.php", "appHistoryData", "suggest-history.php", "historyList", "listAppHistory"]
];
async function fetchResponse(url, options = {}) {
    const response = await fetch(url, { credentials: "same-origin", ...options });
    if (response.status === 401) {
        window.location.assign("login.php");
        throw new Error("Please sign in again.");
    }
    const body = await response.text();
    if (!response.ok) throw new Error("Request failed (" + response.status + "). Check your input.");
    return body;
}
for (const [inputId, buttonId, endpoint, key, suggestEndpoint, suggestKey, listId] of searches) {
    const input = document.getElementById(inputId);
    const list = document.getElementById(listId);
    input.maxLength = 100;
    let controller;
    let timer;
    input.addEventListener("input", () => {
        clearTimeout(timer);
        controller?.abort();
        controller = new AbortController();
        const signal = controller.signal;
        timer = setTimeout(async () => {
            try {
                const html = await fetchResponse(suggestEndpoint + "?" + new URLSearchParams({ [suggestKey]: input.value }), { signal });
                if (!signal.aborted) list.innerHTML = html; // Server encodes all data in controlled HTML templates.
            } catch (error) { if (error.name !== "AbortError") list.replaceChildren(); }
        }, 200);
    });
    document.getElementById(buttonId).addEventListener("click", async () => {
        try {
            const html = await fetchResponse(endpoint + "?" + new URLSearchParams({ [key]: input.value }));
            result.innerHTML = html || "<p>No matching records.</p>"; // Server encodes dynamic values.
        } catch (error) { result.textContent = error.message; }
    });
}
document.getElementById("search-form").addEventListener("submit", event => event.preventDefault());
for (const id of ["ownerpet-form", "update-ownerpet-form", "delete-owner-form"]) {
    const form = document.getElementById(id);
    form.addEventListener("submit", async event => {
        event.preventDefault();
        if (id === "delete-owner-form" && !confirm("Delete this owner? Their pet records will be retained.")) return;
        const button = form.querySelector('input[type="submit"]');
        if (button.disabled) return;
        button.disabled = true;
        try {
            const msg = await fetchResponse(form.action, { method: "POST", body: new URLSearchParams(new FormData(form)) });
            // Update selectors after any successful change; no duplicate submission.
            window.alert(msg);
            window.location.reload();
        } catch (error) {
            result.textContent = error.message;
            button.disabled = false;
        }
    });
}
