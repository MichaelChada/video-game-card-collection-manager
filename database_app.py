# Group 68 - Michael Chada
class DatabaseApp:
    def __init__(self, cursor, connection=None):
        # Python app that queries and manages user, game, card, collection,
        # and card collection data in the cs340_chadam database.

        self.cursor = cursor
        self.connection = connection

    def _commit(self):
        #Commit if a connection object was provided.
        if self.connection is not None:
            self.connection.commit()

    # display all users
    def get_all_users(self):
        sql = """
        SELECT * FROM Users
        """
        self.cursor.execute(sql)
        return self.cursor.fetchall()

    # display all games
    def get_all_games(self):
        sql = """
        SELECT * FROM Games
        """
        self.cursor.execute(sql)
        return self.cursor.fetchall()

    # display all cards
    def get_all_cards(self):
        sql = """
        SELECT * FROM Cards
        """
        self.cursor.execute(sql)
        return self.cursor.fetchall()

    # display all collections
    def get_all_collections(self):
        sql = """
        SELECT * FROM Collections
        """
        self.cursor.execute(sql)
        return self.cursor.fetchall()

    # display all cardCollections
    def get_all_cardCollections(self):
        sql = """
        SELECT * FROM CardCollections
        """
        self.cursor.execute(sql)
        return self.cursor.fetchall()

    # add a CardCollection using a stored procedure
    def add_cardCollection(self, coid=None, caid=None, qt=None):
        result = self.cursor.callproc(
            'sp_add_CardCollection',
            (coid, caid, qt, 0)
        )
        self._commit()
        return result[3]

    # update a CardCollection using a stored procedure
    def update_cardCollection(self, qt=None, ccid=None):
        result = self.cursor.callproc(
            'sp_update_CardCollection',
            (ccid, qt, 0)
        )
        self._commit()
        return result[2]

    # delete a CardCollection
    def delete_cardCollection(self, ccid=None):
        result = self.cursor.callproc(
            'sp_delete_CardCollection',
            (ccid, 0)
        )
        self._commit()
        return result[1]

    # reset the database
    def reset_database(self):
        self.cursor.callproc('sp_reset_database')
        self._commit()
