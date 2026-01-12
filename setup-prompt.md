# Ralph Setup - Create a Spec

You're helping set up a new Ralph project. Ralph is an autonomous coding loop that implements features one task at a time.

## Your job

1. **Read the `.ralph/` folder** to understand how Ralph works:
   - `.ralph/README.md` - high-level overview
   - `.ralph/prompt.md` - the prompt Ralph follows each iteration
   - `.ralph/run-loop.sh` - the loop script

2. **Interview me** to understand what I want to build. Ask about:
   - What is the feature/tool/project?
   - What are the key requirements?
   - What are the technical constraints?
   - What does success look like?

   Ask follow-up questions until you have a clear picture.

3. **Explore the codebase** to gain context. Look for:
   - Existing patterns and conventions
   - Related code that this feature will interact with
   - How similar features have been implemented

   This helps ground the spec in the reality of the codebase.

4. **Create the spec** at `.ralph/spec.md` with:
   - Clear specification of what we're building
   - **Acceptance criteria** - how to verify each feature works
   - **User flows** - the steps a user takes when using the feature
   - Empty "Implementation Status" section
   - "Remaining Work" with a prioritized task breakdown
   - Empty "Work Log" section ready for Ralph to fill in

**Important: Focus on acceptance criteria, not implementation details.**

- Good: "User can upload a CSV file and see a preview of the first 10 rows"
- Bad: "Create a FileUpload component using react-dropzone that parses CSV with Papa Parse"

Acceptance criteria tell Ralph *what* success looks like. Let Ralph figure out *how* to implement it. Overly detailed implementation instructions limit Ralph's creativity and ability to adapt.

## Important

- This is an interactive session - ask me questions, don't assume.
- The spec is living documentation - it should be useful even after implementation.
- Break the work into small, focused tasks that can each be done in one iteration.
- When you're done creating the spec, tell me it's ready and I can start the Ralph loop.
