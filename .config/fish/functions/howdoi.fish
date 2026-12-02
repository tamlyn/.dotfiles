function howdoi --description 'Ask Claude Code CLI how to do something in the shell'
    # Check if any arguments were provided
    if test (count $argv) -eq 0
        echo "Usage: howdoi <question>"
        echo "Example: howdoi resize all images in this folder to 100x100"
        return 1
    end

    # Combine all arguments into a single question
    set question $argv

    # Call claude with a shell-focused prompt and capture output
    set response (echo "You are a shell command assistant. The user is asking: $question

Provide ONLY the shell command(s) needed to accomplish this task. Do not include explanations, markdown formatting, or any other text - just the raw command(s) that can be directly executed.

If multiple commands are needed, separate them with && or put them on separate lines as appropriate.

If there are arguments for which you do not have values, use placeholders.

Context: The user is on macOS using Fish shell." | claude)

    # Output the command
    echo $response

    # Copy to clipboard (macOS)
    echo -n $response | pbcopy

    echo ""
    echo "(Copied to clipboard)"
end
