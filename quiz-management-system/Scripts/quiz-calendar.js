(function () {
    "use strict";

    const dialog = document.querySelector("[data-quiz-calendar]");
    if (!dialog || typeof dialog.showModal !== "function") return;

    const title = dialog.querySelector("[data-calendar-title]");
    const months = dialog.querySelector("[data-calendar-month]");
    const yearInput = dialog.querySelector("[data-calendar-year]");
    const days = dialog.querySelector("[data-calendar-days]");
    const previous = dialog.querySelector("[data-calendar-previous]");
    const next = dialog.querySelector("[data-calendar-next]");
    const time = dialog.querySelector("[data-calendar-time]");
    const error = dialog.querySelector("[data-calendar-error]");
    const locale = document.documentElement.lang || "en";
    const monthName = new Intl.DateTimeFormat(locale, { month: "long", timeZone: "UTC" });
    const dayName = new Intl.DateTimeFormat(locale, { dateStyle: "full", timeZone: "UTC" });
    const dateTimeLabel = new Intl.DateTimeFormat(locale, { dateStyle: "medium", timeStyle: "short", timeZone: "UTC" });

    let currentField;
    let currentButton;
    let selectedDay;
    let year;
    let month;

    function dayDate(yearValue, monthValue, dayValue) {
        return new Date(Date.UTC(yearValue, monthValue, dayValue));
    }

    function dateKey(date) {
        return date.toISOString().slice(0, 10);
    }

    function today() {
        const now = new Date();
        return dateKey(dayDate(now.getFullYear(), now.getMonth(), now.getDate()));
    }

    function available(day) {
        return day >= currentField.min.slice(0, 10) && day <= currentField.max.slice(0, 10);
    }

    function labelButton(field, button) {
        const label = field.value ? dateTimeLabel.format(new Date(field.value + "Z")) : "Choose date and time";
        button.querySelector("[data-quiz-date-label]").textContent = label;
        button.setAttribute("aria-label", field.getAttribute("aria-label") + ": " + label);
    }

    function draw(focusedDay) {
        months.value = String(month);
        yearInput.value = String(year);
        const visibleMonth = dateKey(dayDate(year, month, 1)).slice(0, 7);
        previous.disabled = visibleMonth <= currentField.min.slice(0, 7);
        next.disabled = visibleMonth >= currentField.max.slice(0, 7);
        days.replaceChildren();

        const firstWeekday = dayDate(year, month, 1).getUTCDay();
        for (let index = 0; index < firstWeekday; index += 1) {
            const spacer = document.createElement("span");
            spacer.setAttribute("aria-hidden", "true");
            days.append(spacer);
        }

        const total = dayDate(year, month + 1, 0).getUTCDate();
        const currentDay = today();
        let tabStop;
        for (let number = 1; number <= total; number += 1) {
            const date = dayDate(year, month, number);
            const key = dateKey(date);
            const button = document.createElement("button");
            button.type = "button";
            button.className = "quiz-calendar__day";
            button.dataset.calendarDay = key;
            button.textContent = String(number);
            button.setAttribute("aria-label", dayName.format(date));
            button.setAttribute("aria-pressed", String(key === selectedDay));
            if (key === currentDay) button.setAttribute("aria-current", "date");
            button.disabled = !available(key);
            button.tabIndex = -1;
            if (!button.disabled && (!tabStop || key === (focusedDay || selectedDay))) tabStop = button;
            days.append(button);
        }
        if (tabStop) {
            tabStop.tabIndex = 0;
            if (focusedDay) tabStop.focus();
        }
    }

    for (let index = 0; index < 12; index += 1) {
        months.add(new Option(monthName.format(dayDate(2026, index, 1)), String(index)));
    }

    function showCalendar(field, button) {
        currentField = field;
        currentButton = button;
        selectedDay = field.value.slice(0, 10) || today();
        const date = new Date(selectedDay + "T00:00:00Z");
        year = date.getUTCFullYear();
        month = date.getUTCMonth();
        time.value = field.value.slice(11) || "00:00";
        error.hidden = true;
        time.removeAttribute("aria-invalid");
        title.textContent = field.getAttribute("aria-label");
        button.setAttribute("aria-expanded", "true");
        draw();
        dialog.showModal();
        days.querySelector('[tabindex="0"]')?.focus();
    }

    document.querySelectorAll("[data-quiz-date-field]").forEach(function (field) {
        const button = field.parentElement.querySelector("[data-quiz-date-trigger]");
        labelButton(field, button);
        field.hidden = true;
        button.hidden = false;
        button.addEventListener("click", function () { showCalendar(field, button); });
    });

    function moveMonth(direction) {
        const date = dayDate(year, month + direction, 1);
        year = date.getUTCFullYear();
        month = date.getUTCMonth();
        draw();
    }

    previous.addEventListener("click", function () { moveMonth(-1); });
    next.addEventListener("click", function () { moveMonth(1); });
    months.addEventListener("change", function () { month = Number(months.value); draw(); });
    yearInput.addEventListener("change", function () {
        if (yearInput.value && yearInput.validity.valid) year = Number(yearInput.value);
        draw();
    });

    days.addEventListener("click", function (event) {
        const button = event.target.closest("[data-calendar-day]");
        if (!button || button.disabled) return;
        selectedDay = button.dataset.calendarDay;
        draw(selectedDay);
    });
    days.addEventListener("keydown", function (event) {
        const step = { ArrowLeft: -1, ArrowRight: 1, ArrowUp: -7, ArrowDown: 7 }[event.key];
        if (!step) return;
        const activeDay = event.target.dataset.calendarDay;
        if (!activeDay) return;

        event.preventDefault();
        const date = new Date(activeDay + "T00:00:00Z");
        date.setUTCDate(date.getUTCDate() + step);
        const key = dateKey(date);
        if (!available(key)) return;
        year = date.getUTCFullYear();
        month = date.getUTCMonth();
        draw(key);
    });

    dialog.querySelector("[data-calendar-cancel]").addEventListener("click", function () { dialog.close(); });
    dialog.addEventListener("close", function () {
        if (dialog.open || !currentButton) return;
        currentButton.setAttribute("aria-expanded", "false");
        currentButton.focus();
    });

    dialog.querySelector("[data-calendar-apply]").addEventListener("click", function () {
        const inputTime = time.value.trim();
        const candidate = currentField.cloneNode();
        candidate.value = selectedDay + "T" + inputTime;

        if (!/^(?:[01]\d|2[0-3]):[0-5]\d(?::[0-5]\d(?:\.\d{1,3})?)?$/.test(inputTime) || !candidate.value || !candidate.validity.valid) {
            error.textContent = "Enter a valid time in hours and minutes, with optional seconds and milliseconds.";
            error.hidden = false;
            time.setAttribute("aria-invalid", "true");
            time.focus();
            return;
        }

        currentField.value = candidate.value;
        currentField.dispatchEvent(new Event("input", { bubbles: true }));
        labelButton(currentField, currentButton);
        dialog.close();
    });
})();
