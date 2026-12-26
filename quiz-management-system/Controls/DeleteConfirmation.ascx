<%@ Control Language="C#" %>
<dialog class="quiz-dialog" data-delete-dialog aria-labelledby="delete-dialog-heading" aria-describedby="delete-dialog-description delete-dialog-target">
    <div class="quiz-dialog__body">
        <span class="quiz-dialog__icon" aria-hidden="true"><span class="quiz-icon quiz-icon--trash"></span></span>
        <div>
            <h2 id="delete-dialog-heading" data-delete-heading></h2>
            <p id="delete-dialog-description">This action can&rsquo;t be undone.</p>
        </div>
    </div>
    <div class="quiz-dialog__target" id="delete-dialog-target">
        <span class="quiz-dialog__target-label" data-delete-target-label></span>
        <strong data-delete-name></strong>
    </div>
    <div class="quiz-dialog__actions">
        <button type="button" class="quiz-button quiz-button--quiet" data-delete-cancel autofocus>Cancel</button>
        <button type="button" class="quiz-button quiz-button--danger" data-delete-confirm>Delete</button>
    </div>
</dialog>
