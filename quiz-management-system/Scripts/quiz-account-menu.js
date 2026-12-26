(function () {
    "use strict";

    const account = document.querySelector("[data-account-menu]");
    if (!account) return;

    document.addEventListener("click", function (event) {
        if (account.open && !account.contains(event.target)) account.open = false;
    });

    account.addEventListener("focusout", function (event) {
        if (account.open && event.relatedTarget && !account.contains(event.relatedTarget)) account.open = false;
    });

    account.addEventListener("keydown", function (event) {
        if (event.key !== "Escape" || !account.open) return;

        event.preventDefault();
        account.open = false;
        account.querySelector("summary").focus();
    });
})();
