(function () {
    "use strict";

    document.querySelectorAll("[data-password-toggle]").forEach(function (button) {
        const field = button.parentElement.querySelector("input");
        const label = button.querySelector("[data-password-action]");
        button.hidden = false;
        button.addEventListener("click", function () {
            const showing = field.type === "password";
            field.type = showing ? "text" : "password";
            button.dataset.passwordVisible = String(showing);
            button.setAttribute("aria-label", showing ? "Hide password" : "Show password");
            label.textContent = showing ? "Hide" : "Show";
        });
    });

    const deleteDialog = document.querySelector("[data-delete-dialog]");
    if (deleteDialog && typeof deleteDialog.showModal === "function") {
        const heading = deleteDialog.querySelector("[data-delete-heading]");
        const targetLabel = deleteDialog.querySelector("[data-delete-target-label]");
        const targetName = deleteDialog.querySelector("[data-delete-name]");
        const cancel = deleteDialog.querySelector("[data-delete-cancel]");
        const confirm = deleteDialog.querySelector("[data-delete-confirm]");
        let pendingLink;
        let confirmedLink;

        document.querySelectorAll("[data-delete-kind]").forEach(function (link) {
            const target = link.closest("tr")?.querySelector(".delete-item-name");
            if (!target) return;

            link.setAttribute("data-delete-dialog-ready", "");
            link.addEventListener("click", function (event) {
                if (link === confirmedLink) return;

                event.preventDefault();
                const kind = link.dataset.deleteKind;
                const action = "Delete " + kind;
                heading.textContent = action + "?";
                targetLabel.textContent = kind.charAt(0).toUpperCase() + kind.slice(1);
                targetName.textContent = target.textContent.trim();
                confirm.textContent = action;
                pendingLink = link;
                deleteDialog.showModal();
            });
        });

        cancel.addEventListener("click", function () {
            pendingLink = null;
            deleteDialog.close();
        });
        deleteDialog.addEventListener("cancel", function () {
            pendingLink = null;
        });
        confirm.addEventListener("click", function () {
            if (!pendingLink) return;

            confirmedLink = pendingLink;
            pendingLink = null;
            deleteDialog.close();
            confirmedLink.click();
            confirmedLink = null;
        });
    }

    const saveNotice = document.querySelector("[data-save-notice]");
    if (saveNotice) {
        const dismiss = saveNotice.querySelector("[data-dismiss-save-notice]");
        dismiss.hidden = false;
        dismiss.addEventListener("click", function () {
            saveNotice.hidden = true;
            saveNotice.closest("main").querySelector("[data-validate-field]")?.focus({ preventScroll: true });
        });
    }

    if (document.querySelector("[data-validate-field]")) {
        const fieldSelector = "[data-validate-field]";

        function validationMessage(field) {
            const value = field.type === "password" ? field.value : field.value.trim();
            const format = field.dataset.validationFormat;
            const validity = field.validity;

            if (validity.badInput || validity.rangeUnderflow || validity.rangeOverflow || validity.stepMismatch) {
                return field.dataset.formatMessage;
            }
            if (!value || (format === "description" && value === '""')) {
                return field.dataset.requiredMessage;
            }
            if (field.maxLength >= 0 && field.value.length > field.maxLength) {
                return "Use " + field.maxLength + " characters or fewer.";
            }
            if (format === "minutes" && (!/^\d+$/.test(value) || Number(value) < 1 || Number(value) > 35791394)) {
                return field.dataset.formatMessage;
            }
            if (format === "integer" && (!/^[+-]?\d+$/.test(value) || Number(value) < -2147483648 || Number(value) > 2147483647)) {
                return field.dataset.formatMessage;
            }
        }

        function checkField(field) {
            const message = validationMessage(field);
            const feedbackId = field.id + "-feedback";
            let feedback = document.getElementById(feedbackId);

            if (message && !feedback) {
                feedback = document.createElement("span");
                feedback.id = feedbackId;
                feedback.className = "field-error field-feedback";
                feedback.setAttribute("aria-live", "polite");
                const anchor = field.closest(".password-field, .quiz-date-field") || field;
                anchor.after(feedback);

                const describedBy = field.getAttribute("aria-describedby");
                field.setAttribute("aria-describedby", describedBy ? describedBy + " " + feedbackId : feedbackId);
                const calendarButton = anchor.querySelector("[data-quiz-date-trigger]");
                if (calendarButton) calendarButton.setAttribute("aria-describedby", feedbackId);
            }
            if (feedback) {
                feedback.textContent = message || "";
                feedback.hidden = !message;
            }
            if (message) field.setAttribute("aria-invalid", "true");
            else field.removeAttribute("aria-invalid");

            return !message;
        }

        function checkSubmission(event, button) {
            if (!button?.matches("[data-validate-submit]")) return;
            if (saveNotice) saveNotice.hidden = true;

            const scope = button.closest(button.dataset.validateSubmit === "row" ? "tr" : "[data-validation-scope]");
            const invalid = Array.from(scope.querySelectorAll(fieldSelector)).filter(function (field) {
                return !field.disabled && !checkField(field);
            });

            if (invalid.length) {
                event.preventDefault();
                event.stopImmediatePropagation();
                const field = invalid[0];
                const calendarButton = field.closest(".quiz-date-field")?.querySelector("[data-quiz-date-trigger]:not([hidden])");
                (calendarButton || field).focus();
            }
        }

        document.addEventListener("click", function (event) {
            checkSubmission(event, event.target.closest("[data-validate-submit]"));
        }, true);
        document.addEventListener("submit", function (event) {
            checkSubmission(event, event.submitter);
        }, true);
        document.addEventListener("input", function (event) {
            if (!event.target.matches(fieldSelector)) return;
            if (saveNotice) saveNotice.hidden = true;
            if (event.target.getAttribute("aria-invalid") === "true") {
                checkField(event.target);
            }
        });
    }

    const builder = document.querySelector("[data-quiz-builder]");
    if (builder) {
        const questions = builder.querySelector("[data-builder-questions]");
        const add = builder.querySelector("[data-add-question]");
        const status = builder.querySelector("[data-question-count]");
        const template = builder.querySelector("[data-question-template]");
        const limit = 10;
        let count = questions.children.length;

        add.hidden = false;
        add.addEventListener("click", function () {
            if (count >= limit) return;

            count += 1;
            const question = template.content.firstElementChild.cloneNode(true);
            const text = question.querySelector("[data-question-text]");
            const optionGroup = "q" + count;
            question.querySelector("h3").textContent = "Question " + count;
            text.name = text.id = "quest" + count;
            text.previousElementSibling.htmlFor = text.id;

            question.querySelectorAll("[data-answer-text]").forEach(function (input, index) {
                input.name = input.id = optionGroup + "o" + (index + 1);
                input.previousElementSibling.htmlFor = input.id;
            });
            question.querySelectorAll("[data-correct-choice]").forEach(function (radio) {
                radio.name = optionGroup;
            });

            questions.append(question);
            status.textContent = count + " of " + limit + " questions";
            add.disabled = count >= limit;
            text.focus();
        });
    }

    const timer = document.querySelector("[data-quiz-timer]");
    if (timer) {
        const seconds = Number(timer.dataset.remaining);
        const display = timer.querySelector(".quiz-timer__value");
        const submit = document.getElementById("submitQuiz");

        if (!Number.isFinite(seconds) || !display || !submit) return;

        const deadline = performance.now() + Math.max(0, seconds) * 1000;
        let tick;
        submit.form.addEventListener("submit", function () {
            window.clearTimeout(tick);
        });

        function update() {
            const remaining = Math.max(0, Math.ceil((deadline - performance.now()) / 1000));
            const minutes = String(Math.floor(remaining / 60)).padStart(2, "0");
            const seconds = String(remaining % 60).padStart(2, "0");
            display.textContent = minutes + ":" + seconds;
            timer.dataset.low = String(remaining <= 60);

            if (remaining === 0) {
                submit.click();
                return;
            }
            tick = window.setTimeout(update, 250);
        }

        update();
    }
})();
