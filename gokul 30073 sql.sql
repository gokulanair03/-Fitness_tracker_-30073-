CREATE TABLE IF NOT EXISTS users (
    user_id VARCHAR(255) PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    weight DECIMAL(5, 2)
);

CREATE TABLE IF NOT EXISTS friends (
    user_id VARCHAR(255) REFERENCES users(user_id),
    friend_id VARCHAR(255) REFERENCES users(user_id),
    PRIMARY KEY (user_id, friend_id)
);

CREATE TABLE IF NOT EXISTS workouts (
    workout_id VARCHAR(255) PRIMARY KEY,
    user_id VARCHAR(255) REFERENCES users(user_id),
    workout_date DATE NOT NULL,
    duration_minutes INT NOT NULL
);

CREATE TABLE IF NOT EXISTS exercises (
    exercise_id VARCHAR(255) PRIMARY KEY,
    workout_id VARCHAR(255) REFERENCES workouts(workout_id),
    exercise_name VARCHAR(255) NOT NULL,
    reps INT,
    sets INT,
    weight DECIMAL(5, 2)
);
CREATE TABLE IF NOT EXISTS goals (
    goal_id VARCHAR(255) PRIMARY KEY,
    user_id VARCHAR(255) REFERENCES users(user_id),
    description TEXT NOT NULL,
    target_value DECIMAL(10, 2) NOT NULL,
    is_completed BOOLEAN DEFAULT FALSE
);

-- Insert User 1: John Doe
INSERT INTO users (user_id, name, email, weight)
VALUES ('748805f4-3d0b-4e1b-9b4e-86d790f9c21b', 'John Doe', 'john.doe@email.com', 85.5);

-- Insert User 2: Jane Smith
INSERT INTO users (user_id, name, email, weight)
VALUES ('e77b6290-0938-4f8e-a20c-8f3523f03e23', 'Jane Smith', 'jane.smith@email.com', 65.2);

-- Insert User 3: Mike Johnson
INSERT INTO users (user_id, name, email, weight)
VALUES ('31f9d45a-1b4d-4e9f-8d7c-87b640e796c3', 'Mike Johnson', 'mike.j@email.com', 90.1);

-- John adds Jane as a friend, and Jane adds John
INSERT INTO friends (user_id, friend_id) VALUES ('748805f4-3d0b-4e1b-9b4e-86d790f9c21b', 'e77b6290-0938-4f8e-a20c-8f3523f03e23');
INSERT INTO friends (user_id, friend_id) VALUES ('e77b6290-0938-4f8e-a20c-8f3523f03e23', '748805f4-3d0b-4e1b-9b4e-86d790f9c21b');

-- John adds Mike as a friend, and Mike adds John
INSERT INTO friends (user_id, friend_id) VALUES ('748805f4-3d0b-4e1b-9b4e-86d790f9c21b', '31f9d45a-1b4d-4e9f-8d7c-87b640e796c3');
INSERT INTO friends (user_id, friend_id) VALUES ('31f9d45a-1b4d-4e9f-8d7c-87b640e796c3', '748805f4-3d0b-4e1b-9b4e-86d790f9c21b');

-- John logs a long workout on a recent date
INSERT INTO workouts (workout_id, user_id, workout_date, duration_minutes)
VALUES ('a584033b-7a71-468b-96d5-6b45f4e756c2', '748805f4-3d0b-4e1b-9b4e-86d790f9c21b', '2023-08-18', 65);

-- Jane logs a workout
INSERT INTO workouts (workout_id, user_id, workout_date, duration_minutes)
VALUES ('b32607f2-1a41-456c-859a-3f62803b90d1', 'e77b6290-0938-4f8e-a20c-8f3523f03e23', '2023-08-19', 40);

-- John logs a second, shorter workout
INSERT INTO workouts (workout_id, user_id, workout_date, duration_minutes)
VALUES ('c264d8a1-8d2a-4f51-a9f8-6b834d5807e3', '748805f4-3d0b-4e1b-9b4e-86d790f9c21b', '2023-08-20', 30);

-- Exercises for John's first workout
INSERT INTO exercises (exercise_id, workout_id, exercise_name, reps, sets, weight)
VALUES ('d294871e-723a-4467-8c3b-28f24458d9e0', 'a584033b-7a71-468b-96d5-6b45f4e756c2', 'Bench Press', 10, 3, 75.0);
INSERT INTO exercises (exercise_id, workout_id, exercise_name, reps, sets, weight)
VALUES ('e734568f-9d3c-4a4f-9e8c-5f21625d80c2', 'a584033b-7a71-468b-96d5-6b45f4e756c2', 'Squats', 8, 4, 100.0);

-- Exercises for Jane's workout
INSERT INTO exercises (exercise_id, workout_id, exercise_name, reps, sets, weight)
VALUES ('f952136e-2f5a-4b7c-9b1d-8f192534a2e5', 'b32607f2-1a41-456c-859a-3f62803b90d1', 'Running', NULL, NULL, NULL);
INSERT INTO exercises (exercise_id, workout_id, exercise_name, reps, sets, weight)
VALUES ('a110294c-4e56-4b89-a21c-9f8742531a61', 'b32607f2-1a41-456c-859a-3f62803b90d1', 'Cycling', NULL, NULL, NULL);
-- Exercises for John's second workout
INSERT INTO exercises (exercise_id, workout_id, exercise_name, reps, sets, weight)
VALUES ('a984605f-3d1b-4e1a-9b4e-86d790f9c21b', 'c264d8a1-8d2a-4f51-a9f8-6b834d5807e3', 'Deadlifts', 5, 5, 120.0);

-- John's goal to work out 5 times a week
INSERT INTO goals (goal_id, user_id, description, target_value)
VALUES ('b47659d8-2a1c-4e3f-8c0b-1f29845d62e7', '748805f4-3d0b-4e1b-9b4e-86d790f9c21b', 'Work out 5 times per week', 5);

-- Jane's goal for a specific running distance
INSERT INTO goals (goal_id, user_id, description, target_value)
VALUES ('c13926e8-1e4a-4d7f-9b6a-2f08513d7e9f', 'e77b6290-0938-4f8e-a20c-8f3523f03e23', 'Run 10km', 10);