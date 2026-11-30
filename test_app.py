import mysql.connector
from database_app import DatabaseApp

conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="",
    database=""
)

cursor = conn.cursor()
app = DatabaseApp(cursor, conn)

try:

    # Test SELECT query for Users
    print("Users:")
    print(app.get_all_users())

    # Test SELECT query for Games
    print("Games:")
    print(app.get_all_games())

    # Test SELECT query for Cards
    print("Cards:")
    print(app.get_all_cards())

    # Test SELECT query for Collections
    print("Collections:")
    print(app.get_all_collections())

    # Test SELECT query for CardCollections
    print("CardCollections:")
    print(app.get_all_cardCollections())

    # Test INSERT
    print("\nAdding cardCollection for user 3:")
    print("Insert:", app.add_cardCollection(3, 1, 5))

    cursor.execute("""
        SELECT cardCollectionID
        FROM CardCollections
        WHERE collectionID = 3 AND cardID = 1
    """)
    ccid = cursor.fetchone()[0]

    print("CardCollections:")
    print(app.get_all_cardCollections())

    # Test UPDATE
    print("\nUpdating quantity to 6 for user 3:")
    print("Update:", app.update_cardCollection(6, ccid))
    print("CardCollections:")
    print(app.get_all_cardCollections())

    # Test DELETE
    print("\nDeleting CardCollection for user 3:")
    print("Delete:", app.delete_cardCollection(ccid))
    print("CardCollections:")
    print(app.get_all_cardCollections())

    # Test RESET
    print("\nResetting database:")
    app.reset_database()
    print("Database reset successfully!")

    # Display tables after RESET
    print("\nTables after RESET:")

    print("Users:")
    print(app.get_all_users())

    print("Games:")
    print(app.get_all_games())

    print("Cards:")
    print(app.get_all_cards())

    print("Collections:")
    print(app.get_all_collections())

    print("CardCollections:")
    print(app.get_all_cardCollections())

finally:
    cursor.close()
    conn.close()