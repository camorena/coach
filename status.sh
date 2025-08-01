cat > scripts/generate_handoff.sh << 'EOF'
#!/bin/bash
set -e

echo "## Coaching724 Session Handoff Document"
echo "Generated: $(date)"
echo
echo "### Project Status"
cat .project/STATUS.md
echo
echo "### Recent Changes"
git log --pretty=format:"%h - %s (%cr)" -n 10
echo
echo "### Implementation Progress"
find . -name "setup-*.sh" | sort
echo
echo "### Next Tasks"
grep -A 10 "Next Up:" .project/STATUS.md
EOF

chmod +x scripts/generate_handoff.sh
git add scripts/generate_handoff.sh
git commit -m "Add session handoff script"