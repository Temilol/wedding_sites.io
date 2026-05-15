#!/bin/bash
# Guest upload and Firebase setup script

cd /Users/temilola/Projects/telu/python

echo "🚀 Guest Upload & Firebase Setup"
echo "=================================="
echo ""

# Step 1: Check for required CSV files
echo "📋 Step 1: Checking for required guest files..."
echo ""

if [ ! -f "full_guests.csv" ]; then
    echo "❌ Missing: full_guests.csv"
    echo ""
    echo "📥 To download from Zola:"
    echo "   1. Go to https://www.zola.com"
    echo "   2. Navigate to your guest list"
    echo "   3. Export/Download as CSV"
    echo "   4. Save as: full_guests.csv"
    echo "   5. Move the file to the python/ directory"
    echo ""
    exit 1
fi

if [ ! -f "rsvp_guests.csv" ]; then
    echo "❌ Missing: rsvp_guests.csv"
    echo ""
    echo "📥 To download from Zola:"
    echo "   1. Go to https://www.zola.com"
    echo "   2. Navigate to RSVP responses"
    echo "   3. Export/Download as CSV"
    echo "   4. Save as: rsvp_guests.csv"
    echo "   5. Move the file to the python/ directory"
    echo ""
    exit 1
fi

echo "✅ Found full_guests.csv"
echo "✅ Found rsvp_guests.csv"
echo ""

# Step 2: Add household IDs
echo "👥 Step 2: Adding household IDs..."
echo ""
python3 add_household_ids.py

if [ ! -f "guests.csv" ]; then
    echo "❌ Failed to create guests.csv"
    exit 1
fi

echo "✅ Created guests.csv with household IDs"
echo ""

# Step 3: Filter guests
echo "🔍 Step 3: Filtering guests..."
echo ""
python3 guest_filter.py

if [ ! -f "filteredGuests.csv" ]; then
    echo "❌ Failed to create filteredGuests.csv"
    exit 1
fi

echo "✅ Created filteredGuests.csv"
echo ""

# Step 4: Upload to Firebase
echo "☁️  Step 4: Uploading to Firebase..."
echo ""
python3 upload_guests_to_firebase.py

if [ $? -ne 0 ]; then
    echo "❌ Firebase upload failed"
    exit 1
fi

echo "✅ Firebase upload complete"
echo ""

# Step 5: Clean up files
echo "🧹 Step 5: Cleaning up files..."
echo ""

rm -f edited_guest.csv
rm -f traditionalGuests.csv
rm -f weddingGuests.csv
rm -f guests.csv
rm -f filteredGuests.csv
rm -f full_guests.csv
rm -f rsvp_guests.csv

echo "✅ Cleaned up files"
echo ""

# Success message
echo "=================================="
echo "✨ Setup complete!"
echo ""
echo "Next steps:"
echo "  1. Open Firebase Console to verify collections"
echo "  2. Test seating/trad/index.html"
echo "  3. Test seating/white/index.html"
echo ""
